package com.bazarchino.test;

import com.bazarchino.BazarMod;
import com.bazarchino.FunnelBlock;
import com.bazarchino.FunnelBlockEntity;
import com.bazarchino.SinkBlockEntity;
import com.bazarchino.TravelerTubeBlock;
import com.bazarchino.TubeBlock;
import java.util.List;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.Direction.Axis;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.gametest.framework.GameTest;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.npc.Villager;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.item.trading.MerchantOffer;
import net.minecraft.world.item.trading.MerchantOffers;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraftforge.gametest.GameTestHolder;
import net.minecraftforge.gametest.PrefixGameTestTemplate;

@GameTestHolder("bazarchino")
@PrefixGameTestTemplate(false)
public class BazarTests {
   private static ResourceLocation rl(String path) {
      return new ResourceLocation("bazarchino", path);
   }

   @GameTest(
      template = "empty"
   )
   public static void datapackCompleto(GameTestHelper helper) {
      MinecraftServer server = helper.getLevel().getServer();

      for (String f : BazarMod.lines("functions.txt")) {
         helper.assertTrue(server.getFunctions().get(rl(f)).isPresent(), "funcion sin cargar: " + f);
      }

      for (String a : BazarMod.lines("advancements.txt")) {
         helper.assertTrue(server.getAdvancements().getAdvancement(rl(a)) != null, "avance sin cargar: " + a);
      }

      for (String r : BazarMod.lines("recipes.txt")) {
         helper.assertTrue(server.getRecipeManager().byKey(rl(r)).isPresent(), "receta sin cargar: " + r);
      }

      for (String s : List.of("ciudad", "bazar", "xinxin")) {
         helper.assertTrue(helper.getLevel().getStructureManager().get(rl(s)).isPresent(), "estructura: " + s);
      }

      for (String line : BazarMod.lines("items.txt")) {
         try {
            ItemStack stack = BazarMod.parseStack(line);
            helper.assertTrue(!stack.isEmpty(), "objeto desconocido: " + line);
         } catch (Exception var5) {
            helper.fail("objeto " + line + " -> " + var5.getMessage());
         }
      }

      helper.succeed();
   }

