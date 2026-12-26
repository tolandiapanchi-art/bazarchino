package com.bazarchino;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.function.Function;

import com.google.gson.JsonParser;
import com.mojang.brigadier.StringReader;
import com.mojang.logging.LogUtils;
import com.mojang.serialization.JsonOps;
import com.simibubi.create.api.stress.BlockStressValues;

import net.minecraft.commands.arguments.item.ItemParser;
import net.minecraft.core.HolderLookup;
import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.TagParser;
import net.minecraft.network.chat.Component;
import net.minecraft.world.item.BlockItem;
import net.minecraft.world.item.CreativeModeTab;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.SoundType;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockBehaviour;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.event.lifecycle.FMLCommonSetupEvent;
import net.neoforged.neoforge.capabilities.Capabilities;
import net.neoforged.neoforge.capabilities.RegisterCapabilitiesEvent;
import net.neoforged.neoforge.common.NeoForge;
import net.neoforged.neoforge.registries.DeferredBlock;
import net.neoforged.neoforge.registries.DeferredHolder;
import net.neoforged.neoforge.registries.DeferredRegister;

@Mod(BazarMod.ID)
public class BazarMod {
    public static final String ID = "bazarchino";

    static final DeferredRegister.Blocks BLOCKS = DeferredRegister.createBlocks(ID);
    static final DeferredRegister.Items ITEMS = DeferredRegister.createItems(ID);
    static final DeferredRegister<BlockEntityType<?>> ENTITIES = DeferredRegister.create(Registries.BLOCK_ENTITY_TYPE, ID);
    static final DeferredRegister<CreativeModeTab> TABS = DeferredRegister.create(Registries.CREATIVE_MODE_TAB, ID);

    public static final DeferredBlock<TubeBlock> DEAL_TUBE = block("deal_tube", TubeBlock::new);
    public static final DeferredBlock<TravelerTubeBlock> TRAVELER_TUBE = block("deal_traveler_tube", TravelerTubeBlock::new);
    public static final DeferredBlock<FunnelBlock> DEAL_FUNNEL = block("deal_funnel", FunnelBlock::new);
    public static final DeferredBlock<SinkBlock> DEAL_RECEPTOR = block("deal_receptor", p -> new SinkBlock(p, false));
    public static final DeferredBlock<SinkBlock> STASH = block("stash", p -> new SinkBlock(p, true));

    public static final DeferredHolder<BlockEntityType<?>, BlockEntityType<TubeBlockEntity>> TUBE_BE =
        ENTITIES.register("deal_tube", () -> BlockEntityType.Builder.of(TubeBlockEntity::new, DEAL_TUBE.get()).build(null));
    public static final DeferredHolder<BlockEntityType<?>, BlockEntityType<TravelerTubeBlockEntity>> TRAVELER_BE =
        ENTITIES.register("deal_traveler_tube", () -> BlockEntityType.Builder.of(TravelerTubeBlockEntity::new, TRAVELER_TUBE.get()).build(null));
    public static final DeferredHolder<BlockEntityType<?>, BlockEntityType<FunnelBlockEntity>> FUNNEL_BE =
        ENTITIES.register("deal_funnel", () -> BlockEntityType.Builder.of(FunnelBlockEntity::new, DEAL_FUNNEL.get()).build(null));
    public static final DeferredHolder<BlockEntityType<?>, BlockEntityType<SinkBlockEntity>> SINK_BE =
        ENTITIES.register("deal_receptor", () -> BlockEntityType.Builder.of(SinkBlockEntity::new, DEAL_RECEPTOR.get(), STASH.get()).build(null));

    static {
        TABS.register("bazar", () -> CreativeModeTab.builder()
            .title(Component.translatable("itemGroup.bazarchino"))
            .icon(() -> new ItemStack(DEAL_RECEPTOR.get()))
            .displayItems((params, out) -> {
                for (DeferredBlock<?> b : List.of(DEAL_TUBE, TRAVELER_TUBE, DEAL_FUNNEL, DEAL_RECEPTOR, STASH))
                    out.accept(b.get());
                List<ItemStack> added = new ArrayList<>();
                for (ItemStack stack : datapackItems(params.holders())) {
                    if (added.stream().noneMatch(o -> ItemStack.isSameItemSameComponents(o, stack))) {
                        added.add(stack);
                        out.accept(stack);
                    }
                }
            })
            .build());
    }

    private static <T extends Block> DeferredBlock<T> block(String name, Function<BlockBehaviour.Properties, T> factory) {
        DeferredBlock<T> block = BLOCKS.register(name, () -> factory.apply(BlockBehaviour.Properties.of()
            .strength(2.0f, 6.0f).sound(SoundType.COPPER).noOcclusion()));
        ITEMS.register(name, () -> new BlockItem(block.get(), new Item.Properties()));
        return block;
    }

    public BazarMod(IEventBus bus) {
        BLOCKS.register(bus);
        ITEMS.register(bus);
        ENTITIES.register(bus);
        TABS.register(bus);
        bus.addListener(this::capabilities);
        bus.addListener(PhoneNet::register);
        bus.addListener((FMLCommonSetupEvent e) -> e.enqueueWork(
            () -> BlockStressValues.IMPACTS.register(TRAVELER_TUBE.get(), () -> 2.0)));
        NeoForge.EVENT_BUS.addListener(PhoneNet::useItem);
    }

    private void capabilities(RegisterCapabilitiesEvent event) {
        event.registerBlockEntity(Capabilities.ItemHandler.BLOCK, FUNNEL_BE.get(), (be, side) -> be.external);
        event.registerBlockEntity(Capabilities.ItemHandler.BLOCK, SINK_BE.get(), (be, side) -> be.external);
    }

    public static List<String> lines(String name) {
        List<String> out = new ArrayList<>();
        try (InputStream in = BazarMod.class.getResourceAsStream("/bazar/" + name);
             BufferedReader r = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8))) {
            r.lines().filter(l -> !l.isBlank()).forEach(out::add);
        } catch (Exception e) {
            LogUtils.getLogger().error("No se pudo leer {}", name, e);
        }
        return out;
    }

    /** Una línea: JSON, SNBT de ItemStack, o la sintaxis de /give. */
    public static ItemStack parseStack(HolderLookup.Provider registries, String line) throws Exception {
        if (line.startsWith("J")) {
            return ItemStack.CODEC.parse(registries.createSerializationContext(JsonOps.INSTANCE),
                JsonParser.parseString(line.substring(1))).getOrThrow();
        }
        if (line.startsWith("S")) {
            return ItemStack.CODEC.parse(registries.createSerializationContext(net.minecraft.nbt.NbtOps.INSTANCE),
                TagParser.parseTag(line.substring(1))).getOrThrow();
        }
        ItemParser.ItemResult result = new ItemParser(registries).parse(new StringReader(line.substring(1)));
        ItemStack stack = new ItemStack(result.item());
        stack.applyComponents(result.components());
        return stack;
    }

    public static List<ItemStack> datapackItems(HolderLookup.Provider registries) {
        List<ItemStack> out = new ArrayList<>();
        for (String line : lines("items.txt")) {
            try {
                ItemStack stack = parseStack(registries, line);
                stack.setCount(1);
                if (!stack.isEmpty() && !stack.is(Items.AIR))
                    out.add(stack);
            } catch (Exception e) {
                LogUtils.getLogger().warn("Objeto ilegible: {} ({})", line, e.getMessage());
            }
        }
        return out;
    }
}
