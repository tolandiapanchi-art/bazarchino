package com.bazarchino;

import net.minecraft.nbt.NbtUtils;
import net.minecraftforge.common.capabilities.Capability;
import net.minecraftforge.common.capabilities.ForgeCapabilities;
import net.minecraftforge.common.util.LazyOptional;
import java.util.Comparator;
import java.util.List;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.Containers;
import net.minecraft.world.entity.npc.AbstractVillager;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.trading.MerchantOffer;
import net.minecraft.world.level.block.entity.BlockEntity;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.AABB;
import net.minecraftforge.items.IItemHandler;
import net.minecraftforge.items.ItemHandlerHelper;
import net.minecraftforge.items.ItemStackHandler;

public class SinkBlockEntity extends BlockEntity {
   public static final int RANGE = 12;
   public final ItemStackHandler input = this.handler(18);
   public final ItemStackHandler output = this.handler(18);
   ItemStack filter = ItemStack.EMPTY;
   final IItemHandler external = new IItemHandler() {
      public int getSlots() {
         return SinkBlockEntity.this.input.getSlots() + SinkBlockEntity.this.output.getSlots();
      }

      public ItemStack getStackInSlot(int s) {
         return s < SinkBlockEntity.this.input.getSlots()
            ? SinkBlockEntity.this.input.getStackInSlot(s)
            : SinkBlockEntity.this.output.getStackInSlot(s - SinkBlockEntity.this.input.getSlots());
      }

      public ItemStack insertItem(int s, ItemStack stack, boolean sim) {
         return s < SinkBlockEntity.this.input.getSlots() ? SinkBlockEntity.this.input.insertItem(s, stack, sim) : stack;
      }

      public ItemStack extractItem(int s, int amount, boolean sim) {
         return s < SinkBlockEntity.this.input.getSlots()
            ? ItemStack.EMPTY
            : SinkBlockEntity.this.output.extractItem(s - SinkBlockEntity.this.input.getSlots(), amount, sim);
      }

      public int getSlotLimit(int s) {
         return 64;
      }

      public boolean isItemValid(int s, ItemStack stack) {
         return s < SinkBlockEntity.this.input.getSlots();
      }
   };

   public SinkBlockEntity(BlockPos pos, BlockState state) {
      super((BlockEntityType)BazarMod.SINK_BE.get(), pos, state);
   }

   private ItemStackHandler handler(int size) {
      return new ItemStackHandler(size) {
         protected void onContentsChanged(int slot) {
            SinkBlockEntity.this.setChanged();
         }
      };
   }

   public boolean canAccept0(ItemStack stack) {
      return ItemHandlerHelper.insertItem(this.input, stack, true).getCount() < stack.getCount();
   }

   public ItemStack receive0(ItemStack stack) {
      ItemStack rest = ItemHandlerHelper.insertItem(this.input, stack, false);
      if (rest.getCount() < stack.getCount()) {
         this.flash(SoundEvents.AMETHYST_BLOCK_CHIME, false);
      }

      return rest;
   }

   void tick() {
      if ((this.level.getGameTime() + this.worldPosition.asLong()) % 10L == 0L) {
         if (this.trade()) {
            this.flash(SoundEvents.VILLAGER_YES, true);
         }

         if (!((SinkBlock)this.getBlockState().getBlock()).stash) {
            this.pushDown();
         }
      }
   }

   public boolean trade0() {
      boolean empty = true;

      for (int i = 0; i < this.input.getSlots(); i++) {
         empty &= this.input.getStackInSlot(i).isEmpty();
      }

      if (empty) {
         return false;
      } else {
         List<AbstractVillager> merchants = this.level
            .getEntitiesOfClass(AbstractVillager.class, new AABB(this.worldPosition).inflate(12.0, 4.0, 12.0), v -> v.isAlive() && !v.getOffers().isEmpty());
         merchants.sort(Comparator.comparingDouble(v -> v.distanceToSqr(this.worldPosition.getCenter())));

         for (AbstractVillager merchant : merchants) {
            for (MerchantOffer offer : merchant.getOffers()) {
               if (!offer.isOutOfStock()) {
                  ItemStack result = offer.assemble();
                  if ((this.filter.isEmpty() || ItemStack.isSameItemSameTags(this.filter, result.copyWithCount(1)))
                     && ItemHandlerHelper.insertItem(this.output, result.copy(), true).isEmpty()) {
                     ItemStackHandler trial = new ItemStackHandler(this.input.getSlots());

                     for (int i = 0; i < this.input.getSlots(); i++) {
                        trial.setStackInSlot(i, this.input.getStackInSlot(i).copy());
                     }

                     if (pay(trial, offer.getCostA(), offer.getCostA().getCount())
                        && (offer.getCostB().isEmpty() || pay(trial, offer.getCostB(), offer.getCostB().getCount()))) {
                        for (int i = 0; i < this.input.getSlots(); i++) {
                           this.input.setStackInSlot(i, trial.getStackInSlot(i));
                        }

                        ItemHandlerHelper.insertItem(this.output, result, false);
                        offer.increaseUses();
                        return true;
                     }
                  }
               }
            }
         }

         return false;
      }
   }

