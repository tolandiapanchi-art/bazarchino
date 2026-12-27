package com.bazarchino;

import net.minecraft.world.SimpleContainer;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.inventory.AbstractContainerMenu;
import net.minecraft.world.inventory.ContainerLevelAccess;
import net.minecraft.world.inventory.MenuType;
import net.minecraft.world.inventory.Slot;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.block.Block;

public class CookMenu extends AbstractContainerMenu {
   private final ContainerLevelAccess access;
   private final SimpleContainer in;
   private final SimpleContainer out;
   private Slot result;

   public CookMenu(int var1, Inventory var2, ContainerLevelAccess var3) {
      super((MenuType)CookTables.MENU.get(), var1);
      this.access = var3;
      this.out = new SimpleContainer(1);
      this.in = new SimpleContainer(2) {
         public void setChanged() {
            super.setChanged();
            CookMenu.this.update();
         }
      };
      this.addSlot(new Slot(this.in, 0, 44, 35) {
         public boolean mayPlace(ItemStack var1) {
            return CookItems.isBase(var1);
         }
      });
      this.addSlot(new Slot(this.in, 1, 70, 35) {
         public boolean mayPlace(ItemStack var1) {
            return CookItems.isReagent(var1);
         }
      });
      this.result = this.addSlot(new Slot(this.out, 0, 128, 35) {
         public boolean mayPlace(ItemStack var1) {
            return false;
         }

         public void onTake(Player var1, ItemStack var2x) {
            CookMenu.this.consume();
            super.onTake(var1, var2x);
         }
      });

      for (int var4 = 0; var4 < 3; var4++) {
         for (int var5 = 0; var5 < 9; var5++) {
            this.addSlot(new Slot(var2, 9 + var4 * 9 + var5, 8 + var5 * 18, 84 + var4 * 18));
         }
      }

      for (int var6 = 0; var6 < 9; var6++) {
         this.addSlot(new Slot(var2, var6, 8 + var6 * 18, 142));
      }
   }

   void consume() {
      ((Slot)this.slots.get(0)).remove(1);
      ((Slot)this.slots.get(1)).remove(1);
      this.in.setChanged();
   }

   void update() {
      if (this.result != null) {
         this.result.set(CookItems.cook(this.in.getItem(0), this.in.getItem(1)));
         this.broadcastChanges();
      }
   }

   public ItemStack quickMoveStack(Player var1, int var2) {
      Slot var3 = (Slot)this.slots.get(var2);
      if (!var3.hasItem()) {
         return ItemStack.EMPTY;
      } else if (var2 == 2) {
         ItemStack var7 = var3.getItem().copy();
         if (!this.moveItemStackTo(var7.copy(), 3, 39, true)) {
            return ItemStack.EMPTY;
         } else {
            var3.onTake(var1, var7);
            return ItemStack.EMPTY;
         }
      } else {
         ItemStack var4 = var3.getItem();
         ItemStack var5 = var4.copy();
         boolean var6 = var2 < 2 ? this.moveItemStackTo(var4, 3, 39, false) : this.moveItemStackTo(var4, 0, 2, false);
         if (!var6) {
            return ItemStack.EMPTY;
         } else {
            var3.setChanged();
            return var5;
         }
      }
   }

   public boolean canTakeItemForPickAll(ItemStack var1, Slot var2) {
      return var2 != this.result;
   }

   public boolean stillValid(Player var1) {
      return stillValid(this.access, var1, (Block)CookTables.COOKING.get());
   }

   public void removed(Player var1) {
      super.removed(var1);
      this.access.execute((var2, var3) -> this.clearContainer(var1, this.in));
   }
}
