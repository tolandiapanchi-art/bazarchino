package com.bazarchino.client;

import java.util.ArrayList;
import java.util.List;
import net.minecraft.network.chat.ClickEvent;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.MutableComponent;
import net.minecraft.network.chat.Style;
import net.minecraft.network.chat.ClickEvent.Action;

public final class PhoneContacts {
   public static List<Component> prepare(List<Component> var0) {
      if (var0.isEmpty()) {
         return var0;
      } else {
         MutableComponent var1 = Component.literal("");
         var1.append(Component.literal("Tus chats\n\n").withStyle(s -> s.withColor(744010)));

         for (int var2 = 1; var2 < var0.size(); var2++) {
            String var3 = ((Component)var0.get(var2)).getString().strip().split("\n")[0].replaceAll("[^\\p{L}\\p{N} ]", "").strip();
            MutableComponent var4 = Component.literal("● " + var3 + "\n\n");
            var4.setStyle(Style.EMPTY.withClickEvent(new ClickEvent(Action.CHANGE_PAGE, Integer.toString(var2))));
            var1.append(var4);
         }

         MutableComponent var5 = Component.literal("");
         var5.append(var1);
         ArrayList var6 = new ArrayList(var0);
         var6.set(0, var5);
         return var6;
      }
   }

   public static int click(int var0, Style var1) {
      if (var0 == 0 && var1 != null) {
         ClickEvent var2 = var1.getClickEvent();
         return var2 != null && var2.getAction() == Action.CHANGE_PAGE ? Integer.parseInt(var2.getValue()) : var0;
      } else {
         return var0;
      }
   }

   public static int back(int var0) {
      return var0 > 0 ? 0 : -1;
   }
}
