package com.bazarchino.test;

import java.util.List;

import com.bazarchino.BazarMod;
import com.bazarchino.FunnelBlock;
import com.bazarchino.FunnelBlockEntity;
import com.bazarchino.SinkBlockEntity;
import com.bazarchino.TravelerTubeBlock;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.gametest.framework.GameTest;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.npc.Villager;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.item.trading.ItemCost;
import net.minecraft.world.item.trading.MerchantOffer;
import net.minecraft.world.item.trading.MerchantOffers;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockState;
import net.neoforged.neoforge.gametest.GameTestHolder;
import net.neoforged.neoforge.gametest.PrefixGameTestTemplate;

@GameTestHolder(BazarMod.ID)
@PrefixGameTestTemplate(false)
public class BazarTests {
    private static ResourceLocation rl(String path) {
        return ResourceLocation.fromNamespaceAndPath(BazarMod.ID, path);
    }

    @GameTest(template = "empty")
    public static void datapackCompleto(GameTestHelper helper) {
        var server = helper.getLevel().getServer();
        for (String f : BazarMod.lines("functions.txt"))
            helper.assertTrue(server.getFunctions().get(rl(f)).isPresent(), "funcion sin cargar: " + f);
        for (String a : BazarMod.lines("advancements.txt"))
            helper.assertTrue(server.getAdvancements().get(rl(a)) != null, "avance sin cargar: " + a);
        for (String s : List.of("ciudad", "bazar", "xinxin"))
            helper.assertTrue(helper.getLevel().getStructureManager().get(rl(s)).isPresent(), "estructura: " + s);
        for (String line : BazarMod.lines("items.txt")) {
            try {
                BazarMod.parseStack(helper.getLevel().registryAccess(), line);
            } catch (Exception e) {
                helper.fail("objeto " + line + " -> " + e.getMessage());
            }
        }
        helper.succeed();
    }

    private static void connect(GameTestHelper helper, BlockPos... positions) {
        for (BlockPos pos : positions) {
            BlockPos abs = helper.absolutePos(pos);
            BlockState state = helper.getLevel().getBlockState(abs);
            helper.getLevel().setBlock(abs, Block.updateFromNeighbourShapes(state, helper.getLevel(), abs), Block.UPDATE_ALL);
        }
    }

    private static SinkBlockEntity line(GameTestHelper helper, BlockState middle) {
        BlockPos funnel = new BlockPos(1, 2, 2), a = new BlockPos(2, 2, 2), b = new BlockPos(3, 2, 2), end = new BlockPos(4, 2, 2);
        helper.setBlock(funnel, BazarMod.DEAL_FUNNEL.get().defaultBlockState().setValue(FunnelBlock.FACING, Direction.WEST));
        helper.setBlock(a, BazarMod.DEAL_TUBE.get());
        helper.setBlock(b, middle);
        helper.setBlock(end, BazarMod.DEAL_RECEPTOR.get());
        connect(helper, a, b);
        Villager villager = helper.spawnWithNoFreeWill(EntityType.VILLAGER, new BlockPos(4, 2, 4));
        MerchantOffers offers = new MerchantOffers();
        offers.add(new MerchantOffer(new ItemCost(Items.LEATHER, 4), new ItemStack(Items.EMERALD, 2), 999, 0, 0));
        villager.setOffers(offers);
        FunnelBlockEntity in = helper.getBlockEntity(funnel);
        in.insert(new ItemStack(Items.LEATHER, 8));
        return helper.getBlockEntity(end);
    }

    private static int count(SinkBlockEntity sink) {
        int n = 0;
        for (int i = 0; i < sink.output.getSlots(); i++)
            if (sink.output.getStackInSlot(i).is(Items.EMERALD))
                n += sink.output.getStackInSlot(i).getCount();
        return n;
    }

    @GameTest(template = "empty", timeoutTicks = 200)
    public static void tubosComercian(GameTestHelper helper) {
        SinkBlockEntity sink = line(helper, BazarMod.DEAL_TUBE.get().defaultBlockState());
        helper.succeedWhen(() -> helper.assertTrue(count(sink) == 4, "esmeraldas: " + count(sink)));
    }

    @GameTest(template = "empty", timeoutTicks = 400)
    public static void engranajeNecesitaMotor(GameTestHelper helper) {
        SinkBlockEntity sink = line(helper, BazarMod.TRAVELER_TUBE.get().defaultBlockState()
            .setValue(TravelerTubeBlock.AXIS, Direction.Axis.Y));
        helper.runAfterDelay(80, () -> {
            helper.assertTrue(count(sink) == 0, "ha pasado sin motor");
            var motor = BuiltInRegistries.BLOCK.get(ResourceLocation.parse("create:creative_motor")).defaultBlockState();
            helper.setBlock(new BlockPos(3, 1, 2), motor.setValue(
                net.minecraft.world.level.block.state.properties.BlockStateProperties.FACING, Direction.UP));
            helper.succeedWhen(() -> helper.assertTrue(count(sink) == 4, "con motor, esmeraldas: " + count(sink)));
        });
    }
}
