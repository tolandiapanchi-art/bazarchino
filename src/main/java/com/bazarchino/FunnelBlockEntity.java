package com.bazarchino;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.HolderLookup;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.block.entity.BlockEntity;
import net.minecraft.world.level.block.state.BlockState;
import net.neoforged.neoforge.capabilities.Capabilities;
import net.neoforged.neoforge.items.IItemHandler;
import net.neoforged.neoforge.items.ItemHandlerHelper;
import net.neoforged.neoforge.items.ItemStackHandler;

public class FunnelBlockEntity extends BlockEntity {
    private static final int BATCH = 16;

    final ItemStackHandler buffer = new ItemStackHandler(9) {
        @Override
        protected void onContentsChanged(int slot) {
            setChanged();
        }
    };

    /** Lo que ven tolvas y embudos de Create: solo meter. */
    final IItemHandler external = new IItemHandler() {
        public int getSlots() { return buffer.getSlots(); }
        public ItemStack getStackInSlot(int slot) { return buffer.getStackInSlot(slot); }
        public ItemStack insertItem(int slot, ItemStack stack, boolean simulate) { return buffer.insertItem(slot, stack, simulate); }
        public ItemStack extractItem(int slot, int amount, boolean simulate) { return ItemStack.EMPTY; }
        public int getSlotLimit(int slot) { return buffer.getSlotLimit(slot); }
        public boolean isItemValid(int slot, ItemStack stack) { return true; }
    };

    public FunnelBlockEntity(BlockPos pos, BlockState state) {
        super(BazarMod.FUNNEL_BE.get(), pos, state);
    }

    public ItemStack insert(ItemStack stack) {
        return ItemHandlerHelper.insertItem(buffer, stack, false);
    }

    void tick() {
        if ((level.getGameTime() + worldPosition.asLong()) % 8 != 0)
            return;
        pull();
        for (int i = 0; i < buffer.getSlots(); i++) {
            ItemStack stack = buffer.getStackInSlot(i);
            if (!stack.isEmpty() && send(stack, i))
                return;
        }
    }

    private void pull() {
        Direction facing = getBlockState().getValue(FunnelBlock.FACING);
        IItemHandler source = level.getCapability(Capabilities.ItemHandler.BLOCK,
            worldPosition.relative(facing), facing.getOpposite());
        if (source == null)
            return;
        for (int i = 0; i < source.getSlots(); i++) {
            ItemStack peek = source.extractItem(i, BATCH, true);
            if (peek.isEmpty() || !insert0(peek, true).isEmpty() || tubeFor(peek) == null)
                continue;
            insert0(source.extractItem(i, peek.getCount(), false), false);
            return;
        }
    }

    private ItemStack insert0(ItemStack stack, boolean simulate) {
        return ItemHandlerHelper.insertItem(buffer, stack, simulate);
    }

    /** Lado por el que hay un tubo libre con camino hasta un receptor. */
    private Direction tubeFor(ItemStack stack) {
        for (Direction dir : Direction.values()) {
            BlockPos pos = worldPosition.relative(dir);
            if (TubeNode.connected(level.getBlockState(pos), dir.getOpposite())
                && level.getBlockEntity(pos) instanceof TubeNode tube
                && tube.contents().canAccept() && TubeNode.route(level, pos, stack) != null)
                return dir;
        }
        return null;
    }

    private boolean send(ItemStack stack, int slot) {
        Direction dir = tubeFor(stack);
        if (dir == null)
            return false;
        TubeNode tube = (TubeNode) level.getBlockEntity(worldPosition.relative(dir));
        tube.contents().add(buffer.extractItem(slot, BATCH, false), dir.getOpposite());
        level.playSound(null, worldPosition, SoundEvents.DISPENSER_LAUNCH, SoundSource.BLOCKS, 0.2f, 1.8f);
        ((ServerLevel) level).sendParticles(ParticleTypes.POOF, worldPosition.getX() + 0.5 + dir.getStepX() * 0.4,
            worldPosition.getY() + 0.5 + dir.getStepY() * 0.4, worldPosition.getZ() + 0.5 + dir.getStepZ() * 0.4,
            2, 0.05, 0.05, 0.05, 0.01);
        return true;
    }

    @Override
    protected void saveAdditional(CompoundTag tag, HolderLookup.Provider registries) {
        super.saveAdditional(tag, registries);
        tag.put("Buffer", buffer.serializeNBT(registries));
    }

    @Override
    protected void loadAdditional(CompoundTag tag, HolderLookup.Provider registries) {
        super.loadAdditional(tag, registries);
        buffer.deserializeNBT(registries, tag.getCompound("Buffer"));
    }
}
