package com.bazarchino;

import com.bazarchino.client.ClientSetup;
import com.mojang.logging.LogUtils;
import com.simibubi.create.api.stress.BlockStressValues;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.function.DoubleSupplier;
import java.util.function.Function;
import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.TagParser;
import net.minecraft.network.chat.Component;
import net.minecraft.world.item.BlockItem;
import net.minecraft.world.item.CreativeModeTab;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.SoundType;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockBehaviour.Properties;
import net.minecraft.world.level.storage.loot.functions.LootItemFunctionType;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.common.MinecraftForge;
import net.minecraftforge.eventbus.api.IEventBus;
import net.minecraftforge.fml.DistExecutor;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.fml.event.lifecycle.FMLCommonSetupEvent;
import net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext;
import net.minecraftforge.registries.DeferredRegister;
import net.minecraftforge.registries.ForgeRegistries;
import net.minecraftforge.registries.RegistryObject;

@Mod("bazarchino")
public class BazarMod {
   public static final String ID = "bazarchino";
   static final DeferredRegister<Block> BLOCKS = DeferredRegister.create(ForgeRegistries.BLOCKS, ID);
   static final DeferredRegister<Item> ITEMS = DeferredRegister.create(ForgeRegistries.ITEMS, ID);
   static final DeferredRegister<BlockEntityType<?>> ENTITIES = DeferredRegister.create(ForgeRegistries.BLOCK_ENTITY_TYPES, ID);
   static final DeferredRegister<CreativeModeTab> TABS = DeferredRegister.create(Registries.CREATIVE_MODE_TAB, ID);
   static final DeferredRegister<LootItemFunctionType> LOOT = DeferredRegister.create(Registries.LOOT_FUNCTION_TYPE, ID);
   public static final RegistryObject<TubeBlock> DEAL_TUBE = block("deal_tube", TubeBlock::new);
   public static final RegistryObject<TravelerTubeBlock> TRAVELER_TUBE = block("deal_traveler_tube", TravelerTubeBlock::new);
   public static final RegistryObject<FunnelBlock> DEAL_FUNNEL = block("deal_funnel", FunnelBlock::new);
   public static final RegistryObject<SinkBlock> DEAL_RECEPTOR = block("deal_receptor", p -> new SinkBlock(p, false));
   public static final RegistryObject<SinkBlock> STASH = block("stash", p -> new SinkBlock(p, true));
   public static final RegistryObject<BlockEntityType<TubeBlockEntity>> TUBE_BE = ENTITIES.register(
      "deal_tube", () -> BlockEntityType.Builder.of(TubeBlockEntity::new, DEAL_TUBE.get()).build(null));
   public static final RegistryObject<BlockEntityType<TravelerTubeBlockEntity>> TRAVELER_BE = ENTITIES.register(
      "deal_traveler_tube", () -> BlockEntityType.Builder.of(TravelerTubeBlockEntity::new, TRAVELER_TUBE.get()).build(null));
   public static final RegistryObject<BlockEntityType<FunnelBlockEntity>> FUNNEL_BE = ENTITIES.register(
      "deal_funnel", () -> BlockEntityType.Builder.of(FunnelBlockEntity::new, DEAL_FUNNEL.get()).build(null));
   public static final RegistryObject<BlockEntityType<SinkBlockEntity>> SINK_BE = ENTITIES.register(
      "deal_receptor", () -> BlockEntityType.Builder.of(SinkBlockEntity::new, DEAL_RECEPTOR.get(), STASH.get()).build(null));
   public static final RegistryObject<LootItemFunctionType> SET_PAGES = LOOT.register(
      "set_pages", () -> new LootItemFunctionType(new SetPages.Serializer()));

   private static <T extends Block> RegistryObject<T> block(String name, Function<Properties, T> factory) {
      RegistryObject<T> block = BLOCKS.register(name, () -> factory.apply(Properties.of().strength(2.0F, 6.0F).sound(SoundType.COPPER).noOcclusion()));
      ITEMS.register(name, () -> new BlockItem(block.get(), new Item.Properties()));
      return block;
   }

   public BazarMod() {
      IEventBus bus = FMLJavaModLoadingContext.get().getModEventBus();
      BLOCKS.register(bus);
      ITEMS.register(bus);
      ENTITIES.register(bus);
      TABS.register(bus);
      LOOT.register(bus);
      bus.addListener((FMLCommonSetupEvent e) -> e.enqueueWork(() -> {
         PhoneNet.register();
         BlockStressValues.IMPACTS.register(TRAVELER_TUBE.get(), (DoubleSupplier)() -> 2.0);
      }));
      MinecraftForge.EVENT_BUS.addListener(PhoneNet::useItem);
      MinecraftForge.EVENT_BUS.addListener(BazarCommands::register);
      Tables.init(bus);
      DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> ClientSetup.init(bus));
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

   public static ItemStack parseStack(String line) throws Exception {
      return ItemStack.of(TagParser.parseTag(line.substring(1)));
   }

   public static List<ItemStack> datapackItems() {
      List<ItemStack> out = new ArrayList<>();
      for (String line : lines("items.txt")) {
         try {
            ItemStack stack = parseStack(line);
            stack.setCount(1);
            if (!stack.isEmpty()) out.add(stack);
         } catch (Exception e) {
            LogUtils.getLogger().warn("Objeto ilegible: {} ({})", line, e.getMessage());
         }
      }
      return out;
   }

   static {
      TABS.register("bazar", () -> CreativeModeTab.builder()
         .title(Component.translatable("itemGroup.bazarchino"))
         .icon(() -> new ItemStack(DEAL_RECEPTOR.get()))
         .displayItems((params, out) -> {
            for (RegistryObject<? extends Block> b : List.of(DEAL_TUBE, TRAVELER_TUBE, DEAL_FUNNEL, DEAL_RECEPTOR, STASH)) {
               out.accept(b.get());
            }
            List<ItemStack> added = new ArrayList<>();
            for (ItemStack stack : datapackItems()) {
               if (added.stream().noneMatch(o -> ItemStack.isSameItemSameTags(o, stack))) {
                  added.add(stack);
                  out.accept(stack);
               }
            }
         })
         .build());
   }
}
