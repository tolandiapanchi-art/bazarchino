package com.bazarchino.client;

import net.minecraft.util.Mth;
import com.bazarchino.PhoneNet;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.CommonComponents;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.MutableComponent;
import net.minecraft.network.chat.Style;
import net.minecraft.network.chat.ClickEvent.Action;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.FormattedCharSequence;

public class PhoneScreen extends Screen {
   private static final int W = 110;
   private static final int H = 200;
   private static final ResourceLocation FRAME = rl("textures/gui/phone.png");
   private static final ResourceLocation APP_BG = rl("textures/gui/phone_app.png");
   private List<Component> pages;
   private final List<PhoneScreen.App> apps = new ArrayList<>();
   private final List<PhoneScreen.Line> lines = new ArrayList<>();
   private int page = -1;
   private int scroll;
   private int refreshIn = -1;
   static int photoIn = -1;

   public PhoneScreen(List<Component> pages) {
      super(Component.literal("Phone"));
      this.pages = pages;
   }

   private static ResourceLocation rl(String path) {
      return new ResourceLocation("bazarchino", path);
   }

   public static void receive(PhoneNet.Pages payload) {
      Minecraft mc = Minecraft.getInstance();
      if (mc.screen instanceof PhoneScreen phone) {
         phone.pages = payload.pages();
         phone.buildApps();
         if (phone.page >= phone.pages.size()) {
            phone.page = -1;
         }
      } else if (payload.open()) {
         mc.setScreen(new PhoneScreen(payload.pages()));
      }
   }

   private int left() {
      return (this.width - 110) / 2;
   }

   private int top() {
      return Math.max(2, (this.height - 200 - 26) / 2);
   }

   protected void init() {
      this.buildApps();
      this.addRenderableWidget(
         Button.builder(CommonComponents.GUI_DONE, b -> this.onClose()).bounds(this.width / 2 - 75, this.top() + 200 + 4, 150, 20).build()
      );
   }

   private void buildApps() {
      this.pages = PhoneContacts.prepare(this.pages);
      this.apps.clear();

      for (int i = 0; i < this.pages.size(); i++) {
         if (i == 0) {
            this.apps.add(new PhoneScreen.App("whatsapp", "WhatsApp", "Tus chats", 0));
         } else {
            String name = content(this.pages.get(i)).getString().strip().split("\n")[0].strip();
            new PhoneScreen.App("chat", name, "Chat con " + name, i);
         }
      }

      this.apps.add(new PhoneScreen.App("camera", "Cámara", "Hacer una foto", -2));
      this.apps.add(new PhoneScreen.App("power", "Apagar", "Cerrar el móvil", -3));
   }

   private static Component content(Component page) {
      MutableComponent out = Component.empty();

      for (Component part : page.getSiblings()) {
         if (!part.getStyle().getFont().getNamespace().equals("bazarchino")) {
            out.append(part);
         }
      }

      return (Component)(page.getSiblings().isEmpty() ? page : out);
   }

   private int iconX(int i) {
      return this.left() + 12 + i % 3 * 30;
   }

   private int iconY(int i) {
      return this.top() + 34 + i / 3 * 34;
   }

   private void renderPhone(GuiGraphics g) {
      super.renderBackground(g);
      g.blit(this.page < 0 ? FRAME : APP_BG, this.left(), this.top(), 0.0F, 0.0F, 110, 200, 110, 200);
   }

