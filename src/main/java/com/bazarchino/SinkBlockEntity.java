package com.bazarchino;

import java.util.Comparator;
import java.util.List;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.HolderLookup;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.Containers;
import net.minecraft.world.entity.npc.AbstractVillager;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.trading.ItemCost;
import net.minecraft.world.item.trading.MerchantOffer;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.entity.BlockEntity;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.AABB;
import net.neoforged.neoforge.capabilities.Capabilities;
import net.neoforged.neoforge.items.IItemHandler;
import net.neoforged.neoforge.items.ItemHandlerHelper;
import net.neoforged.neoforge.items.ItemStackHandler;

public class SinkBlockEntity extends BlockEntity {
    public static final int RANGE = 12;

    public final ItemStackHandler input = handler(18);
    public final ItemStackHandler output = handler(18);
    /** Si no está vacío, solo se hacen tratos que den este objeto. */
    ItemStack filter = ItemStack.EMPTY;

    /** Lo que ven otros bloques: se mete en la entrada y se saca de la salida. */
    final IItemHandler external = new IItemHandler() {
        public int getSlots() { return input.getSlots() + output.getSlots(); }
        public ItemStack getStackInSlot(int s) {
            return s < input.getSlots() ? input.getStackInSlot(s) : output.getStackInSlot(s - input.getSlots());
        }
        public ItemStack insertItem(int s, ItemStack stack, boolean sim) {
            return s < input.getSlots() ? input.insertItem(s, stack, sim) : stack;
        }
        public ItemStack extractItem(int s, int amount, boolean sim) {
            return s < input.getSlots() ? ItemStack.EMPTY : output.extractItem(s - input.getSlots(), amount, sim);
        }
        public int getSlotLimit(int s) { return 64; }
        public boolean isItemValid(int s, ItemStack stack) { return s < input.getSlots(); }
    };

    public SinkBlockEntity(BlockPos pos, BlockState state) {
        super(BazarMod.SINK_BE.get(), pos, state);
    }

    private ItemStackHandler handler(int size) {
        return new ItemStackHandler(size) {
            @Override
            protected void onContentsChanged(int slot) {
                setChanged();
            }
        };
    }

    public boolean canAccept(ItemStack stack) {
        return ItemHandlerHelper.insertItem(input, stack, true).getCount() < stack.getCount();
    }

    public ItemStack receive(ItemStack stack) {
        ItemStack rest = ItemHandlerHelper.insertItem(input, stack, false);
        if (rest.getCount() < stack.getCount())
            flash(SoundEvents.AMETHYST_BLOCK_CHIME, false);
        return rest;
    }

    void tick() {
        if ((level.getGameTime() + worldPosition.asLong()) % 10 != 0)
            return;
        if (trade())
            flash(SoundEvents.VILLAGER_YES, true);
        if (!((SinkBlock) getBlockState().getBlock()).stash)
            pushDown();
    }

    private boolean trade() {
        boolean empty = true;
        for (int i = 0; i < input.getSlots(); i++)
            empty &= input.getStackInSlot(i).isEmpty();
        if (empty)
            return false;
        List<AbstractVillager> merchants = level.getEntitiesOfClass(AbstractVillager.class,
            new AABB(worldPosition).inflate(RANGE, 4, RANGE), v -> v.isAlive() && !v.getOffers().isEmpty());
        merchants.sort(Comparator.comparingDouble(v -> v.distanceToSqr(worldPosition.getCenter())));
        for (AbstractVillager merchant : merchants) {
            for (MerchantOffer offer : merchant.getOffers()) {
                if (offer.isOutOfStock())
                    continue;
                ItemStack result = offer.assemble();
                if (!filter.isEmpty() && !ItemStack.isSameItemSameComponents(filter, result.copyWithCount(1)))
                    continue;
                if (!ItemHandlerHelper.insertItem(output, result.copy(), true).isEmpty())
                    continue;
                ItemStackHandler trial = new ItemStackHandler(input.getSlots());
                for (int i = 0; i < input.getSlots(); i++)
                    trial.setStackInSlot(i, input.getStackInSlot(i).copy());
                if (!pay(trial, offer.getItemCostA(), offer.getCostA().getCount()))
                    continue;
                if (offer.getItemCostB().isPresent()
                    && !pay(trial, offer.getItemCostB().get(), offer.getCostB().getCount()))
                    continue;
                for (int i = 0; i < input.getSlots(); i++)
                    input.setStackInSlot(i, trial.getStackInSlot(i));
                ItemHandlerHelper.insertItem(output, result, false);
                offer.increaseUses();
                return true;
            }
        }
        return false;
    }