   private static boolean pay(ItemStackHandler from, ItemStack cost, int amount) {
      for (int i = 0; i < from.getSlots() && amount > 0; i++) {
         ItemStack stack = from.getStackInSlot(i);
         if (!stack.isEmpty() && ItemStack.isSameItem(stack, cost) && (!cost.hasTag() || NbtUtils.compareNbt(cost.getTag(), stack.getTag(), true))) {
            amount -= from.extractItem(i, amount, false).getCount();
         }
      }

      return amount <= 0;
   }

   private void pushDown() {
      IItemHandler below = FunnelBlockEntity.handlerAt(this.level, this.worldPosition.below(), Direction.UP);
      if (below != null) {
         for (int i = 0; i < this.output.getSlots(); i++) {
            ItemStack stack = this.output.getStackInSlot(i);
            if (!stack.isEmpty()) {
               ItemStack rest = ItemHandlerHelper.insertItem(below, stack.copy(), false);
               if (rest.getCount() != stack.getCount()) {
                  this.output.setStackInSlot(i, rest);
               }
            }
         }
      }
   }

   private void flash(SoundEvent sound, boolean traded) {
      BlockState state = this.getBlockState();
      this.level.setBlock(this.worldPosition, (BlockState)state.setValue(SinkBlock.ACTIVE, true), 2);
      this.level.scheduleTick(this.worldPosition, state.getBlock(), traded ? 20 : 8);
      this.level.playSound(null, this.worldPosition, sound, SoundSource.BLOCKS, 0.6F, 1.2F);
      ((ServerLevel)this.level)
         .sendParticles(
            traded ? ParticleTypes.HAPPY_VILLAGER : ParticleTypes.WITCH,
            this.worldPosition.getX() + 0.5,
            this.worldPosition.getY() + 1.1,
            this.worldPosition.getZ() + 0.5,
            traded ? 10 : 4,
            0.3,
            0.2,
            0.3,
            0.0
         );
   }

   int give(Player player, ItemStackHandler from) {
      int total = 0;

      for (int i = 0; i < from.getSlots(); i++) {
         ItemStack stack = from.extractItem(i, 64, false);
         if (!stack.isEmpty()) {
            total += stack.getCount();
            ItemHandlerHelper.giveItemToPlayer(player, stack);
         }
      }

      return total;
   }

   void drop() {
      for (ItemStackHandler h : List.of(this.input, this.output)) {
         for (int i = 0; i < h.getSlots(); i++) {
            Containers.dropItemStack(this.level, this.worldPosition.getX(), this.worldPosition.getY(), this.worldPosition.getZ(), h.getStackInSlot(i));
         }
      }
   }

   protected void saveAdditional(CompoundTag tag) {
      super.saveAdditional(tag);
      tag.put("Input", this.input.serializeNBT());
      tag.put("Output", this.output.serializeNBT());
      tag.put("Filter", this.filter.save(new CompoundTag()));
   }

   public void load(CompoundTag tag) {
      super.load(tag);
      if (tag.contains("Input")) {
         this.input.deserializeNBT(tag.getCompound("Input"));
      }

      if (tag.contains("Output")) {
         this.output.deserializeNBT(tag.getCompound("Output"));
      }

      this.filter = ItemStack.of(tag.getCompound("Filter"));
   }

   private final LazyOptional<IItemHandler> capability = LazyOptional.of(() -> this.external);

   @Override
   public <T> LazyOptional<T> getCapability(Capability<T> cap, Direction side) {
      return cap == ForgeCapabilities.ITEM_HANDLER ? this.capability.cast() : super.getCapability(cap, side);
   }

   @Override
   public void invalidateCaps() {
      super.invalidateCaps();
      this.capability.invalidate();
   }

   public boolean canAccept(ItemStack var1) {
      return Sales.canAccept(this, var1);
   }

   public ItemStack receive(ItemStack var1) {
      return Sales.receive(this, var1);
   }

   public boolean trade() {
      return Sales.trade(this);
   }
}