   @GameTest(template = "empty")
   public static void macrosYComandos(GameTestHelper helper) {
      MinecraftServer server = helper.getLevel().getServer();
      var source = server.createCommandSourceStack().withSuppressedOutput();
      var dispatcher = server.getCommands().getDispatcher();
      try {
         dispatcher.execute("random value 1..5", source);
         dispatcher.execute("scoreboard objectives add bz_prueba dummy", source);
         for (String f : BazarMod.lines("macros.txt")) {
            var in = BazarMod.class.getResourceAsStream("/bazar/macros/" + f + ".mcfunction");
            String body = new String(in.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
            in.close();
            var lines = body.lines().map(l -> l.startsWith("$") ? l.substring(1).replaceAll("\\$\\((id|que)\\)", "minecraft:stone").replaceAll("\\$\\([a-z]+\\)", "1") : l).toList();
            net.minecraft.commands.CommandFunction.fromLines(rl(f), dispatcher, source, lines);
         }
      } catch (Exception e) {
         helper.fail("comando -> " + e.getMessage());
      }
      helper.succeed();
   }

   @GameTest(template = "empty")
   public static void comportamiento(GameTestHelper helper) {
      MinecraftServer server = helper.getLevel().getServer();
      BlockPos pos = helper.absolutePos(new BlockPos(2, 2, 2));
      var source = server.createCommandSourceStack().withSuppressedOutput().withLevel(helper.getLevel())
         .withPosition(net.minecraft.world.phys.Vec3.atCenterOf(pos));
      var commands = server.getCommands();

      // el mixin está activo: el Cigar no se apila
      boolean limitado = BazarMod.datapackItems().stream().anyMatch(s -> s.hasTag() && s.getTag().contains("bz_max") && s.getMaxStackSize() == s.getTag().getInt("bz_max"));
      helper.assertTrue(limitado, "el limite de pila no se aplica");

      // el vendedor se crea con todas sus ofertas
      commands.performPrefixedCommand(source, "function bazarchino:crear");
      var chinos = helper.getLevel().getEntitiesOfClass(Villager.class, new net.minecraft.world.phys.AABB(pos).inflate(1.5), v -> v.getTags().contains("chino"));
      helper.assertTrue(!chinos.isEmpty(), "no aparece el vendedor");
      Villager chino = chinos.get(0);
      helper.assertTrue(!chino.getOffers().isEmpty(), "vendedor sin ofertas");
      for (MerchantOffer offer : chino.getOffers()) {
         helper.assertTrue(!offer.getResult().isEmpty() && !offer.getBaseCostA().isEmpty(), "oferta rota");
      }

      // las macros se ejecutan de verdad
      commands.performPrefixedCommand(source, "data merge storage bazarchino:prueba {vida:37}");
      commands.performPrefixedCommand(source, "execute as " + chino.getUUID() + " run bzm bazarchino:poner_vida with storage bazarchino:prueba");
      helper.assertTrue(chino.getMaxHealth() == 37.0F, "macro sin efecto: " + chino.getMaxHealth());
      chino.discard();
      helper.succeed();
   }

   private static void connect(GameTestHelper helper, BlockPos... positions) {
      for (BlockPos pos : positions) {
         BlockPos abs = helper.absolutePos(pos);
         BlockState state = helper.getLevel().getBlockState(abs);
         helper.getLevel().setBlock(abs, Block.updateFromNeighbourShapes(state, helper.getLevel(), abs), 3);
      }
   }

   private static SinkBlockEntity line(GameTestHelper helper, BlockState middle) {
      BlockPos funnel = new BlockPos(1, 2, 2);
      BlockPos a = new BlockPos(2, 2, 2);
      BlockPos b = new BlockPos(3, 2, 2);
      BlockPos end = new BlockPos(4, 2, 2);
      helper.setBlock(funnel, (BlockState)((FunnelBlock)BazarMod.DEAL_FUNNEL.get()).defaultBlockState().setValue(FunnelBlock.FACING, Direction.WEST));
      helper.setBlock(a, (Block)BazarMod.DEAL_TUBE.get());
      helper.setBlock(b, middle);
      helper.setBlock(end, (Block)BazarMod.DEAL_RECEPTOR.get());
      connect(helper, a, b);
      Villager villager = (Villager)helper.spawnWithNoFreeWill(EntityType.VILLAGER, new BlockPos(4, 2, 4));
      MerchantOffers offers = new MerchantOffers();
      offers.add(new MerchantOffer(new ItemStack(Items.LEATHER, 4), new ItemStack(Items.EMERALD, 2), 999, 0, 0.0F));
      villager.setOffers(offers);
      FunnelBlockEntity in = (FunnelBlockEntity)helper.getBlockEntity(funnel);
      in.insert(new ItemStack(Items.LEATHER, 8));
      return (SinkBlockEntity)helper.getBlockEntity(end);
   }

   private static int count(SinkBlockEntity sink) {
      int n = 0;

      for (int i = 0; i < sink.output.getSlots(); i++) {
         if (sink.output.getStackInSlot(i).is(Items.EMERALD)) {
            n += sink.output.getStackInSlot(i).getCount();
         }
      }

      return n;
   }

   @GameTest(
      template = "empty",
      timeoutTicks = 200
   )
   public static void tubosComercian(GameTestHelper helper) {
      SinkBlockEntity sink = line(helper, ((TubeBlock)BazarMod.DEAL_TUBE.get()).defaultBlockState());
      helper.succeedWhen(() -> helper.assertTrue(count(sink) == 4, "esmeraldas: " + count(sink)));
   }

   @GameTest(
      template = "empty",
      timeoutTicks = 400
   )
   public static void engranajeNecesitaMotor(GameTestHelper helper) {
      SinkBlockEntity sink = line(
         helper, (BlockState)((TravelerTubeBlock)BazarMod.TRAVELER_TUBE.get()).defaultBlockState().setValue(TravelerTubeBlock.AXIS, Axis.Y)
      );
      helper.runAfterDelay(80L, () -> {
         helper.assertTrue(count(sink) == 0, "ha pasado sin motor");
         BlockState motor = ((Block)BuiltInRegistries.BLOCK.get(new ResourceLocation("create:creative_motor"))).defaultBlockState();
         helper.setBlock(new BlockPos(3, 1, 2), (BlockState)motor.setValue(BlockStateProperties.FACING, Direction.UP));
         helper.succeedWhen(() -> helper.assertTrue(count(sink) == 4, "con motor, esmeraldas: " + count(sink)));
      });
   }
}
