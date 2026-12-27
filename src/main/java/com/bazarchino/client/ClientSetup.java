package com.bazarchino.client;

import com.bazarchino.BazarMod;
import net.minecraft.client.Minecraft;
import net.minecraft.client.Screenshot;
import net.minecraft.resources.ResourceLocation;
import net.minecraftforge.client.event.EntityRenderersEvent;
import net.minecraftforge.client.event.ModelEvent;
import net.minecraftforge.client.event.RenderTooltipEvent;
import net.minecraftforge.common.MinecraftForge;
import net.minecraftforge.event.TickEvent;
import net.minecraftforge.eventbus.api.IEventBus;

public class ClientSetup {
   static final ResourceLocation COG = new ResourceLocation("bazarchino", "block/traveler_cog");

   public static void init(IEventBus bus) {
      bus.addListener((ModelEvent.RegisterAdditional e) -> e.register(COG));
      bus.addListener((EntityRenderersEvent.RegisterRenderers e) -> {
         e.registerBlockEntityRenderer(BazarMod.TUBE_BE.get(), context -> new TubeRenderer<>());
         e.registerBlockEntityRenderer(BazarMod.TRAVELER_BE.get(), context -> new TravelerRenderer());
      });
      MinecraftForge.EVENT_BUS.addListener((TickEvent.ClientTickEvent e) -> {
         if (e.phase == TickEvent.Phase.END && PhoneScreen.photoIn >= 0 && PhoneScreen.photoIn-- <= 0) {
            Minecraft mc = Minecraft.getInstance();
            Screenshot.grab(mc.gameDirectory, mc.getMainRenderTarget(), message -> mc.execute(() -> mc.gui.getChat().addMessage(message)));
         }
      });
      // hide_tooltip de 1.21
      MinecraftForge.EVENT_BUS.addListener((RenderTooltipEvent.Pre e) -> {
         if (e.getItemStack().hasTag() && e.getItemStack().getTag().getBoolean("bz_ht")) e.setCanceled(true);
      });
      TableScreens.init(bus);
   }
}
