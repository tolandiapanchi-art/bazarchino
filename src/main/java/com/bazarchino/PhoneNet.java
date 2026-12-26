package com.bazarchino;

import java.util.List;

import net.minecraft.core.component.DataComponents;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.ComponentSerialization;
import net.minecraft.network.codec.ByteBufCodecs;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.WrittenBookItem;
import net.minecraft.world.item.component.CustomData;
import net.minecraft.world.item.component.WrittenBookContent;
import net.neoforged.neoforge.event.entity.player.PlayerInteractEvent;
import net.neoforged.neoforge.network.PacketDistributor;
import net.neoforged.neoforge.network.event.RegisterPayloadHandlersEvent;

/** El móvil: el datapack sigue escribiendo las páginas y el menú propio las muestra. */
public class PhoneNet {
    public record Pages(List<Component> pages, boolean open) implements CustomPacketPayload {
        public static final Type<Pages> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(BazarMod.ID, "pages"));
        public static final StreamCodec<RegistryFriendlyByteBuf, Pages> CODEC = StreamCodec.composite(
            ComponentSerialization.STREAM_CODEC.apply(ByteBufCodecs.list()), Pages::pages,
            ByteBufCodecs.BOOL, Pages::open, Pages::new);

        public Type<Pages> type() { return TYPE; }
    }

    public record Refresh() implements CustomPacketPayload {
        public static final Type<Refresh> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(BazarMod.ID, "refresh"));
        public static final StreamCodec<RegistryFriendlyByteBuf, Refresh> CODEC = StreamCodec.unit(new Refresh());

        public Type<Refresh> type() { return TYPE; }
    }

    static void register(RegisterPayloadHandlersEvent event) {
        var registrar = event.registrar("1");
        registrar.playToClient(Pages.TYPE, Pages.CODEC,
            (payload, context) -> com.bazarchino.client.PhoneScreen.receive(payload));
        registrar.playToServer(Refresh.TYPE, Refresh.CODEC, (payload, context) -> {
            if (context.player() instanceof ServerPlayer player)
                send(player, false);
        });
    }

    public static boolean isPhone(ItemStack stack) {
        CustomData data = stack.get(DataComponents.CUSTOM_DATA);
        return data != null && "phone".equals(data.copyTag().getString("bz"));
    }

    static void useItem(PlayerInteractEvent.RightClickItem event) {
        if (!isPhone(event.getItemStack()))
            return;
        event.setCanceled(true);
        event.setCancellationResult(InteractionResult.SUCCESS);
        if (event.getEntity() instanceof ServerPlayer player)
            send(player, true);
    }

    private static void send(ServerPlayer player, boolean open) {
        for (InteractionHand hand : InteractionHand.values()) {
            ItemStack stack = player.getItemInHand(hand);
            if (!isPhone(stack))
                continue;
            ItemStack copy = stack.copy();
            WrittenBookItem.resolveBookComponents(copy, player.createCommandSourceStack().withPermission(2), player);
            WrittenBookContent content = copy.get(DataComponents.WRITTEN_BOOK_CONTENT);
            List<Component> pages = content == null ? List.of() : content.getPages(false);
            PacketDistributor.sendToPlayer(player, new Pages(pages, open));
            return;
        }
    }
}
