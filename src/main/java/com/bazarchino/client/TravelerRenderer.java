package com.bazarchino.client;

import com.bazarchino.TravelerTubeBlock;
import com.bazarchino.TravelerTubeBlockEntity;
import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.math.Axis;

import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.client.renderer.block.BlockRenderDispatcher;
import net.minecraft.core.Direction;
import net.neoforged.neoforge.client.model.data.ModelData;

public class TravelerRenderer extends TubeRenderer<TravelerTubeBlockEntity> {
    @Override
    public void render(TravelerTubeBlockEntity be, float partial, PoseStack pose, MultiBufferSource buffers,
                       int light, int overlay) {
        super.render(be, partial, pose, buffers, light, overlay);
        BlockRenderDispatcher blocks = Minecraft.getInstance().getBlockRenderer();
        Direction.Axis axis = be.getBlockState().getValue(TravelerTubeBlock.AXIS);
        float angle = ((be.getLevel().getGameTime() + partial) * be.getSpeed() * 0.3f) % 360;
        pose.pushPose();
        pose.translate(0.5, 0.5, 0.5);
        if (axis == Direction.Axis.X)
            pose.mulPose(Axis.ZP.rotationDegrees(-90));
        else if (axis == Direction.Axis.Z)
            pose.mulPose(Axis.XP.rotationDegrees(90));
        pose.mulPose(Axis.YP.rotationDegrees(angle));
        pose.translate(-0.5, -0.5, -0.5);
        blocks.getModelRenderer().renderModel(pose.last(), buffers.getBuffer(RenderType.cutout()), be.getBlockState(),
            Minecraft.getInstance().getModelManager().getModel(ClientSetup.COG), 1, 1, 1, light, overlay,
            ModelData.EMPTY, RenderType.cutout());
        pose.popPose();
    }
}
