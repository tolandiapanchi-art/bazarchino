package com.bazarchino.mixin;

import net.minecraft.advancements.CriteriaTriggers;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.nbt.Tag;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResultHolder;
import net.minecraft.world.effect.MobEffect;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.UseAnim;
import net.minecraft.world.level.Level;
import net.minecraftforge.registries.ForgeRegistries;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/** Componentes de 1.21 que en 1.20.1 no existen por objeto: pila, durabilidad, brillo y comida. */
@Mixin(ItemStack.class)
public abstract class ItemStackMixin {
   private ItemStack bazar$self() {
      return (ItemStack)(Object)this;
   }

   private CompoundTag bazar$food() {
      CompoundTag tag = bazar$self().getTag();
      return tag != null && tag.contains("bz_food", Tag.TAG_COMPOUND) ? tag.getCompound("bz_food") : null;
   }

   private void bazar$number(String key, CallbackInfoReturnable<Integer> cir) {
      CompoundTag tag = bazar$self().getTag();
      if (tag != null && tag.contains(key)) cir.setReturnValue(tag.getInt(key));
   }

   @Inject(method = "getMaxStackSize", at = @At("HEAD"), cancellable = true)
   private void bazar$stack(CallbackInfoReturnable<Integer> cir) {
      bazar$number("bz_max", cir);
   }

   @Inject(method = "getMaxDamage", at = @At("HEAD"), cancellable = true)
   private void bazar$damage(CallbackInfoReturnable<Integer> cir) {
      bazar$number("bz_dmg", cir);
   }

   @Inject(method = "hasFoil", at = @At("HEAD"), cancellable = true)
   private void bazar$foil(CallbackInfoReturnable<Boolean> cir) {
      CompoundTag tag = bazar$self().getTag();
      if (tag != null && tag.contains("bz_glint")) cir.setReturnValue(tag.getBoolean("bz_glint"));
   }

   @Inject(method = "getUseAnimation", at = @At("HEAD"), cancellable = true)
   private void bazar$anim(CallbackInfoReturnable<UseAnim> cir) {
      if (bazar$food() != null) cir.setReturnValue(UseAnim.EAT);
   }

   @Inject(method = "getUseDuration", at = @At("HEAD"), cancellable = true)
   private void bazar$duration(CallbackInfoReturnable<Integer> cir) {
      CompoundTag food = bazar$food();
      if (food != null) cir.setReturnValue(Math.round(food.getFloat("secs") * 20.0F));
   }

   @Inject(method = "use", at = @At("HEAD"), cancellable = true)
   private void bazar$use(Level level, Player player, InteractionHand hand, CallbackInfoReturnable<InteractionResultHolder<ItemStack>> cir) {
      CompoundTag food = bazar$food();
      if (food == null) return;
      if (player.canEat(food.getBoolean("always"))) {
         player.startUsingItem(hand);
         cir.setReturnValue(InteractionResultHolder.consume(bazar$self()));
      } else {
         cir.setReturnValue(InteractionResultHolder.fail(bazar$self()));
      }
   }

   @Inject(method = "finishUsingItem", at = @At("HEAD"), cancellable = true)
   private void bazar$eat(Level level, LivingEntity entity, CallbackInfoReturnable<ItemStack> cir) {
      CompoundTag food = bazar$food();
      if (food == null) return;
      ItemStack stack = bazar$self();
      if (!level.isClientSide) {
         if (entity instanceof ServerPlayer player) {
            player.getFoodData().eat(food.getInt("n"), food.getInt("n") == 0 ? 0.0F : food.getFloat("s") / (food.getInt("n") * 2.0F));
            CriteriaTriggers.CONSUME_ITEM.trigger(player, stack);
         }
         ListTag effects = food.getList("fx", Tag.TAG_COMPOUND);
         for (int i = 0; i < effects.size(); i++) {
            CompoundTag e = effects.getCompound(i);
            MobEffect effect = ForgeRegistries.MOB_EFFECTS.getValue(new ResourceLocation(e.getString("id")));
            if (effect != null && level.random.nextFloat() < e.getFloat("p")) {
               entity.addEffect(new MobEffectInstance(effect, e.getInt("d"), e.getInt("a")));
            }
         }
      }
      if (!(entity instanceof Player player && player.getAbilities().instabuild)) stack.shrink(1);
      cir.setReturnValue(stack);
   }
}
