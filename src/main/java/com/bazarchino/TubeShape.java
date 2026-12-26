package com.bazarchino;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.world.level.BlockGetter;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.PipeBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.StateDefinition;
import net.minecraft.world.level.block.state.properties.BooleanProperty;
import net.minecraft.world.phys.shapes.Shapes;
import net.minecraft.world.phys.shapes.VoxelShape;

/** Conexiones y forma comunes a los dos tubos. */
public interface TubeShape {
    static BooleanProperty property(Direction dir) {
        return PipeBlock.PROPERTY_BY_DIRECTION.get(dir);
    }

    static void addProperties(StateDefinition.Builder<Block, BlockState> builder) {
        for (Direction dir : Direction.values())
            builder.add(property(dir));
    }

    static boolean connectsTo(BlockState neighbor, Direction dir) {
        Block block = neighbor.getBlock();
        if (block instanceof TravelerTubeBlock)
            return neighbor.getValue(TravelerTubeBlock.AXIS) != dir.getAxis();
        if (block instanceof TubeShape || block instanceof SinkBlock)
            return true;
        // el embudo no conecta por su boca
        return block instanceof FunnelBlock && neighbor.getValue(FunnelBlock.FACING) != dir.getOpposite();
    }

    static VoxelShape shape(BlockState state) {
        VoxelShape shape = Block.box(4, 4, 4, 12, 12, 12);
        for (Direction d : Direction.values()) {
            if (!state.getValue(property(d)))
                continue;
            shape = Shapes.or(shape, Block.box(
                d == Direction.WEST ? 0 : 4, d == Direction.DOWN ? 0 : 4, d == Direction.NORTH ? 0 : 4,
                d == Direction.EAST ? 16 : 12, d == Direction.UP ? 16 : 12, d == Direction.SOUTH ? 16 : 12));
        }
        return shape;
    }
}
