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

public class CookBlock extends Block {
   public CookBlock() {
      super(Properties.of().strength(1.5F, 3.0F).sound(SoundType.METAL).noOcclusion());
   }

   public InteractionResult use(BlockState var1, Level var2, BlockPos var3, Player var4, net.minecraft.world.InteractionHand hand, BlockHitResult var5) {
      if (!var2.isClientSide) {
         var4.openMenu(
            new SimpleMenuProvider(
               (var2x, var3x, var4x) -> new CookMenu(var2x, var3x, ContainerLevelAccess.create(var2, var3)), Component.literal("Cooking Table")
            )
         );
      }

      return InteractionResult.sidedSuccess(var2.isClientSide);
   }
}
