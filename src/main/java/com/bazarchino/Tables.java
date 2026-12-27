package com.bazarchino;

import net.minecraft.core.registries.Registries;
import net.minecraft.world.inventory.ContainerLevelAccess;
import net.minecraft.world.inventory.MenuType;
import net.minecraft.world.item.BlockItem;
import net.minecraft.world.item.Item.Properties;
import net.minecraft.world.level.block.Block;
import net.minecraftforge.eventbus.api.IEventBus;
import net.minecraftforge.common.extensions.IForgeMenuType;
import net.minecraftforge.registries.RegistryObject;
import net.minecraftforge.registries.DeferredRegister;

public final class Tables {
   public static RegistryObject<Block> CIGAR;
   public static RegistryObject<Block> BAGGIE;
   public static RegistryObject<MenuType<TableMenu>> CIGAR_MENU;
   public static RegistryObject<MenuType<TableMenu>> BAGGIE_MENU;

   public static void init(IEventBus var0) {
      CookTables.init(var0);
      DeferredRegister var1 = DeferredRegister.create(Registries.BLOCK, "bazarchino");
      DeferredRegister var2 = DeferredRegister.create(Registries.ITEM, "bazarchino");
      DeferredRegister var3 = DeferredRegister.create(Registries.MENU, "bazarchino");
      CIGAR = var1.register("mesa_cigar", () -> new TableBlock(0));
      BAGGIE = var1.register("mesa_baggie", () -> new TableBlock(1));
      var2.register("mesa_cigar", () -> new BlockItem((Block)CIGAR.get(), new Properties()));
      var2.register("mesa_baggie", () -> new BlockItem((Block)BAGGIE.get(), new Properties()));
      CIGAR_MENU = var3.register(
         "mesa_cigar", () -> IForgeMenuType.create((var0x, var1x, var2x) -> new TableMenu(var0x, var1x, 0, ContainerLevelAccess.NULL))
      );
      BAGGIE_MENU = var3.register(
         "mesa_baggie", () -> IForgeMenuType.create((var0x, var1x, var2x) -> new TableMenu(var0x, var1x, 1, ContainerLevelAccess.NULL))
      );
      var1.register(var0);
      var2.register(var0);
      var3.register(var0);
   }
}
