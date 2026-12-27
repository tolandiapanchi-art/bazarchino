package com.bazarchino;

import net.minecraft.core.BlockPos;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.network.protocol.Packet;
import net.minecraft.network.protocol.game.ClientGamePacketListener;
import net.minecraft.network.protocol.game.ClientboundBlockEntityDataPacket;
import net.minecraft.world.level.block.entity.BlockEntity;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockState;

public class TubeBlockEntity extends BlockEntity implements TubeNode {
   public static final float SPEED = 0.125F;
   private final TubeContents contents = new TubeContents(this::sync);

   public TubeBlockEntity(BlockPos pos, BlockState state) {
      super((BlockEntityType)BazarMod.TUBE_BE.get(), pos, state);
   }

   void tick() {
      this.contents.tick(this.level, this.worldPosition, 0.125F);
   }

   private void sync() {
      this.setChanged();
      if (this.level != null && !this.level.isClientSide) {
         this.level.sendBlockUpdated(this.worldPosition, this.getBlockState(), this.getBlockState(), 2);
      }
   }

   @Override
   public TubeContents contents() {
      return this.contents;
   }

   @Override
   public float speedPerTick() {
      return 0.125F;
   }

   protected void saveAdditional(CompoundTag tag) {
      super.saveAdditional(tag);
      this.contents.save(tag);
   }

   public void load(CompoundTag tag) {
      super.load(tag);
      this.contents.load(tag);
   }

   public CompoundTag getUpdateTag() {
      return this.saveWithoutMetadata();
   }

   public Packet<ClientGamePacketListener> getUpdatePacket() {
      return ClientboundBlockEntityDataPacket.create(this);
   }
}
