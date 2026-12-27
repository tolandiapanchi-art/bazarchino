package com.bazarchino;

import net.minecraft.core.Direction;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.PipeBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.StateDefinition.Builder;
import net.minecraft.world.level.block.state.properties.BooleanProperty;
import net.minecraft.world.level.block.state.properties.Property;
import net.minecraft.world.phys.shapes.Shapes;
import net.minecraft.world.phys.shapes.VoxelShape;

public interface TubeShape {
   static BooleanProperty property(Direction dir) {
      return (BooleanProperty)PipeBlock.PROPERTY_BY_DIRECTION.get(dir);
   }

   static void addProperties(Builder<Block, BlockState> builder) {
      for (Direction dir : Direction.values()) {
         builder.add(new Property[]{property(dir)});
      }
   }

   static boolean connectsTo(BlockState neighbor, Direction dir) {
      Block block = neighbor.getBlock();
      if (block instanceof TravelerTubeBlock) {
         return neighbor.getValue(TravelerTubeBlock.AXIS) != dir.getAxis();
      } else {
         return !(block instanceof TubeShape) && !(block instanceof SinkBlock)
            ? block instanceof FunnelBlock && neighbor.getValue(FunnelBlock.FACING) != dir.getOpposite()
            : true;
      }
   }

   static VoxelShape shape(BlockState state) {
      VoxelShape shape = Block.box(4.0, 4.0, 4.0, 12.0, 12.0, 12.0);

      for (Direction d : Direction.values()) {
         if ((Boolean)state.getValue(property(d))) {
            shape = Shapes.or(
               shape,
               Block.box(
                  d == Direction.WEST ? 0.0 : 4.0,
                  d == Direction.DOWN ? 0.0 : 4.0,
                  d == Direction.NORTH ? 0.0 : 4.0,
                  d == Direction.EAST ? 16.0 : 12.0,
                  d == Direction.UP ? 16.0 : 12.0,
                  d == Direction.SOUTH ? 16.0 : 12.0
               )
            );
         }
      }

      return shape;
   }
}
