package com.bazarchino.client;

import java.util.List;

import com.bazarchino.BazarMod;

import net.minecraft.client.Minecraft;
import net.minecraft.client.Screenshot;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.gui.screens.TitleScreen;
import net.minecraft.network.chat.Component;
import net.minecraft.world.item.ItemStack;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.common.NeoForge;

@Mod(value = BazarMod.ID, dist = Dist.CLIENT)
public class DevShot {
    private int t;

    public DevShot(IEventBus bus) {
        NeoForge.EVENT_BUS.addListener((ClientTickEvent.Post e) -> step(Minecraft.getInstance()));
    }

    private void step(Minecraft mc) {
        if (t == 0 && !(mc.screen instanceof TitleScreen))
            return;
        t++;
        if (t == 40)
            mc.setScreen(new PhoneScreen(List.of(
                Component.empty().append(Component.literal("    WhatsApp\n\n")).append(Component.literal("Paco: hola\n▶ Cigar\n▶ Cogollo")),
                Component.empty().append(Component.literal("    Paco\n\n")).append(Component.literal("Sin mensajes")))));
        if (t == 80)
            shot(mc, "movil.png");
        if (t == 90)
            mc.setScreen(new Screen(Component.literal("bloques")) {
                @Override
                public void render(GuiGraphics g, int mx, int my, float pt) {
                    g.fill(0, 0, width, height, 0xFF8B8B8B);
                    var blocks = List.of(BazarMod.DEAL_TUBE, BazarMod.TRAVELER_TUBE, BazarMod.DEAL_FUNNEL, BazarMod.DEAL_RECEPTOR, BazarMod.STASH);
                    for (int i = 0; i < blocks.size(); i++) {
                        g.pose().pushPose();
                        g.pose().translate(10 + i * 80, 60, 0);
                        g.pose().scale(4.5f, 4.5f, 1);
                        g.renderItem(new ItemStack(blocks.get(i).get()), 0, 0);
                        g.pose().popPose();
                        g.drawString(font, blocks.get(i).get().getName(), 6 + i * 80, 140, 0xFFFFFF);
                    }
                }
            });
        if (t == 130)
            shot(mc, "bloques.png");
        if (t == 170)
            mc.stop();
    }

    private void shot(Minecraft mc, String name) {
        Screenshot.grab(mc.gameDirectory, name, mc.getMainRenderTarget(), m -> {});
    }
}
