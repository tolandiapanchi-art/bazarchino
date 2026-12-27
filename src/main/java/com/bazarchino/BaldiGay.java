package com.bazarchino;

import net.minecraft.core.registries.Registries;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.Item.Properties;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.fml.common.Mod.EventBusSubscriber.Bus;
import net.minecraftforge.event.BuildCreativeModeTabContentsEvent;
import net.minecraftforge.registries.RegisterEvent;

@Mod.EventBusSubscriber(
   modid = "bazarchino",
   bus = Bus.MOD
)
public class BaldiGay {
   static Item item;

   @SubscribeEvent
   public static void registrar(RegisterEvent var0) {
      var0.register(Registries.ITEM, new ResourceLocation("bazarchino", "baldi_gay"), () -> item = new Item(new Properties().stacksTo(1)));
   }

   @SubscribeEvent
   public static void pestana(BuildCreativeModeTabContentsEvent var0) {
      if (var0.getTabKey().location().toString().equals("bazarchino:bazar")) {
         var0.accept(() -> item);
      }
   }
}
