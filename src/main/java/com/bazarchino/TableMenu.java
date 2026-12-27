package com.bazarchino;

import net.minecraft.world.SimpleContainer;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.inventory.AbstractContainerMenu;
import net.minecraft.world.inventory.ContainerLevelAccess;
import net.minecraft.world.inventory.MenuType;
import net.minecraft.world.inventory.Slot;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.block.Block;

public class TableMenu extends AbstractContainerMenu {
   public final int kind;
   private final ContainerLevelAccess access;
   private final SimpleContainer in = new SimpleContainer(2) {
      public void setChanged() {
         super.setChanged();
         TableMenu.this.update();
      }
   };
   private final SimpleContainer out = new SimpleContainer(1);
   private Slot result;

   public TableMenu(int var1, Inventory var2, int var3, ContainerLevelAccess var4) {
      super((MenuType)(var3 == 0 ? Tables.CIGAR_MENU : Tables.BAGGIE_MENU).get(), var1);
      this.kind = var3;
      this.access = var4;

      for (final int var5 = 0; var5 < 2; var5++) {
         this.addSlot(new Slot(this.in, var5, 44 + var5 * 26, 35) {
            public boolean mayPlace(ItemStack var1) {
               return TableMenu.this.fits(var5, var1);
            }
         });
      }

      this.result = this.addSlot(new Slot(this.out, 0, 128, 35) {
         public boolean mayPlace(ItemStack var1) {
            return false;
         }

         public void onTake(Player var1, ItemStack var2x) {
            TableMenu.this.in.removeItem(0, 1);
            TableMenu.this.in.removeItem(1, 1);
            TableMenu.this.update();
         }
      });

      for (int var7 = 0; var7 < 3; var7++) {
         for (int var6 = 0; var6 < 9; var6++) {
            this.addSlot(new Slot(var2, 9 + var7 * 9 + var6, 8 + var6 * 18, 84 + var7 * 18));
         }
      }

      for (int var8 = 0; var8 < 9; var8++) {
         this.addSlot(new Slot(var2, var8, 8 + var8 * 18, 142));
      }
   }

   boolean fits(int var1, ItemStack var2) {
      if (CookItems.packable(this.kind, var1, var2)) {
         return true;
      } else if (this.kind == 0) {
         Item var3 = var1 == 0 ? Items.GUNPOWDER : Items.LEATHER;
         return var2.getItem() == var3;
      } else {
         return Sales.kind(var2).equals(var1 == 0 ? "cogollo" : "baggie");
      }
   }

   void update() {
      if (this.result != null) {
         boolean var1 = !this.in.getItem(0).isEmpty() && !this.in.getItem(1).isEmpty() && this.fits(0, this.in.getItem(0)) && this.fits(1, this.in.getItem(1));
         this.result.set(var1 ? this.product() : ItemStack.EMPTY);
         this.broadcastChanges();
      }
   }

   private ItemStack product() {
      ItemStack var10000 = CookItems.pack(this.kind, this.in);
      if (var10000 != null) {
         return var10000;
      } else {
         return CookItems.make(this.kind == 0 ? "cigar" : "envuelto", this.kind == 0 ? 8821 : 8952,
            this.kind == 0 ? "Cigar" : "Cogollo Envuelto", this.kind == 0 ? 16755200 : 43520);
      }
   }

   public ItemStack quickMoveStack(Player var1, int var2) {
      Slot var3 = (Slot)this.slots.get(var2);
      if (!var3.hasItem()) {
         return ItemStack.EMPTY;
      } else if (var2 == 2) {
         ItemStack var7 = var3.getItem().copy();
         ItemStack var8 = var7.copy();
         if (!this.moveItemStackTo(var8, 3, 39, true)) {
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
      return stillValid(this.access, var1, (Block)(this.kind == 0 ? Tables.CIGAR : Tables.BAGGIE).get());
   }

   public void removed(Player var1) {
      super.removed(var1);
      this.access.execute((var2, var3) -> this.clearContainer(var1, this.in));
   }
}
