package com.bazarchino;

import com.simibubi.create.content.kinetics.base.IRotate;
import com.simibubi.create.content.kinetics.base.KineticBlock;
import com.simibubi.create.foundation.block.IBE;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.Direction.Axis;
import net.minecraft.world.item.context.BlockPlaceContext;
import net.minecraft.world.level.BlockGetter;
import net.minecraft.world.level.LevelAccessor;
import net.minecraft.world.level.LevelReader;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.RenderShape;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.BlockBehaviour.Properties;
import net.minecraft.world.level.block.state.StateDefinition.Builder;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraft.world.level.block.state.properties.EnumProperty;
import net.minecraft.world.level.block.state.properties.Property;
import net.minecraft.world.phys.shapes.CollisionContext;
import net.minecraft.world.phys.shapes.Shapes;
import net.minecraft.world.phys.shapes.VoxelShape;

public class TravelerTubeBlock extends KineticBlock implements IBE<TravelerTubeBlockEntity>, TubeShape {
   public static final EnumProperty<Axis> AXIS = BlockStateProperties.AXIS;

   public TravelerTubeBlock(Properties properties) {
      super(properties);
      BlockState state = (BlockState)((BlockState)this.stateDefinition.any()).setValue(AXIS, Axis.Y);

      for (Direction dir : Direction.values()) {
         state = (BlockState)state.setValue(TubeShape.property(dir), false);
      }

      this.registerDefaultState(state);
   }

   protected void createBlockStateDefinition(Builder<Block, BlockState> builder) {
      builder.add(new Property[]{AXIS});
      TubeShape.addProperties(builder);
   }

   public BlockState getStateForPlacement(BlockPlaceContext context) {
      Axis axis = context.getClickedFace().getAxis();

      for (Direction dir : Direction.values()) {
         BlockPos other = context.getClickedPos().relative(dir);
         BlockState state = context.getLevel().getBlockState(other);
         if (state.getBlock() instanceof IRotate rotate && rotate.hasShaftTowards(context.getLevel(), other, state, dir.getOpposite())) {
            axis = dir.getAxis();
            break;
         }
      }

      BlockState state = (BlockState)this.defaultBlockState().setValue(AXIS, axis);

      for (Direction dirx : Direction.values()) {
         state = (BlockState)state.setValue(
            TubeShape.property(dirx),
            dirx.getAxis() != axis && TubeShape.connectsTo(context.getLevel().getBlockState(context.getClickedPos().relative(dirx)), dirx)
         );
      }

      return state;
   }

   public BlockState updateShape(BlockState state, Direction dir, BlockState neighbor, LevelAccessor level, BlockPos pos, BlockPos neighborPos) {
      return (BlockState)state.setValue(TubeShape.property(dir), dir.getAxis() != state.getValue(AXIS) && TubeShape.connectsTo(neighbor, dir));
   }

   public Axis getRotationAxis(BlockState state) {
      return (Axis)state.getValue(AXIS);
   }

   public boolean hasShaftTowards(LevelReader level, BlockPos pos, BlockState state, Direction face) {
      return face.getAxis() == state.getValue(AXIS);
   }

   public VoxelShape getShape(BlockState state, BlockGetter level, BlockPos pos, CollisionContext context) {
      Axis a = (Axis)state.getValue(AXIS);
      VoxelShape shaft = Block.box(
         a == Axis.X ? 0.0 : 6.0,
         a == Axis.Y ? 0.0 : 6.0,
         a == Axis.Z ? 0.0 : 6.0,
         a == Axis.X ? 16.0 : 10.0,
         a == Axis.Y ? 16.0 : 10.0,
         a == Axis.Z ? 16.0 : 10.0
      );
      return Shapes.or(TubeShape.shape(state), shaft);
   }

   public RenderShape getRenderShape(BlockState state) {
      return RenderShape.MODEL;
   }

   public Class<TravelerTubeBlockEntity> getBlockEntityClass() {
      return TravelerTubeBlockEntity.class;
   }

   public BlockEntityType<? extends TravelerTubeBlockEntity> getBlockEntityType() {
      return (BlockEntityType<? extends TravelerTubeBlockEntity>)BazarMod.TRAVELER_BE.get();
   }
}
