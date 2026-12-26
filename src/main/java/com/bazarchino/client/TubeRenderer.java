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

/** Dibuja los objetos que viajan: de la cara de entrada al centro y del centro a la salida. */
public class TubeRenderer<T extends BlockEntity & TubeNode> implements BlockEntityRenderer<T> {
    @Override
    public void render(T be, float partial, PoseStack pose, MultiBufferSource buffers, int light, int overlay) {
        for (TubeContents.Parcel p : be.contents().parcels) {
            float t = Math.min(p.to == null ? 0.5f : 1f, p.progress + partial * be.speedPerTick());
            Direction side = t < 0.5f || p.to == null ? p.from : p.to;
            float out = Math.abs(t - 0.5f);
            pose.pushPose();
            pose.translate(0.5 + side.getStepX() * out, 0.5 + side.getStepY() * out, 0.5 + side.getStepZ() * out);
            pose.mulPose(Axis.YP.rotationDegrees((be.getLevel().getGameTime() + partial) * 4));
            pose.scale(0.45f, 0.45f, 0.45f);
            Minecraft.getInstance().getItemRenderer().renderStatic(p.stack, ItemDisplayContext.FIXED, light,
                OverlayTexture.NO_OVERLAY, pose, buffers, be.getLevel(), 0);
            pose.popPose();
        }
    }
}
