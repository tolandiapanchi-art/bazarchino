package com.bazarchino;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.network.chat.Component;
import net.minecraft.world.Containers;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.Level;
import net.minecraftforge.items.ItemHandlerHelper;

public final class Sales {
   static String kind(ItemStack var0) {
      return var0.hasTag() ? var0.getTag().getString("bz") : "";
   }

   static boolean isMoney(ItemStack var0) {
      return var0.getItem() == Items.EMERALD || var0.getItem() == Items.IRON_INGOT;
   }

   static boolean refuses(SinkBlockEntity var0, ItemStack var1) {
      return !((SinkBlock)var0.getBlockState().getBlock()).stash && isMoney(var1);
   }

   public static boolean canAccept(SinkBlockEntity var0, ItemStack var1) {
      return !refuses(var0, var1) && var0.canAccept0(var1);
   }

   public static ItemStack receive(SinkBlockEntity var0, ItemStack var1) {
      return refuses(var0, var1) ? var1 : var0.receive0(var1);
   }

   public static boolean trade(SinkBlockEntity var0) {
      if (CookSales.trade(var0)) {
         return true;
      } else if (((SinkBlock)var0.getBlockState().getBlock()).stash) {
         return var0.trade0();
      } else {
         int var1 = 0;

         ItemStack var3;
         while (true) {
            if (var1 >= var0.input.getSlots()) {
               return var0.trade0();
            }

            String var2 = kind(var0.input.getStackInSlot(var1));
            if (var2.equals("envuelto")) {
               var3 = new ItemStack(Items.EMERALD, 2);
               break;
            }

            if (var2.equals("cigar")) {
               var3 = new ItemStack(Items.IRON_INGOT, 12);
               break;
            }

            var1++;
         }

         var0.input.extractItem(var1, 1, false);
         thank(var0.getLevel());
         send(var0, var3);
         return true;
      }
   }

   static void thank(Level var0) {
      StringBuilder var1 = new StringBuilder("+34 6");

      for (int var2 = 0; var2 < 8; var2++) {
         if (var2 == 2 || var2 == 5) {
            var1.append(' ');
         }

         var1.append((int)(Math.random() * 10.0));
      }

      var0.getServer().getPlayerList().broadcastSystemMessage(Component.literal("[WhatsApp] " + var1 + ": Gracias por las cosas.").withStyle(s -> s.withColor(5635925)), false);
   }

   static void send(SinkBlockEntity var0, ItemStack var1) {
      Level var2 = var0.getLevel();
      BlockPos var3 = var0.getBlockPos();

      for (Direction var7 : Direction.values()) {
         BlockPos var8 = var3.relative(var7);
         if (var2.getBlockEntity(var8) instanceof TubeNode var9
            && TubeNode.connected(var2.getBlockState(var8), var7.getOpposite())
            && TubeNode.route(var2, var8, var1) != null
            && var9.contents().canAccept()) {
            var9.contents().add(var1, var7.getOpposite());
            return;
         }
      }

      ItemStack var11 = var1;

      for (int var12 = 0; var12 < 1 && !var11.isEmpty(); var12++) {
         var11 = ItemHandlerHelper.insertItem(var0.output, var11, false);
      }

      if (!var11.isEmpty()) {
         Containers.dropItemStack(var2, var3.getX(), var3.getY() + 1, var3.getZ(), var11);
      }
   }
}
