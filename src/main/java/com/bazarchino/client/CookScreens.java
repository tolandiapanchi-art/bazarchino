package com.bazarchino.client;

import net.minecraft.client.gui.screens.MenuScreens;
import com.bazarchino.CookMenu;
import com.bazarchino.CookTables;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.inventory.AbstractContainerScreen;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.inventory.MenuType;
import net.minecraftforge.eventbus.api.IEventBus;
import net.minecraftforge.fml.event.lifecycle.FMLClientSetupEvent;

public final class CookScreens {
   public static void init(IEventBus var0) {
      var0.addListener(FMLClientSetupEvent.class, e -> e.enqueueWork(() -> MenuScreens.register(CookTables.MENU.get(), CookScreens.CookScreen::new)));
   }

   static class CookScreen extends AbstractContainerScreen<CookMenu> {
      private final ResourceLocation bg = new ResourceLocation("bazarchino", "textures/gui/cooking_table.png");

      CookScreen(CookMenu var1, Inventory var2, Component var3) {
         super(var1, var2, var3);
         this.imageWidth = 176;
         this.imageHeight = 166;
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