   public void render(GuiGraphics g, int mouseX, int mouseY, float partial) {
      this.renderPhone(g);
      super.render(g, mouseX, mouseY, partial);
      int color = this.page < 0 ? -1 : -14540254;
      g.drawString(this.font, LocalTime.now().format(DateTimeFormatter.ofPattern("HH:mm")), this.left() + 10, this.top() + 16, color, false);
      g.drawString(this.font, "100%", this.left() + 110 - 34, this.top() + 16, color, false);
      this.lines.clear();
      if (this.page < 0) {
         PhoneScreen.App hovered = null;

         for (int i = 0; i < this.apps.size(); i++) {
            int x = this.iconX(i);
            int y = this.iconY(i);
            g.blit(rl("textures/gui/icon_" + this.apps.get(i).icon + ".png"), x, y, 0.0F, 0.0F, 24, 24, 24, 24);
            if (this.apps.get(i).icon.equals("chat")) {
               g.drawCenteredString(this.font, this.apps.get(i).name.substring(0, Math.min(1, this.apps.get(i).name.length())), x + 12, y + 8, -1);
            }

            if (mouseX >= x && mouseX < x + 24 && mouseY >= y && mouseY < y + 24) {
               hovered = this.apps.get(i);
            }
         }

         if (hovered != null) {
            g.renderComponentTooltip(this.font, List.of(Component.literal(hovered.name), Component.literal(hovered.hint).withStyle(s -> s.withColor(11184810))), mouseX, mouseY);
         }
      } else {
         g.drawString(this.font, "< Inicio", this.left() + 10, this.top() + 30, -15374912, false);
         g.enableScissor(this.left() + 7, this.top() + 42, this.left() + 110 - 7, this.top() + 200 - 10);
         int yx = this.top() + 44 - this.scroll;

         for (FormattedCharSequence line : this.font.split(content(this.pages.get(this.page)), 90)) {
            g.drawString(this.font, line, this.left() + 10, yx, -14540254, false);
            if (yx > this.top() + 34 && yx < this.top() + 200 - 14) {
               this.lines.add(new PhoneScreen.Line(line, this.left() + 10, yx));
            }

            yx += 10;
         }

         g.disableScissor();
         Style style = this.styleAt(mouseX, mouseY);
         if (style != null && style.getHoverEvent() != null) {
            g.renderComponentHoverEffect(this.font, style, mouseX, mouseY);
         }
      }
   }

   private Style styleAt(double mouseX, double mouseY) {
      for (PhoneScreen.Line line : this.lines) {
         if (mouseY >= line.y && mouseY < line.y + 10 && mouseX >= line.x && mouseX < line.x + this.font.width(line.text)) {
            return this.font.getSplitter().componentStyleAtWidth(line.text, (int)(mouseX - line.x));
         }
      }

      return null;
   }

   public boolean mouseClicked(double mouseX, double mouseY, int button) {
      this.page = PhoneContacts.click(this.page, this.styleAt(mouseX, mouseY));
      if (super.mouseClicked(mouseX, mouseY, button)) {
         return true;
      } else if (button != 0) {
         return false;
      } else if (this.page < 0) {
         for (int i = 0; i < this.apps.size(); i++) {
            int x = this.iconX(i);
            int y = this.iconY(i);
            if (mouseX >= x && mouseX < x + 24 && mouseY >= y && mouseY < y + 24) {
               this.open(this.apps.get(i));
               return true;
            }
         }

         return false;
      } else if (mouseY >= this.top() + 28 && mouseY < this.top() + 40 && mouseX >= this.left() + 8 && mouseX < this.left() + 60) {
         this.page = PhoneContacts.back(this.page);
         return true;
      } else {
         Style style = this.styleAt(mouseX, mouseY);
         if (style != null && style.getClickEvent() != null && style.getClickEvent().getAction() == Action.RUN_COMMAND) {
            String command = style.getClickEvent().getValue().replaceFirst("^/", "");
            if (command.startsWith("trigger ")) {
               this.minecraft.player.connection.sendCommand(command);
               this.refreshIn = 10;
               return true;
            }
         }

         return false;
      }
   }

   private void open(PhoneScreen.App app) {
      if (app.page == -3) {
         this.onClose();
      } else if (app.page == -2) {
         this.onClose();
         photoIn = 3;
      } else {
         this.page = app.page;
         this.scroll = 0;
         PhoneNet.refresh();
      }
   }

   public boolean mouseScrolled(double x, double y, double dy) {
      this.scroll = Mth.clamp((int)(this.scroll - dy * 10.0), 0, 300);
      return true;
   }

   public void tick() {
      if (this.refreshIn >= 0 && (this.refreshIn == 0 || this.refreshIn == 6)) {
         PhoneNet.refresh();
      }

      if (this.refreshIn >= 0) {
         this.refreshIn--;
      }
   }

   public boolean isPauseScreen() {
      return false;
   }

   private record App(String icon, String name, String hint, int page) {
   }

   private record Line(FormattedCharSequence text, int x, int y) {
   }
}
