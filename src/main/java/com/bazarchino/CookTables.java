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

public final class CookTables {
   public static RegistryObject<Block> COOKING;
   public static RegistryObject<MenuType<CookMenu>> MENU;

   public static void init(IEventBus var0) {
      DeferredRegister var1 = DeferredRegister.create(Registries.BLOCK, "bazarchino");
      DeferredRegister var2 = DeferredRegister.create(Registries.ITEM, "bazarchino");
      DeferredRegister var3 = DeferredRegister.create(Registries.MENU, "bazarchino");
      COOKING = var1.register("cooking_table", () -> new CookBlock());
      var2.register("cooking_table", () -> new BlockItem((Block)COOKING.get(), new Properties()));
      MENU = var3.register("cooking_table", () -> IForgeMenuType.create((var0x, var1x, var2x) -> new CookMenu(var0x, var1x, ContainerLevelAccess.NULL)));
      var1.register(var0);
      var2.register(var0);
      var3.register(var0);
   }
}
