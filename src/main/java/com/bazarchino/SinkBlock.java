package com.bazarchino;

import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.network.chat.Component;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.RandomSource;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.context.BlockPlaceContext;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.EntityBlock;
import net.minecraft.world.level.block.entity.BlockEntity;
import net.minecraft.world.level.block.entity.BlockEntityTicker;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.BlockBehaviour.Properties;
import net.minecraft.world.level.block.state.StateDefinition.Builder;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraft.world.level.block.state.properties.BooleanProperty;
import net.minecraft.world.level.block.state.properties.DirectionProperty;
import net.minecraft.world.level.block.state.properties.Property;
import net.minecraft.world.phys.BlockHitResult;

public class SinkBlock extends Block implements EntityBlock {
   public static final DirectionProperty FACING = BlockStateProperties.HORIZONTAL_FACING;
   public static final BooleanProperty ACTIVE = BlockStateProperties.LIT;
   public final boolean stash;

   public SinkBlock(Properties properties, boolean stash) {
      super(properties);
      this.stash = stash;
      this.registerDefaultState((BlockState)((BlockState)((BlockState)this.stateDefinition.any()).setValue(FACING, Direction.NORTH)).setValue(ACTIVE, false));
   }

   protected void createBlockStateDefinition(Builder<Block, BlockState> builder) {
      builder.add(new Property[]{FACING, ACTIVE});
   }

   public BlockState getStateForPlacement(BlockPlaceContext context) {
      return (BlockState)this.defaultBlockState().setValue(FACING, context.getHorizontalDirection().getOpposite());
   }

   public InteractionResult use(BlockState state, Level level, BlockPos pos, Player player, InteractionHand hand, BlockHitResult hit) {
      ItemStack stack = player.getItemInHand(hand);
      if (!stack.isEmpty() && !(Block.byItem(stack.getItem()) instanceof TubeShape) && level.getBlockEntity(pos) instanceof SinkBlockEntity be) {
         if (!level.isClientSide) {
            be.filter = stack.copyWithCount(1);
            be.setChanged();
            player.displayClientMessage(Component.translatable("bazarchino.filter", new Object[]{stack.getHoverName()}), true);
         }

         return InteractionResult.sidedSuccess(level.isClientSide);
      }

      if (!level.isClientSide && hand == InteractionHand.MAIN_HAND && level.getBlockEntity(pos) instanceof SinkBlockEntity be) {
         if (player.isSecondaryUseActive()) {
            be.filter = ItemStack.EMPTY;
            be.give(player, be.input);
            player.displayClientMessage(Component.translatable("bazarchino.cleared"), true);
         } else {
            int got = be.give(player, be.output);
            player.displayClientMessage(Component.translatable("bazarchino.collected", new Object[]{got}), true);
            if (this.stash && player instanceof ServerPlayer server) {
               // en 1.21 lo hacía el disparador default_block_use, que 1.20.1 no tiene
               var advancement = server.server.getAdvancements().getAdvancement(new ResourceLocation("bazarchino", "chicote"));
               if (advancement != null) server.getAdvancements().award(advancement, "a");
            }
         }
      }

      return InteractionResult.sidedSuccess(level.isClientSide);
   }

   public void tick(BlockState state, ServerLevel level, BlockPos pos, RandomSource random) {
      level.setBlock(pos, (BlockState)state.setValue(ACTIVE, false), 2);
   }

   public void onRemove(BlockState state, Level level, BlockPos pos, BlockState newState, boolean moving) {
      if (!state.is(newState.getBlock()) && level.getBlockEntity(pos) instanceof SinkBlockEntity be) {
         be.drop();
      }

      super.onRemove(state, level, pos, newState, moving);
   }

   public BlockEntity newBlockEntity(BlockPos pos, BlockState state) {
      return new SinkBlockEntity(pos, state);
   }

   public <T extends BlockEntity> BlockEntityTicker<T> getTicker(Level level, BlockState state, BlockEntityType<T> type) {
      return !level.isClientSide && type == BazarMod.SINK_BE.get() ? (l, p, s, be) -> ((SinkBlockEntity)be).tick() : null;
   }
}
