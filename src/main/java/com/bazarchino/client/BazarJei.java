package com.bazarchino.client;

import java.util.ArrayList;
import java.util.List;

import com.bazarchino.BazarMod;
import com.mojang.logging.LogUtils;

import mezz.jei.api.IModPlugin;
import mezz.jei.api.JeiPlugin;
import mezz.jei.api.constants.VanillaTypes;
import mezz.jei.api.gui.builder.IRecipeLayoutBuilder;
import mezz.jei.api.gui.drawable.IDrawable;
import mezz.jei.api.gui.ingredient.IRecipeSlotsView;
import mezz.jei.api.ingredients.subtypes.ISubtypeInterpreter;
import mezz.jei.api.ingredients.subtypes.UidContext;
import mezz.jei.api.recipe.IFocusGroup;
import mezz.jei.api.recipe.RecipeIngredientRole;
import mezz.jei.api.recipe.RecipeType;
import mezz.jei.api.recipe.category.IRecipeCategory;
import mezz.jei.api.registration.IRecipeCatalystRegistration;
import mezz.jei.api.registration.IRecipeCategoryRegistration;
import mezz.jei.api.registration.IRecipeRegistration;
import mezz.jei.api.registration.ISubtypeRegistration;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.core.HolderLookup;
import net.minecraft.core.component.DataComponents;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.TagParser;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;

@JeiPlugin
public class BazarJei implements IModPlugin {
    record Trade(ItemStack buy, ItemStack buyB, ItemStack sell) {}

    static final RecipeType<Trade> TRADES = RecipeType.create(BazarMod.ID, "trades", Trade.class);

    @Override
    public ResourceLocation getPluginUid() {
        return ResourceLocation.fromNamespaceAndPath(BazarMod.ID, "jei");
    }

    @Override
    public void registerItemSubtypes(ISubtypeRegistration registration) {
        // casi todo el mod son objetos vanilla con componentes: JEI tiene que distinguirlos
        ISubtypeInterpreter<ItemStack> interpreter = new ISubtypeInterpreter<>() {
            public Object getSubtypeData(ItemStack stack, UidContext context) {
                var model = stack.get(DataComponents.CUSTOM_MODEL_DATA);
                var data = stack.get(DataComponents.CUSTOM_DATA);
                if (model == null && data == null)
                    return null;
                return (model == null ? "" : model.value()) + ":" + (data == null ? "" : data.copyTag().getString("bz"));
            }

            public String getLegacyStringSubtypeInfo(ItemStack stack, UidContext context) {
                Object key = getSubtypeData(stack, context);
                return key == null ? "" : key.toString();
            }
        };
        for (Item item : List.of(Items.PAPER, Items.WRITTEN_BOOK, Items.CARROT_ON_A_STICK, Items.HORSE_SPAWN_EGG,
                Items.VILLAGER_SPAWN_EGG, Items.BAT_SPAWN_EGG, Items.KNOWLEDGE_BOOK, Items.DISC_FRAGMENT_5,
                Items.COOKIE, Items.SLIME_BALL))
            registration.registerSubtypeInterpreter(VanillaTypes.ITEM_STACK, item, interpreter);
    }

    @Override
    public void registerCategories(IRecipeCategoryRegistration registration) {
        IDrawable icon = registration.getJeiHelpers().getGuiHelper()
            .createDrawableItemStack(new ItemStack(BazarMod.DEAL_RECEPTOR.get()));
        registration.addRecipeCategories(new IRecipeCategory<Trade>() {
            public RecipeType<Trade> getRecipeType() { return TRADES; }
            public Component getTitle() { return Component.translatable("bazarchino.jei.trades"); }
            public int getWidth() { return 110; }
            public int getHeight() { return 20; }
            public IDrawable getIcon() { return icon; }

            public void setRecipe(IRecipeLayoutBuilder builder, Trade trade, IFocusGroup focuses) {
                builder.addSlot(RecipeIngredientRole.INPUT, 2, 2).addItemStack(trade.buy());
                if (!trade.buyB().isEmpty())
                    builder.addSlot(RecipeIngredientRole.INPUT, 22, 2).addItemStack(trade.buyB());
                builder.addSlot(RecipeIngredientRole.OUTPUT, 86, 2).addItemStack(trade.sell());
            }

            public void draw(Trade trade, IRecipeSlotsView slots, GuiGraphics g, double mouseX, double mouseY) {
                g.drawString(Minecraft.getInstance().font, "->", 58, 6, 0xFF404040, false);
            }
        });
    }

    @Override
    public void registerRecipes(IRecipeRegistration registration) {
        HolderLookup.Provider registries = Minecraft.getInstance().level.registryAccess();
        List<Trade> trades = new ArrayList<>();
        for (String line : BazarMod.lines("trades.txt")) {
            try {
                CompoundTag tag = TagParser.parseTag(line);
                trades.add(new Trade(
                    ItemStack.parseOptional(registries, tag.getCompound("buy")),
                    ItemStack.parseOptional(registries, tag.getCompound("buyB")),
                    ItemStack.parseOptional(registries, tag.getCompound("sell"))));
            } catch (Exception e) {
                LogUtils.getLogger().warn("Trato ilegible: {}", line);
            }
        }
        registration.addRecipes(TRADES, trades);
    }

    @Override
    public void registerRecipeCatalysts(IRecipeCatalystRegistration registration) {
        registration.addRecipeCatalyst(new ItemStack(BazarMod.DEAL_RECEPTOR.get()), TRADES);
        registration.addRecipeCatalyst(new ItemStack(BazarMod.STASH.get()), TRADES);
    }
}
