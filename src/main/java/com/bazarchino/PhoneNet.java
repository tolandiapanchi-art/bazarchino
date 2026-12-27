package com.bazarchino;

import com.bazarchino.client.PhoneScreen;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.function.Supplier;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.nbt.Tag;
import net.minecraft.network.FriendlyByteBuf;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.WrittenBookItem;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.event.entity.player.PlayerInteractEvent.RightClickItem;
import net.minecraftforge.fml.DistExecutor;
import net.minecraftforge.network.NetworkDirection;
import net.minecraftforge.network.NetworkEvent;
import net.minecraftforge.network.NetworkRegistry;
import net.minecraftforge.network.PacketDistributor;
import net.minecraftforge.network.simple.SimpleChannel;

public class PhoneNet {
   private static final SimpleChannel CHANNEL = NetworkRegistry.newSimpleChannel(
      new ResourceLocation("bazarchino", "phone"), () -> "1", "1"::equals, "1"::equals);

   static void register() {
      CHANNEL.registerMessage(0, Pages.class, Pages::write, Pages::read, PhoneNet::onPages, Optional.of(NetworkDirection.PLAY_TO_CLIENT));
      CHANNEL.registerMessage(1, Refresh.class, (m, b) -> {}, b -> new Refresh(), PhoneNet::onRefresh, Optional.of(NetworkDirection.PLAY_TO_SERVER));
   }

   private static void onPages(Pages msg, Supplier<NetworkEvent.Context> ctx) {
      ctx.get().enqueueWork(() -> DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> PhoneScreen.receive(msg)));
      ctx.get().setPacketHandled(true);
   }

   private static void onRefresh(Refresh msg, Supplier<NetworkEvent.Context> ctx) {
      ctx.get().enqueueWork(() -> {
         ServerPlayer player = ctx.get().getSender();
         if (player != null) send(player, false);
      });
      ctx.get().setPacketHandled(true);
   }

   public static void refresh() {
      CHANNEL.sendToServer(new Refresh());
   }

   public static boolean isPhone(ItemStack stack) {
      return stack.hasTag() && "phone".equals(stack.getTag().getString("bz"));
   }

   static void useItem(RightClickItem event) {
      if (isPhone(event.getItemStack())) {
         event.setCanceled(true);
         event.setCancellationResult(InteractionResult.SUCCESS);
         if (event.getEntity() instanceof ServerPlayer player) send(player, true);
      }
   }

   private static void send(ServerPlayer player, boolean open) {
      for (InteractionHand hand : InteractionHand.values()) {
         ItemStack stack = player.getItemInHand(hand);
         if (isPhone(stack)) {
            ItemStack copy = stack.copy();
            WrittenBookItem.resolveBookComponents(copy, player.createCommandSourceStack().withPermission(2), player);
            List<Component> pages = new ArrayList<>();
            CompoundTag tag = copy.getTag();
            ListTag list = tag == null ? new ListTag() : tag.getList("pages", Tag.TAG_STRING);
            for (int i = 0; i < list.size(); i++) {
               Component page = null;
               try {
                  page = Component.Serializer.fromJson(list.getString(i));
               } catch (Exception ignored) {
               }
               pages.add(page == null ? Component.literal(list.getString(i)) : page);
            }
            CHANNEL.send(PacketDistributor.PLAYER.with(() -> player), new Pages(pages, open));
            return;
         }
      }
   }

   public record Pages(List<Component> pages, boolean open) {
      void write(FriendlyByteBuf buf) {
         buf.writeCollection(this.pages, FriendlyByteBuf::writeComponent);
         buf.writeBoolean(this.open);
      }

      static Pages read(FriendlyByteBuf buf) {
         return new Pages(buf.readList(FriendlyByteBuf::readComponent), buf.readBoolean());
      }
   }

   public record Refresh() {
   }
}
