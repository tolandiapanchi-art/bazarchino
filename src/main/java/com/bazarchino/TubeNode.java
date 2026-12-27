package com.bazarchino;

import java.util.ArrayDeque;
import java.util.HashSet;
import java.util.Set;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.state.BlockState;

public interface TubeNode {
   TubeContents contents();

   float speedPerTick();

   static boolean connected(BlockState state, Direction dir) {
      return state.getBlock() instanceof TubeShape && (Boolean)state.getValue(TubeShape.property(dir));
   }

   static Direction route(Level level, BlockPos start, ItemStack stack) {
      if (level.getBlockEntity(start) instanceof TubeNode node && !(node.speedPerTick() <= 0.0F)) {
         record Step(BlockPos pos, Direction first) {
         }

         ArrayDeque<Step> queue = new ArrayDeque<>();
         Set<BlockPos> seen = new HashSet<>();
         queue.add(new Step(start, null));
         seen.add(start);

         while (!queue.isEmpty() && seen.size() < 512) {
            Step step = queue.poll();
            BlockState state = level.getBlockState(step.pos);

            for (Direction dir : Direction.values()) {
               if (connected(state, dir)) {
                  BlockPos next = step.pos.relative(dir);
                  if (level.isLoaded(next) && seen.add(next)) {
                     Direction first = step.first == null ? dir : step.first;
                     if (level.getBlockEntity(next) instanceof SinkBlockEntity sink && sink.canAccept(stack)) {
                        return first;
                     }

                     if (level.getBlockEntity(next) instanceof TubeNode tube && tube.speedPerTick() > 0.0F) {
                        queue.add(new Step(next, first));
                     }
                  }
               }
            }
         }

         return null;
      } else {
         return null;
      }
   }
}
