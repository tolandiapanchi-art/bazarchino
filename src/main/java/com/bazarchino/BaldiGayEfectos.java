package com.bazarchino;

import java.util.Optional;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.Item;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.event.TickEvent;
import net.minecraftforge.common.util.LazyOptional;

@Mod.EventBusSubscriber(
   modid = "bazarchino"
)
public class BaldiGayEfectos {
   @SubscribeEvent
   public static void tick(TickEvent.PlayerTickEvent var0) {
      if (var0.phase != TickEvent.Phase.END) return;
      Player var1 = var0.player;
      if (!var1.level().isClientSide && var1.tickCount % 20 == 0 && BaldiGay.item != null) {
         if (puesto(var1, BaldiGay.item)) {
            var1.addEffect(new MobEffectInstance(MobEffects.NIGHT_VISION, 300, 0, true, false, true));
            var1.addEffect(new MobEffectInstance(MobEffects.DAMAGE_BOOST, 300, 2, true, false, true));
         }
      }
   }

   static boolean puesto(LivingEntity var0, Item var1) {
      boolean var2 = false;

      try {
         Class var3 = Class.forName("top.theillusivec4.curios.api.CuriosApi");
         var2 = true;
         Object raw = var3.getMethod("getCuriosInventory", LivingEntity.class).invoke(null, var0);
         Optional var4 = raw instanceof LazyOptional<?> lazy ? lazy.resolve() : (Optional)raw;
         if (var4.isPresent()) {
            Class var5 = Class.forName("top.theillusivec4.curios.api.type.capability.ICuriosItemHandler");
            Optional var6 = (Optional)var5.getMethod("findFirstCurio", Item.class).invoke(var4.get(), var1);
            if (var6.isPresent()) {
               return true;
            }
         }
      } catch (LinkageError | ReflectiveOperationException var8) {
      }

      try {
         Class var9 = Class.forName("io.wispforest.accessories.api.AccessoriesCapability");
         var2 = true;
         Object var10 = var9.getMethod("get", LivingEntity.class).invoke(null, var0);
         if (var10 != null && (Boolean)var9.getMethod("isEquipped", Item.class).invoke(var10, var1)) {
            return true;
         }
      } catch (LinkageError | ReflectiveOperationException var7) {
      }

      return !var2 && var0.getOffhandItem().is(var1);
   }
}
