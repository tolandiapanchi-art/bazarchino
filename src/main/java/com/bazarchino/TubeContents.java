package com.bazarchino;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.HolderLookup;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.nbt.Tag;
import net.minecraft.world.Containers;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.entity.BlockEntity;

public class TubeContents {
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

    public final List<Parcel> parcels = new ArrayList<>();
    private final Runnable changed;

    public TubeContents(Runnable changed) {
        this.changed = changed;
    }

    public boolean canAccept() {
        return parcels.size() < 4 && parcels.stream().noneMatch(p -> p.progress < 0.35f);
    }

    public void add(ItemStack stack, Direction from) {
        parcels.add(new Parcel(stack.copy(), 0, from, null));
        changed.run();
    }

    public void tick(Level level, BlockPos pos, float speed) {
        if (speed <= 0)
            return;
        if (level.isClientSide) {
            for (Parcel p : parcels)
                p.progress = Math.min(p.to == null ? 0.5f : 1f, p.progress + speed);
            return;
        }
        boolean dirty = false;
        for (Iterator<Parcel> it = parcels.iterator(); it.hasNext(); ) {
            Parcel p = it.next();
            p.progress = Math.min(1f, p.progress + speed);
            if (p.progress < 0.5f)
                continue;
            if (p.to == null) {
                // sin destino espera en el centro; se vuelve a buscar cada medio segundo
                if (level.getGameTime() % 10 == 0 || p.progress - speed < 0.5f) {
                    p.to = TubeNode.route(level, pos, p.stack);
                    dirty |= p.to != null;
                }
                if (p.to == null) {
                    p.progress = 0.5f;
                    continue;
                }
            }
            if (p.progress < 1f)
                continue;
            BlockEntity next = level.getBlockEntity(pos.relative(p.to));
            if (!TubeNode.connected(level.getBlockState(pos), p.to)) {
                p.to = null;
                p.progress = 0.5f;
                dirty = true;
            } else if (next instanceof SinkBlockEntity sink) {
                ItemStack rest = sink.receive(p.stack);
                if (rest.isEmpty()) {
                    it.remove();
                } else {
                    p.stack = rest;
                    p.to = null;
                    p.progress = 0.5f;
                }
                dirty = true;
            } else if (next instanceof TubeNode tube && tube.speedPerTick() > 0) {
                if (tube.contents().canAccept()) {
                    tube.contents().add(p.stack, p.to.getOpposite());
                    it.remove();
                    dirty = true;
                }
            } else {
                p.to = null;
                p.progress = 0.5f;
                dirty = true;
            }
        }
        if (dirty)
            changed.run();
    }

    public void drop(Level level, BlockPos pos) {
        for (Parcel p : parcels)
            Containers.dropItemStack(level, pos.getX(), pos.getY(), pos.getZ(), p.stack);
        parcels.clear();
    }

    public void save(CompoundTag tag, HolderLookup.Provider registries) {
        ListTag list = new ListTag();
        for (Parcel p : parcels) {
            CompoundTag c = new CompoundTag();
            c.put("Item", p.stack.saveOptional(registries));
            c.putFloat("Progress", p.progress);
            c.putByte("From", (byte) p.from.get3DDataValue());
            c.putByte("To", (byte) (p.to == null ? -1 : p.to.get3DDataValue()));
            list.add(c);
        }
        tag.put("Parcels", list);
    }

    public void load(CompoundTag tag, HolderLookup.Provider registries) {
        parcels.clear();
        for (Tag t : tag.getList("Parcels", Tag.TAG_COMPOUND)) {
            CompoundTag c = (CompoundTag) t;
            ItemStack stack = ItemStack.parseOptional(registries, c.getCompound("Item"));
            int to = c.getByte("To");
            if (!stack.isEmpty())
                parcels.add(new Parcel(stack, c.getFloat("Progress"), Direction.from3DDataValue(c.getByte("From")),
                    to < 0 ? null : Direction.from3DDataValue(to)));
        }
    }
}
