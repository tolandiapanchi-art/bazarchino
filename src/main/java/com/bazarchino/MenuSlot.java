package com.bazarchino;

import java.util.function.Consumer;
import java.util.function.Predicate;
import net.minecraft.world.Container;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.inventory.Slot;
import net.minecraft.world.item.ItemStack;

/** Ranura con filtro y aviso al sacar. */
final class MenuSlot extends Slot {
   private final Predicate<ItemStack> place;
   private final Consumer<Player> taken;

   MenuSlot(Container container, int index, int x, int y, Predicate<ItemStack> place, Consumer<Player> taken) {
      super(container, index, x, y);
      this.place = place;
      this.taken = taken;
   }

   @Override
   public boolean mayPlace(ItemStack stack) {
      return this.place.test(stack);
   }

   @Override
   public void onTake(Player player, ItemStack stack) {
      this.taken.accept(player);
      super.onTake(player, stack);
   }
}
