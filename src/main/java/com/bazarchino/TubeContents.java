package com.bazarchino;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.nbt.Tag;
import net.minecraft.world.Containers;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.entity.BlockEntity;

public class TubeContents {
   public final List<TubeContents.Parcel> parcels = new ArrayList<>();
   private final Runnable changed;

   public TubeContents(Runnable changed) {
      this.changed = changed;
   }

   public boolean canAccept() {
      return this.parcels.size() < 4 && this.parcels.stream().noneMatch(p -> p.progress < 0.35F);
   }

   public void add(ItemStack stack, Direction from) {
      this.parcels.add(new TubeContents.Parcel(stack.copy(), 0.0F, from, null));
      this.changed.run();
   }

   public void tick(Level level, BlockPos pos, float speed) {
      if (!(speed <= 0.0F)) {
         if (level.isClientSide) {
            for (TubeContents.Parcel p : this.parcels) {
               p.progress = Math.min(p.to == null ? 0.5F : 1.0F, p.progress + speed);
            }
         } else {
            boolean dirty = false;
            Iterator<TubeContents.Parcel> it = this.parcels.iterator();

            while (it.hasNext()) {
               TubeContents.Parcel p = it.next();
               p.progress = Math.min(1.0F, p.progress + speed);
               if (!(p.progress < 0.5F)) {
                  if (p.to == null) {
                     if (level.getGameTime() % 10L == 0L || p.progress - speed < 0.5F) {
                        p.to = TubeNode.route(level, pos, p.stack);
                        dirty |= p.to != null;
                     }

                     if (p.to == null) {
                        p.progress = 0.5F;
                        continue;
                     }
                  }

                  if (!(p.progress < 1.0F)) {
                     BlockEntity next = level.getBlockEntity(pos.relative(p.to));
                     if (!TubeNode.connected(level.getBlockState(pos), p.to)) {
                        p.to = null;
                        p.progress = 0.5F;
                        dirty = true;
                     } else if (next instanceof SinkBlockEntity sink) {
                        ItemStack rest = sink.receive(p.stack);
                        if (rest.isEmpty()) {
                           it.remove();
                        } else {
                           p.stack = rest;
                           p.to = null;
                           p.progress = 0.5F;
                        }

                        dirty = true;
                     } else if (!(next instanceof TubeNode tube && tube.speedPerTick() > 0.0F)) {
                        p.to = null;
                        p.progress = 0.5F;
                        dirty = true;
                     } else if (tube.contents().canAccept()) {
                        tube.contents().add(p.stack, p.to.getOpposite());
                        it.remove();
                        dirty = true;
                     }
                  }
               }
            }

            if (dirty) {
               this.changed.run();
            }
         }
      }
   }

   public void drop(Level level, BlockPos pos) {
      for (TubeContents.Parcel p : this.parcels) {
         Containers.dropItemStack(level, pos.getX(), pos.getY(), pos.getZ(), p.stack);
      }

      this.parcels.clear();
   }

   public void save(CompoundTag tag) {
      ListTag list = new ListTag();

      for (TubeContents.Parcel p : this.parcels) {
         CompoundTag c = new CompoundTag();
         c.put("Item", p.stack.save(new CompoundTag()));
         c.putFloat("Progress", p.progress);
         c.putByte("From", (byte)p.from.get3DDataValue());
         c.putByte("To", (byte)(p.to == null ? -1 : p.to.get3DDataValue()));
         list.add(c);
      }

      tag.put("Parcels", list);
   }

   public void load(CompoundTag tag) {
      this.parcels.clear();

      for (Tag t : tag.getList("Parcels", 10)) {
         CompoundTag c = (CompoundTag)t;
         ItemStack stack = ItemStack.of(c.getCompound("Item"));
         int to = c.getByte("To");
         if (!stack.isEmpty()) {
            this.parcels
               .add(
                  new TubeContents.Parcel(
                     stack, c.getFloat("Progress"), Direction.from3DDataValue(c.getByte("From")), to < 0 ? null : Direction.from3DDataValue(to)
                  )
               );
         }
      }
   }

   public static final class Parcel {
      public ItemStack stack;
      public float progress;
      public final Direction from;
      public Direction to;

      Parcel(ItemStack stack, float progress, Direction from, Direction to) {
         this.stack = stack;
         this.progress = progress;
         this.from = from;
         this.to = to;
      }
   }
}
