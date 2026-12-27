package com.bazarchino;

import net.minecraft.world.level.Level;
import net.minecraftforge.common.capabilities.Capability;
import net.minecraftforge.common.capabilities.ForgeCapabilities;
import net.minecraftforge.common.util.LazyOptional;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.block.entity.BlockEntity;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraftforge.items.IItemHandler;
import net.minecraftforge.items.ItemHandlerHelper;
import net.minecraftforge.items.ItemStackHandler;

public class FunnelBlockEntity extends BlockEntity {
   private static final int BATCH = 16;
   final ItemStackHandler buffer = new ItemStackHandler(9) {
      protected void onContentsChanged(int slot) {
         FunnelBlockEntity.this.setChanged();
      }
   };
   final IItemHandler external = new IItemHandler() {
      public int getSlots() {
         return FunnelBlockEntity.this.buffer.getSlots();
      }

      public ItemStack getStackInSlot(int slot) {
         return FunnelBlockEntity.this.buffer.getStackInSlot(slot);
      }

      public ItemStack insertItem(int slot, ItemStack stack, boolean simulate) {
         return FunnelBlockEntity.this.buffer.insertItem(slot, stack, simulate);
      }

      public ItemStack extractItem(int slot, int amount, boolean simulate) {
         return ItemStack.EMPTY;
      }

      public int getSlotLimit(int slot) {
         return FunnelBlockEntity.this.buffer.getSlotLimit(slot);
      }

      public boolean isItemValid(int slot, ItemStack stack) {
         return true;
      }
   };

   public FunnelBlockEntity(BlockPos pos, BlockState state) {
      super((BlockEntityType)BazarMod.FUNNEL_BE.get(), pos, state);
   }

   public static IItemHandler handlerAt(Level level, BlockPos pos, Direction side) {
      BlockEntity be = level.getBlockEntity(pos);
      return be == null ? null : be.getCapability(ForgeCapabilities.ITEM_HANDLER, side).resolve().orElse(null);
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

   public ItemStack insert(ItemStack stack) {
      return ItemHandlerHelper.insertItem(this.buffer, stack, false);
   }

   void tick() {
      if ((this.level.getGameTime() + this.worldPosition.asLong()) % 8L == 0L) {
         this.pull();

         for (int i = 0; i < this.buffer.getSlots(); i++) {
            ItemStack stack = this.buffer.getStackInSlot(i);
            if (!stack.isEmpty() && this.send(stack, i)) {
               return;
            }
         }
      }
   }

   private void pull() {
      Direction facing = (Direction)this.getBlockState().getValue(FunnelBlock.FACING);
      IItemHandler source = handlerAt(this.level, this.worldPosition.relative(facing), facing.getOpposite());
      if (source != null) {
         for (int i = 0; i < source.getSlots(); i++) {
            ItemStack peek = source.extractItem(i, 16, true);
            if (!peek.isEmpty() && this.insert0(peek, true).isEmpty() && this.tubeFor(peek) != null) {
               this.insert0(source.extractItem(i, peek.getCount(), false), false);
               return;
            }
         }
      }
   }

   private ItemStack insert0(ItemStack stack, boolean simulate) {
      return ItemHandlerHelper.insertItem(this.buffer, stack, simulate);
   }

   private Direction tubeFor(ItemStack stack) {
      for (Direction dir : Direction.values()) {
         BlockPos pos = this.worldPosition.relative(dir);
         if (TubeNode.connected(this.level.getBlockState(pos), dir.getOpposite())
            && this.level.getBlockEntity(pos) instanceof TubeNode tube
            && tube.contents().canAccept()
            && TubeNode.route(this.level, pos, stack) != null) {
            return dir;
         }
      }

      return null;
   }

   private boolean send(ItemStack stack, int slot) {
      Direction dir = this.tubeFor(stack);
      if (dir == null) {
         return false;
      } else {
         TubeNode tube = (TubeNode)this.level.getBlockEntity(this.worldPosition.relative(dir));
         tube.contents().add(this.buffer.extractItem(slot, 16, false), dir.getOpposite());
         this.level.playSound(null, this.worldPosition, SoundEvents.DISPENSER_LAUNCH, SoundSource.BLOCKS, 0.2F, 1.8F);
         ((ServerLevel)this.level)
            .sendParticles(
               ParticleTypes.POOF,
               this.worldPosition.getX() + 0.5 + dir.getStepX() * 0.4,
               this.worldPosition.getY() + 0.5 + dir.getStepY() * 0.4,
               this.worldPosition.getZ() + 0.5 + dir.getStepZ() * 0.4,
               2,
               0.05,
               0.05,
               0.05,
               0.01
            );
         return true;
      }
   }

   protected void saveAdditional(CompoundTag tag) {
      super.saveAdditional(tag);
      tag.put("Buffer", this.buffer.serializeNBT());
   }

   public void load(CompoundTag tag) {
      super.load(tag);
      this.buffer.deserializeNBT(tag.getCompound("Buffer"));
   }
}
