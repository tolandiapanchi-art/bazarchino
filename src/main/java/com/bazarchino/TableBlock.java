package com.bazarchino;

import net.minecraft.core.BlockPos;
import net.minecraft.network.chat.Component;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.SimpleMenuProvider;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.inventory.ContainerLevelAccess;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.SoundType;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.BlockBehaviour.Properties;
import net.minecraft.world.phys.BlockHitResult;

public class TableBlock extends Block {
   private final int kind;

   public TableBlock(int var1) {
      super(Properties.of().strength(1.5F, 3.0F).sound(SoundType.WOOD).noOcclusion());
      this.kind = var1;
   }

   public InteractionResult use(BlockState var1, Level var2, BlockPos var3, Player var4, net.minecraft.world.InteractionHand hand, BlockHitResult var5) {
      if (!var2.isClientSide) {
         var4.openMenu(
            new SimpleMenuProvider(
               (var3x, var4x, var5x) -> new TableMenu(var3x, var4x, this.kind, ContainerLevelAccess.create(var2, var3)),
               Component.literal(this.kind == 0 ? "Mesa de Cigar" : "Mesa de Baggies")
            )
         );
      }

      return InteractionResult.sidedSuccess(var2.isClientSide);
   }
}
