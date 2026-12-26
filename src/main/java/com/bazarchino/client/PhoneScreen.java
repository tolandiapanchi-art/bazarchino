package com.bazarchino.client;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

import com.bazarchino.BazarMod;
import com.bazarchino.PhoneNet;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.ClickEvent;
import net.minecraft.network.chat.CommonComponents;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.MutableComponent;
import net.minecraft.network.chat.Style;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.FormattedCharSequence;
import net.neoforged.neoforge.network.PacketDistributor;

public class PhoneScreen extends Screen {
    private static final int W = 110, H = 200;
    private static final ResourceLocation FRAME = rl("textures/gui/phone.png");
    private static final ResourceLocation APP_BG = rl("textures/gui/phone_app.png");

    private record App(String icon, String name, String hint, int page) {}
    private record Line(FormattedCharSequence text, int x, int y) {}

    private List<Component> pages;
    private final List<App> apps = new ArrayList<>();
    private final List<Line> lines = new ArrayList<>();
    /** -1 es la pantalla de inicio. */
    private int page = -1;
    private int scroll;
    private int refreshIn = -1;
    static int photoIn = -1;

    public PhoneScreen(List<Component> pages) {
        super(Component.literal("Phone"));
        this.pages = pages;
    }

    private static ResourceLocation rl(String path) {
        return ResourceLocation.fromNamespaceAndPath(BazarMod.ID, path);
    }

