package com.bazarchino.client;

import com.bazarchino.BazarMod;
import com.mojang.logging.LogUtils;
import mezz.jei.api.ingredients.subtypes.IIngredientSubtypeInterpreter;
import java.util.ArrayList;
import java.util.List;
import mezz.jei.api.IModPlugin;
import mezz.jei.api.JeiPlugin;
import mezz.jei.api.constants.VanillaTypes;
import mezz.jei.api.gui.builder.IRecipeLayoutBuilder;
import mezz.jei.api.gui.drawable.IDrawable;
import mezz.jei.api.gui.ingredient.IRecipeSlotsView;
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
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.TagParser;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.ItemLike;

@JeiPlugin
public class BazarJei implements IModPlugin {
   static final RecipeType<BazarJei.Trade> TRADES = RecipeType.create("bazarchino", "trades", BazarJei.Trade.class);

   public ResourceLocation getPluginUid() {
      return new ResourceLocation("bazarchino", "jei");
   }

   public void registerItemSubtypes(ISubtypeRegistration registration) {
      IIngredientSubtypeInterpreter<ItemStack> interpreter = (stack, context) -> {
         CompoundTag tag = stack.getTag();
         return tag == null ? IIngredientSubtypeInterpreter.NONE : tag.getInt("CustomModelData") + ":" + tag.getString("bz");
      };

      for (Item item : List.of(
         Items.PAPER,
         Items.WRITTEN_BOOK,
         Items.CARROT_ON_A_STICK,
         Items.HORSE_SPAWN_EGG,
         Items.VILLAGER_SPAWN_EGG,
         Items.BAT_SPAWN_EGG,
         Items.KNOWLEDGE_BOOK,
         Items.DISC_FRAGMENT_5,
         Items.COOKIE,
         Items.SLIME_BALL
      )) {
         registration.registerSubtypeInterpreter(VanillaTypes.ITEM_STACK, item, interpreter);
      }
   }

   public void registerCategories(IRecipeCategoryRegistration registration) {
      final IDrawable icon = registration.getJeiHelpers().getGuiHelper().createDrawableItemStack(new ItemStack((ItemLike)BazarMod.DEAL_RECEPTOR.get()));
      registration.addRecipeCategories(new IRecipeCategory[]{new IRecipeCategory<BazarJei.Trade>() {
         public RecipeType<BazarJei.Trade> getRecipeType() {
            return BazarJei.TRADES;
         }

         public Component getTitle() {
            return Component.translatable("bazarchino.jei.trades");
         }

         public IDrawable getBackground() {
            return registration.getJeiHelpers().getGuiHelper().createBlankDrawable(110, 20);
         }

         public int getWidth() {
            return 110;
         }

         public int getHeight() {
            return 20;
         }

         public IDrawable getIcon() {
            return icon;
         }

         public void setRecipe(IRecipeLayoutBuilder builder, BazarJei.Trade trade, IFocusGroup focuses) {
            builder.addSlot(RecipeIngredientRole.INPUT, 2, 2).addItemStack(trade.buy());
            if (!trade.buyB().isEmpty()) {
               builder.addSlot(RecipeIngredientRole.INPUT, 22, 2).addItemStack(trade.buyB());
            }

            builder.addSlot(RecipeIngredientRole.OUTPUT, 86, 2).addItemStack(trade.sell());
         }

         public void draw(BazarJei.Trade trade, IRecipeSlotsView slots, GuiGraphics g, double mouseX, double mouseY) {
            g.drawString(Minecraft.getInstance().font, "->", 58, 6, -12566464, false);
         }
      }});
   }

   public void registerRecipes(IRecipeRegistration registration) {
      List<BazarJei.Trade> trades = new ArrayList<>();

      for (String line : BazarMod.lines("trades.txt")) {
         try {
            CompoundTag tag = TagParser.parseTag(line);
            trades.add(
               new BazarJei.Trade(
                  ItemStack.of(tag.getCompound("buy")),
                  ItemStack.of(tag.getCompound("buyB")),
                  ItemStack.of(tag.getCompound("sell"))
               )
            );
         } catch (Exception var7) {
            LogUtils.getLogger().warn("Trato ilegible: {}", line);
         }
      }

      registration.addRecipes(TRADES, trades);
   }

   public void registerRecipeCatalysts(IRecipeCatalystRegistration registration) {
      registration.addRecipeCatalyst(new ItemStack((ItemLike)BazarMod.DEAL_RECEPTOR.get()), new RecipeType[]{TRADES});
      registration.addRecipeCatalyst(new ItemStack((ItemLike)BazarMod.STASH.get()), new RecipeType[]{TRADES});
   }

   record Trade(ItemStack buy, ItemStack buyB, ItemStack sell) {
   }
}
