package com.bazarchino.client;

import com.bazarchino.TubeContents;
import com.bazarchino.TubeNode;
import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.math.Axis;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.blockentity.BlockEntityRenderer;
import net.minecraft.client.renderer.texture.OverlayTexture;
import net.minecraft.core.Direction;
import net.minecraft.world.item.ItemDisplayContext;
import net.minecraft.world.level.block.entity.BlockEntity;

public class TubeRenderer<T extends BlockEntity & TubeNode> implements BlockEntityRenderer<T> {
   public void render(T be, float partial, PoseStack pose, MultiBufferSource buffers, int light, int overlay) {
      for (TubeContents.Parcel p : be.contents().parcels) {
         float t = Math.min(p.to == null ? 0.5F : 1.0F, p.progress + partial * be.speedPerTick());
         Direction side = !(t < 0.5F) && p.to != null ? p.to : p.from;
         float out = Math.abs(t - 0.5F);
         pose.pushPose();
         pose.translate(0.5 + side.getStepX() * out, 0.5 + side.getStepY() * out, 0.5 + side.getStepZ() * out);
         pose.mulPose(Axis.YP.rotationDegrees(((float)be.getLevel().getGameTime() + partial) * 4.0F));
         pose.scale(0.45F, 0.45F, 0.45F);
         Minecraft.getInstance()
            .getItemRenderer()
            .renderStatic(p.stack, ItemDisplayContext.FIXED, light, OverlayTexture.NO_OVERLAY, pose, buffers, be.getLevel(), 0);
         pose.popPose();
      }
   }
}
