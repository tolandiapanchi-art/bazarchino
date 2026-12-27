package com.bazarchino;

import com.google.gson.JsonArray;
import com.google.gson.JsonDeserializationContext;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonSerializationContext;
import java.util.ArrayList;
import java.util.List;
import net.minecraft.nbt.ListTag;
import net.minecraft.nbt.StringTag;
import net.minecraft.nbt.Tag;
import net.minecraft.util.GsonHelper;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.storage.loot.LootContext;
import net.minecraft.world.level.storage.loot.functions.LootItemConditionalFunction;
import net.minecraft.world.level.storage.loot.functions.LootItemFunctionType;
import net.minecraft.world.level.storage.loot.predicates.LootItemCondition;

/** minecraft:set_written_book_pages de 1.21, que no existe en 1.20.1. */
public class SetPages extends LootItemConditionalFunction {
   private final List<String> pages;
   private final boolean append;

   SetPages(LootItemCondition[] conditions, List<String> pages, boolean append) {
      super(conditions);
      this.pages = pages;
      this.append = append;
   }

   @Override
   public LootItemFunctionType getType() {
      return BazarMod.SET_PAGES.get();
   }

   @Override
   protected ItemStack run(ItemStack stack, LootContext context) {
      ListTag list = this.append ? stack.getOrCreateTag().getList("pages", Tag.TAG_STRING) : new ListTag();
      this.pages.forEach(p -> list.add(StringTag.valueOf(p)));
      stack.getOrCreateTag().put("pages", list);
      return stack;
   }

   public static class Serializer extends LootItemConditionalFunction.Serializer<SetPages> {
      @Override
      public void serialize(JsonObject json, SetPages f, JsonSerializationContext context) {
         super.serialize(json, f, context);
         JsonArray array = new JsonArray();
         f.pages.forEach(array::add);
         json.add("pages", array);
         json.addProperty("mode", f.append ? "append" : "replace_all");
      }

      @Override
      public SetPages deserialize(JsonObject json, JsonDeserializationContext context, LootItemCondition[] conditions) {
         List<String> pages = new ArrayList<>();
         for (JsonElement e : GsonHelper.getAsJsonArray(json, "pages")) pages.add(e.toString());
         return new SetPages(conditions, pages, "append".equals(GsonHelper.getAsString(json, "mode", "replace_all")));
      }
   }
}