    private static boolean pay(ItemStackHandler from, ItemCost cost, int amount) {
        for (int i = 0; i < from.getSlots() && amount > 0; i++) {
            ItemStack stack = from.getStackInSlot(i);
            if (!stack.isEmpty() && cost.test(stack))
                amount -= from.extractItem(i, amount, false).getCount();
        }
        return amount <= 0;
    }

    /** El receptor vacía la salida en el inventario que tenga debajo. */
    private void pushDown() {
        IItemHandler below = level.getCapability(Capabilities.ItemHandler.BLOCK, worldPosition.below(), Direction.UP);
        if (below == null)
            return;
        for (int i = 0; i < output.getSlots(); i++) {
            ItemStack stack = output.getStackInSlot(i);
            if (stack.isEmpty())
                continue;
            ItemStack rest = ItemHandlerHelper.insertItem(below, stack.copy(), false);
            if (rest.getCount() != stack.getCount())
                output.setStackInSlot(i, rest);
        }
    }

    private void flash(net.minecraft.sounds.SoundEvent sound, boolean traded) {
        BlockState state = getBlockState();
        level.setBlock(worldPosition, state.setValue(SinkBlock.ACTIVE, true), Block.UPDATE_CLIENTS);
        level.scheduleTick(worldPosition, state.getBlock(), traded ? 20 : 8);
        level.playSound(null, worldPosition, sound, SoundSource.BLOCKS, 0.6f, 1.2f);
        ((ServerLevel) level).sendParticles(traded ? ParticleTypes.HAPPY_VILLAGER : ParticleTypes.WITCH,
            worldPosition.getX() + 0.5, worldPosition.getY() + 1.1, worldPosition.getZ() + 0.5,
            traded ? 10 : 4, 0.3, 0.2, 0.3, 0.0);
    }

    int give(Player player, ItemStackHandler from) {
        int total = 0;
        for (int i = 0; i < from.getSlots(); i++) {
            ItemStack stack = from.extractItem(i, 64, false);
            if (stack.isEmpty())
                continue;
            total += stack.getCount();
            ItemHandlerHelper.giveItemToPlayer(player, stack);
        }
        return total;
    }

    void drop() {
        for (ItemStackHandler h : List.of(input, output))
            for (int i = 0; i < h.getSlots(); i++)
                Containers.dropItemStack(level, worldPosition.getX(), worldPosition.getY(), worldPosition.getZ(),
                    h.getStackInSlot(i));
    }

    @Override
    protected void saveAdditional(CompoundTag tag, HolderLookup.Provider registries) {
        super.saveAdditional(tag, registries);
        tag.put("Input", input.serializeNBT(registries));
        tag.put("Output", output.serializeNBT(registries));
        tag.put("Filter", filter.saveOptional(registries));
    }

    @Override
    protected void loadAdditional(CompoundTag tag, HolderLookup.Provider registries) {
        super.loadAdditional(tag, registries);
        if (tag.contains("Input"))
            input.deserializeNBT(registries, tag.getCompound("Input"));
        if (tag.contains("Output"))
            output.deserializeNBT(registries, tag.getCompound("Output"));
        filter = ItemStack.parseOptional(registries, tag.getCompound("Filter"));
    }
}
