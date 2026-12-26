package com.bazarchino;

import com.simibubi.create.content.kinetics.base.IRotate;
import com.simibubi.create.content.kinetics.base.KineticBlock;
import com.simibubi.create.foundation.block.IBE;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.world.item.context.BlockPlaceContext;
import net.minecraft.world.level.BlockGetter;
import net.minecraft.world.level.LevelAccessor;
import net.minecraft.world.level.LevelReader;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.RenderShape;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.StateDefinition;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraft.world.level.block.state.properties.EnumProperty;
import net.minecraft.world.phys.shapes.CollisionContext;
import net.minecraft.world.phys.shapes.Shapes;
import net.minecraft.world.phys.shapes.VoxelShape;

/** Tubo con engranaje: el eje sale por AXIS y el tubo conecta por las otras cuatro caras. */
public class TravelerTubeBlock extends KineticBlock implements IBE<TravelerTubeBlockEntity>, TubeShape {
    public static final EnumProperty<Direction.Axis> AXIS = BlockStateProperties.AXIS;

    public TravelerTubeBlock(Properties properties) {
        super(properties);
        BlockState state = stateDefinition.any().setValue(AXIS, Direction.Axis.Y);
        for (Direction dir : Direction.values())
            state = state.setValue(TubeShape.property(dir), false);
        registerDefaultState(state);
    }

    @Override
    protected void createBlockStateDefinition(StateDefinition.Builder<Block, BlockState> builder) {
        builder.add(AXIS);
        TubeShape.addProperties(builder);
    }

    @Override
    public BlockState getStateForPlacement(BlockPlaceContext context) {
        Direction.Axis axis = context.getClickedFace().getAxis();
        // si ya hay un eje o motor al lado, se alinea con él
        for (Direction dir : Direction.values()) {
            BlockPos other = context.getClickedPos().relative(dir);
            BlockState state = context.getLevel().getBlockState(other);
            if (state.getBlock() instanceof IRotate rotate
                && rotate.hasShaftTowards(context.getLevel(), other, state, dir.getOpposite())) {
                axis = dir.getAxis();
                break;
            }
        }
        BlockState state = defaultBlockState().setValue(AXIS, axis);
        for (Direction dir : Direction.values())
            state = state.setValue(TubeShape.property(dir), dir.getAxis() != axis && TubeShape.connectsTo(
                context.getLevel().getBlockState(context.getClickedPos().relative(dir)), dir));
        return state;
    }

    @Override
    protected BlockState updateShape(BlockState state, Direction dir, BlockState neighbor, LevelAccessor level,
                                     BlockPos pos, BlockPos neighborPos) {
        return state.setValue(TubeShape.property(dir),
            dir.getAxis() != state.getValue(AXIS) && TubeShape.connectsTo(neighbor, dir));
    }

    @Override
    public Direction.Axis getRotationAxis(BlockState state) {
        return state.getValue(AXIS);
    }

    @Override
    public boolean hasShaftTowards(LevelReader level, BlockPos pos, BlockState state, Direction face) {
        return face.getAxis() == state.getValue(AXIS);
    }

    @Override
    protected VoxelShape getShape(BlockState state, BlockGetter level, BlockPos pos, CollisionContext context) {
        Direction.Axis a = state.getValue(AXIS);
        VoxelShape shaft = Block.box(
            a == Direction.Axis.X ? 0 : 6, a == Direction.Axis.Y ? 0 : 6, a == Direction.Axis.Z ? 0 : 6,
            a == Direction.Axis.X ? 16 : 10, a == Direction.Axis.Y ? 16 : 10, a == Direction.Axis.Z ? 16 : 10);
        return Shapes.or(TubeShape.shape(state), shaft);
    }

    @Override
    protected RenderShape getRenderShape(BlockState state) {
        return RenderShape.MODEL;
    }

    @Override
    public Class<TravelerTubeBlockEntity> getBlockEntityClass() {
        return TravelerTubeBlockEntity.class;
    }

    @Override
    public BlockEntityType<? extends TravelerTubeBlockEntity> getBlockEntityType() {
        return BazarMod.TRAVELER_BE.get();
    }
}
