package com.bazarchino;

import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;

public final class CookSales {
   static boolean trade(SinkBlockEntity var0) {
      if (((SinkBlock)var0.getBlockState().getBlock()).stash) {
         return false;
      } else {
         for (int var1 = 0; var1 < var0.input.getSlots(); var1++) {
            int var2 = CookItems.price(Sales.kind(var0.input.getStackInSlot(var1)));
            if (var2 > 0) {
               var0.input.extractItem(var1, 1, false);
               Sales.thank(var0.getLevel());
               Sales.send(var0, new ItemStack(Items.EMERALD, var2));
               return true;
            }
         }

         return false;
      }
   }
}
