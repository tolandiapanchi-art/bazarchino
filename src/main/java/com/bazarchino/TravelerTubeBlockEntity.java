package com.bazarchino;

import com.simibubi.create.content.kinetics.base.KineticBlockEntity;

import net.minecraft.core.BlockPos;
import net.minecraft.core.HolderLookup;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.world.level.block.state.BlockState;

public class TravelerTubeBlockEntity extends KineticBlockEntity implements TubeNode {
    private final TubeContents contents = new TubeContents(this::sync);

    public TravelerTubeBlockEntity(BlockPos pos, BlockState state) {
        super(BazarMod.TRAVELER_BE.get(), pos, state);
    }

    private void sync() {
        setChanged();
        if (level != null && !level.isClientSide)
            sendData();
    }

    @Override
    public void tick() {
        super.tick();
        contents.tick(level, worldPosition, speedPerTick());
    }

    @Override
    public TubeContents contents() {
        return contents;
    }

    @Override
    public float speedPerTick() {
        float rpm = Math.abs(getSpeed());
        return rpm == 0 ? 0 : Math.clamp(rpm / 64f * 0.125f, 0.04f, 0.5f);
    }

    @Override
    public void destroy() {
        super.destroy();
        contents.drop(level, worldPosition);
    }

    @Override
    protected void write(CompoundTag tag, HolderLookup.Provider registries, boolean clientPacket) {
        super.write(tag, registries, clientPacket);
        contents.save(tag, registries);
    }

    @Override
    protected void read(CompoundTag tag, HolderLookup.Provider registries, boolean clientPacket) {
        super.read(tag, registries, clientPacket);
        contents.load(tag, registries);
    }
}
