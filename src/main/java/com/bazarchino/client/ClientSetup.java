package com.bazarchino.client;

import com.bazarchino.BazarMod;

import net.minecraft.client.Minecraft;
import net.minecraft.client.Screenshot;
import net.minecraft.client.resources.model.ModelResourceLocation;
import net.minecraft.resources.ResourceLocation;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.EntityRenderersEvent;
import net.neoforged.neoforge.client.event.ModelEvent;
import net.neoforged.neoforge.common.NeoForge;

@Mod(value = BazarMod.ID, dist = Dist.CLIENT)
public class ClientSetup {
    static final ModelResourceLocation COG = ModelResourceLocation.standalone(
        ResourceLocation.fromNamespaceAndPath(BazarMod.ID, "block/traveler_cog"));

    public ClientSetup(IEventBus bus) {
        bus.addListener((ModelEvent.RegisterAdditional e) -> e.register(COG));
        bus.addListener((EntityRenderersEvent.RegisterRenderers e) -> {
            e.registerBlockEntityRenderer(BazarMod.TUBE_BE.get(), context -> new TubeRenderer<>());
            e.registerBlockEntityRenderer(BazarMod.TRAVELER_BE.get(), context -> new TravelerRenderer());
        });
        NeoForge.EVENT_BUS.addListener((ClientTickEvent.Post e) -> {
            if (PhoneScreen.photoIn < 0 || PhoneScreen.photoIn-- > 0)
                return;
            Minecraft mc = Minecraft.getInstance();
            Screenshot.grab(mc.gameDirectory, mc.getMainRenderTarget(),
                message -> mc.execute(() -> mc.gui.getChat().addMessage(message)));
        });
    }
}
