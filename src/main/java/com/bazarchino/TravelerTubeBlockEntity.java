package com.bazarchino;

import net.minecraft.util.Mth;
import com.simibubi.create.content.kinetics.base.KineticBlockEntity;
import net.minecraft.core.BlockPos;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockState;

public class TravelerTubeBlockEntity extends KineticBlockEntity implements TubeNode {
   private final TubeContents contents = new TubeContents(this::sync);

   public TravelerTubeBlockEntity(BlockPos pos, BlockState state) {
      super((BlockEntityType)BazarMod.TRAVELER_BE.get(), pos, state);
   }

   private void sync() {
      this.setChanged();
      if (this.level != null && !this.level.isClientSide) {
         this.sendData();
      }
   }

   public void tick() {
      super.tick();
      this.contents.tick(this.level, this.worldPosition, this.speedPerTick());
   }

   @Override
   public TubeContents contents() {
      return this.contents;
   }

   @Override
   public float speedPerTick() {
      float rpm = Math.abs(this.getSpeed());
      return rpm == 0.0F ? 0.0F : Mth.clamp(rpm / 64.0F * 0.125F, 0.04F, 0.5F);
   }

   public void destroy() {
      super.destroy();
      this.contents.drop(this.level, this.worldPosition);
   }

   protected void write(CompoundTag tag, boolean clientPacket) {
      super.write(tag, clientPacket);
      this.contents.save(tag);
   }

   protected void read(CompoundTag tag, boolean clientPacket) {
      super.read(tag, clientPacket);
      this.contents.load(tag);
   }
}