    public static void receive(PhoneNet.Pages payload) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.screen instanceof PhoneScreen phone) {
            phone.pages = payload.pages();
            phone.buildApps();
            if (phone.page >= phone.pages.size())
                phone.page = -1;
        } else if (payload.open()) {
            mc.setScreen(new PhoneScreen(payload.pages()));
        }
    }

    private int left() { return (width - W) / 2; }
    private int top() { return Math.max(2, (height - H - 26) / 2); }

    @Override
    protected void init() {
        buildApps();
        addRenderableWidget(Button.builder(CommonComponents.GUI_DONE, b -> onClose())
            .bounds(width / 2 - 75, top() + H + 4, 150, 20).build());
    }

    private void buildApps() {
        apps.clear();
        for (int i = 0; i < pages.size(); i++) {
            if (i == 0) {
                apps.add(new App("whatsapp", "WhatsApp", "Tus chats", 0));
            } else {
                // el título de cada chat es su primer texto visible
                String name = content(pages.get(i)).getString().strip().split("\n")[0].strip();
                apps.add(new App("chat", name, "Chat con " + name, i));
            }
        }
        apps.add(new App("camera", "Cámara", "Hacer una foto", -2));
        apps.add(new App("power", "Apagar", "Cerrar el móvil", -3));
    }

    /** La página sin el dibujo del móvil que usaba el libro. */
    private static Component content(Component page) {
        MutableComponent out = Component.empty();
        for (Component part : page.getSiblings()) {
            if (!part.getStyle().getFont().getNamespace().equals(BazarMod.ID))
                out.append(part);
        }
        return page.getSiblings().isEmpty() ? page : out;
    }

    private int iconX(int i) { return left() + 12 + (i % 3) * 30; }
    private int iconY(int i) { return top() + 34 + (i / 3) * 34; }

    @Override
    public void renderBackground(GuiGraphics g, int mouseX, int mouseY, float partial) {
        super.renderBackground(g, mouseX, mouseY, partial);
        g.blit(page < 0 ? FRAME : APP_BG, left(), top(), 0, 0, W, H, W, H);
    }

    @Override
    public void render(GuiGraphics g, int mouseX, int mouseY, float partial) {
        super.render(g, mouseX, mouseY, partial);
        int color = page < 0 ? 0xFFFFFFFF : 0xFF222222;
        g.drawString(font, LocalTime.now().format(DateTimeFormatter.ofPattern("HH:mm")), left() + 10, top() + 16, color, false);
        g.drawString(font, "100%", left() + W - 34, top() + 16, color, false);
        lines.clear();
        if (page < 0) {
            App hovered = null;
            for (int i = 0; i < apps.size(); i++) {
                int x = iconX(i), y = iconY(i);
                g.blit(rl("textures/gui/icon_" + apps.get(i).icon + ".png"), x, y, 0, 0, 24, 24, 24, 24);
                if (apps.get(i).icon.equals("chat"))
                    g.drawCenteredString(font, apps.get(i).name.substring(0, Math.min(1, apps.get(i).name.length())), x + 12, y + 8, 0xFFFFFFFF);
                if (mouseX >= x && mouseX < x + 24 && mouseY >= y && mouseY < y + 24)
                    hovered = apps.get(i);
            }
            if (hovered != null)
                g.renderComponentTooltip(font, List.of(Component.literal(hovered.name),
                    Component.literal(hovered.hint).withColor(0xAAAAAA)), mouseX, mouseY);
            return;
        }
        g.drawString(font, "< Inicio", left() + 10, top() + 30, 0xFF1565C0, false);
        g.enableScissor(left() + 7, top() + 42, left() + W - 7, top() + H - 10);
        int y = top() + 44 - scroll;
        for (FormattedCharSequence line : font.split(content(pages.get(page)), W - 20)) {
            g.drawString(font, line, left() + 10, y, 0xFF222222, false);
            if (y > top() + 34 && y < top() + H - 14)
                lines.add(new Line(line, left() + 10, y));
            y += 10;
        }
        g.disableScissor();
        Style style = styleAt(mouseX, mouseY);
        if (style != null && style.getHoverEvent() != null)
            g.renderComponentHoverEffect(font, style, mouseX, mouseY);
    }

    private Style styleAt(double mouseX, double mouseY) {
        for (Line line : lines) {
            if (mouseY >= line.y && mouseY < line.y + 10 && mouseX >= line.x && mouseX < line.x + font.width(line.text))
                return font.getSplitter().componentStyleAtWidth(line.text, (int) (mouseX - line.x));
        }
        return null;
    }

    @Override
    public boolean mouseClicked(double mouseX, double mouseY, int button) {
        if (super.mouseClicked(mouseX, mouseY, button))
            return true;
        if (button != 0)
            return false;
        if (page < 0) {
            for (int i = 0; i < apps.size(); i++) {
                int x = iconX(i), y = iconY(i);
                if (mouseX >= x && mouseX < x + 24 && mouseY >= y && mouseY < y + 24) {
                    open(apps.get(i));
                    return true;
                }
            }
            return false;
        }
        if (mouseY >= top() + 28 && mouseY < top() + 40 && mouseX >= left() + 8 && mouseX < left() + 60) {
            page = -1;
            return true;
        }
        Style style = styleAt(mouseX, mouseY);
        if (style != null && style.getClickEvent() != null
            && style.getClickEvent().getAction() == ClickEvent.Action.RUN_COMMAND) {
            String command = style.getClickEvent().getValue().replaceFirst("^/", "");
            if (command.startsWith("trigger ")) {
                minecraft.player.connection.sendCommand(command);
                refreshIn = 10;
                return true;
            }
        }
        return false;
    }

    private void open(App app) {
        if (app.page == -3) {
            onClose();
        } else if (app.page == -2) {
            onClose();
            photoIn = 3;
        } else {
            page = app.page;
            scroll = 0;
            PacketDistributor.sendToServer(new PhoneNet.Refresh());
        }
    }

    @Override
    public boolean mouseScrolled(double x, double y, double dx, double dy) {
        scroll = Math.clamp((int) (scroll - dy * 10), 0, 300);
        return true;
    }

    @Override
    public void tick() {
        // dos refrescos: el datapack reescribe el libro un tick después
        if (refreshIn >= 0 && (refreshIn == 0 || refreshIn == 6))
            PacketDistributor.sendToServer(new PhoneNet.Refresh());
        if (refreshIn >= 0)
            refreshIn--;
    }

    @Override
    public boolean isPauseScreen() {
        return false;
    }
}
