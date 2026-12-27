package com.bazarchino.client;

import net.minecraft.client.gui.screens.MenuScreens;
import com.bazarchino.TableMenu;
import com.bazarchino.Tables;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.inventory.AbstractContainerScreen;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.inventory.MenuType;
import net.minecraftforge.eventbus.api.IEventBus;
import net.minecraftforge.fml.event.lifecycle.FMLClientSetupEvent;

public final class TableScreens {
   public static void init(IEventBus var0) {
      CookScreens.init(var0);
      var0.addListener(FMLClientSetupEvent.class, e -> e.enqueueWork(() -> {
         MenuScreens.register(Tables.CIGAR_MENU.get(), TableScreens.TableScreen::new);
         MenuScreens.register(Tables.BAGGIE_MENU.get(), TableScreens.TableScreen::new);
      }));
   }

   public static class TableScreen extends AbstractContainerScreen<TableMenu> {
      private final ResourceLocation bg;

      public TableScreen(TableMenu var1, Inventory var2, Component var3) {
         super(var1, var2, var3);
         this.imageWidth = 176;
         this.imageHeight = 166;
         this.bg = new ResourceLocation("bazarchino", var1.kind == 0 ? "textures/gui/mesa_cigar.png" : "textures/gui/mesa_baggie.png");
      }

      protected void renderBg(GuiGraphics var1, float var2, int var3, int var4) {
         var1.blit(this.bg, this.leftPos, this.topPos, 0.0F, 0.0F, 176, 166, 176, 166);
      }

      public void render(GuiGraphics var1, int var2, int var3, float var4) {
         this.renderBackground(var1);
         super.render(var1, var2, var3, var4);
         this.renderTooltip(var1, var2, var3);
      }
   }
}
