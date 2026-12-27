package com.bazarchino;

import net.minecraft.network.chat.Component;
import net.minecraft.world.SimpleContainer;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;

public final class CookItems {
   static ItemStack make(String var0, int var1, String var2, int var3) {
      ItemStack var4 = new ItemStack(Items.PAPER, 1);
      var4.getOrCreateTag().putString("bz", var0);
      var4.getOrCreateTag().putInt("CustomModelData", var1);
      var4.setHoverName(Component.literal(var2).withStyle(s -> s.withColor(var3).withItalic(false)));
      return var4;
   }

   static boolean isBase(ItemStack var0) {
      if (var0.isEmpty()) {
         return false;
      } else {
         Item var1 = var0.getItem();
         return var1 == Items.AMETHYST_SHARD || var1 == Items.BROWN_MUSHROOM || "hoja_coca".equals(Sales.kind(var0));
      }
   }

   static boolean isReagent(ItemStack var0) {
      return var0.isEmpty() ? false : var0.getItem() == Items.GLOWSTONE_DUST || "gasolina".equals(Sales.kind(var0));
   }

   static ItemStack cook(ItemStack var0, ItemStack var1) {
      if (!var0.isEmpty() && !var1.isEmpty()) {
         boolean var2 = "gasolina".equals(Sales.kind(var1));
         if (var2 && "hoja_coca".equals(Sales.kind(var0))) {
            return make("cocaine", 8982, "Cocaine", 16777215);
         } else if (var2 && var0.getItem() == Items.AMETHYST_SHARD) {
            return make("cristal", 8986, "Cristal Azul", 5636095);
         } else {
            return var1.getItem() == Items.GLOWSTONE_DUST && var0.getItem() == Items.BROWN_MUSHROOM
               ? make("seta", 8988, "Seta Mágica", 16733695)
               : ItemStack.EMPTY;
         }
      } else {
         return ItemStack.EMPTY;
      }
   }

   static boolean packable(int var0, int var1, ItemStack var2) {
      if (var0 == 1 && var1 == 0 && !var2.isEmpty()) {
         String var3 = Sales.kind(var2);
         return "cocaine".equals(var3) || "cristal".equals(var3) || "seta".equals(var3);
      } else {
         return false;
      }
   }

   static ItemStack pack(int var0, SimpleContainer var1) {
      if (var0 != 1) {
         return null;
      } else {
         String var2 = Sales.kind(var1.getItem(0));
         if ("cocaine".equals(var2)) {
            return make("cocaine_baggie", 8983, "Cocaine Baggie", 16777215);
         } else if ("cristal".equals(var2)) {
            return make("cristal_baggie", 8987, "Cristal Azul Baggie", 5636095);
         } else {
            return "seta".equals(var2) ? make("seta_baggie", 8989, "Seta Mágica Baggie", 16733695) : null;
         }
      }
   }

   static int price(String var0) {
      if ("cocaine_baggie".equals(var0)) {
         return 5;
      } else if ("cristal_baggie".equals(var0)) {
         return 7;
      } else {
         return "seta_baggie".equals(var0) ? 3 : 0;
      }
   }
}
