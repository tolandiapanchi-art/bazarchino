package com.bazarchino;

import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import com.mojang.brigadier.exceptions.SimpleCommandExceptionType;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.concurrent.ThreadLocalRandom;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import net.minecraft.advancements.critereon.MinMaxBounds;
import net.minecraft.commands.CommandFunction;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.CompoundTagArgument;
import net.minecraft.commands.arguments.EntityArgument;
import net.minecraft.commands.arguments.NbtPathArgument;
import net.minecraft.commands.arguments.RangeArgument;
import net.minecraft.commands.arguments.ResourceLocationArgument;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.DoubleTag;
import net.minecraft.nbt.FloatTag;
import net.minecraft.nbt.NbtUtils;
import net.minecraft.nbt.NumericTag;
import net.minecraft.nbt.Tag;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.item.ItemStack;
import net.minecraftforge.event.RegisterCommandsEvent;

/** Lo que las funciones usan y 1.20.1 no trae: /random, macros (bzm) y borrar por NBT (bzclear). */
public class BazarCommands {
   private static final Pattern VAR = Pattern.compile("\\$\\(([A-Za-z0-9_]+)\\)");

   static void register(RegisterCommandsEvent event) {
      var dispatcher = event.getDispatcher();
      if (dispatcher.getRoot().getChild("random") == null) {
         dispatcher.register(Commands.literal("random").then(Commands.literal("value")
            .then(Commands.argument("range", RangeArgument.intRange()).executes(c -> {
               MinMaxBounds.Ints r = RangeArgument.Ints.getRange(c, "range");
               int min = r.getMin() == null ? 0 : r.getMin();
               int max = r.getMax() == null ? Integer.MAX_VALUE - 1 : r.getMax();
               return ThreadLocalRandom.current().nextInt(min, max + 1);
            }))));
      }
      dispatcher.register(Commands.literal("bzclear").requires(s -> s.hasPermission(2))
         .then(Commands.argument("targets", EntityArgument.players())
            .then(Commands.argument("nbt", CompoundTagArgument.compoundTag())
               .executes(c -> clear(c, -1))
               .then(Commands.argument("max", IntegerArgumentType.integer(0))
                  .executes(c -> clear(c, IntegerArgumentType.getInteger(c, "max")))))));
      dispatcher.register(Commands.literal("bzm").requires(s -> s.hasPermission(2))
         .then(Commands.argument("function", ResourceLocationArgument.id())
            .then(Commands.argument("args", CompoundTagArgument.compoundTag())
               .executes(c -> macro(c, CompoundTagArgument.getCompoundTag(c, "args"))))
            .then(Commands.literal("with").then(Commands.literal("storage")
               .then(Commands.argument("storage", ResourceLocationArgument.id())
                  .executes(c -> macro(c, storage(c)))
                  .then(Commands.argument("path", NbtPathArgument.nbtPath()).executes(c -> {
                     Tag tag = NbtPathArgument.getPath(c, "path").get(storage(c)).get(0);
                     if (!(tag instanceof CompoundTag compound)) throw error("bzm: no es un compuesto");
                     return macro(c, compound);
                  })))))));
   }

   private static CommandSyntaxException error(String message) {
      return new SimpleCommandExceptionType(Component.literal(message)).create();
   }

   private static int clear(CommandContext<CommandSourceStack> c, int max) throws CommandSyntaxException {
      Collection<ServerPlayer> targets = EntityArgument.getPlayers(c, "targets");
      CompoundTag filter = CompoundTagArgument.getCompoundTag(c, "nbt");
      int total = 0;
      for (ServerPlayer player : targets) {
         Inventory inv = player.getInventory();
         int left = max;
         for (int i = 0; i < inv.getContainerSize(); i++) {
            ItemStack stack = inv.getItem(i);
            if (stack.isEmpty() || !NbtUtils.compareNbt(filter, stack.getTag(), true)) continue;
            if (max == 0) {
               total += stack.getCount();
            } else {
               int n = max < 0 ? stack.getCount() : Math.min(left, stack.getCount());
               stack.shrink(n);
               left -= n;
               total += n;
               if (max > 0 && left <= 0) break;
            }
         }
         player.containerMenu.broadcastChanges();
      }
      if (total == 0) throw error("No se han encontrado objetos");
      return total;
   }

   private static CompoundTag storage(CommandContext<CommandSourceStack> c) {
      return c.getSource().getServer().getCommandStorage().get(ResourceLocationArgument.getId(c, "storage"));
   }

   private static String text(Tag tag) {
      if (tag instanceof FloatTag || tag instanceof DoubleTag) {
         return BigDecimal.valueOf(((NumericTag)tag).getAsDouble()).setScale(15, RoundingMode.HALF_UP).stripTrailingZeros().toPlainString();
      }
      return tag instanceof NumericTag n ? String.valueOf(n.getAsLong()) : tag.getAsString();
   }

   private static int macro(CommandContext<CommandSourceStack> c, CompoundTag args) throws CommandSyntaxException {
      ResourceLocation id = ResourceLocationArgument.getId(c, "function");
      List<String> lines = new ArrayList<>();
      try (InputStream in = BazarCommands.class.getResourceAsStream("/bazar/macros/" + id.getPath() + ".mcfunction");
           BufferedReader r = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8))) {
         for (String line = r.readLine(); line != null; line = r.readLine()) {
            if (line.startsWith("$")) {
               Matcher m = VAR.matcher(line.substring(1));
               StringBuilder out = new StringBuilder();
               while (m.find()) {
                  Tag value = args.get(m.group(1));
                  if (value == null) throw error("bzm " + id + ": falta " + m.group(1));
                  m.appendReplacement(out, Matcher.quoteReplacement(text(value)));
               }
               m.appendTail(out);
               line = out.toString();
            }
            lines.add(line);
         }
      } catch (CommandSyntaxException e) {
         throw e;
      } catch (Exception e) {
         throw error("bzm " + id + ": " + e.getMessage());
      }
      var server = c.getSource().getServer();
      CommandSourceStack source = c.getSource().withSuppressedOutput().withMaximumPermission(2);
      try {
         CommandFunction function = CommandFunction.fromLines(id, server.getCommands().getDispatcher(), source, lines);
         server.getFunctions().execute(function, source);
      } catch (IllegalArgumentException e) {
         throw error("bzm " + id + ": " + e.getMessage());
      }
      return 1;
   }
}
