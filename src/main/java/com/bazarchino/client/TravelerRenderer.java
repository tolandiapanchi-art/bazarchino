package com.bazarchino.client;

import com.bazarchino.TravelerTubeBlock;
import com.bazarchino.TravelerTubeBlockEntity;
import com.mojang.blaze3d.vertex.PoseStack;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.client.renderer.block.BlockRenderDispatcher;
import net.minecraft.core.Direction.Axis;
import net.minecraftforge.client.model.data.ModelData;

public class TravelerRenderer extends TubeRenderer<TravelerTubeBlockEntity> {
   public void render(TravelerTubeBlockEntity be, float partial, PoseStack pose, MultiBufferSource buffers, int light, int overlay) {
      super.render(be, partial, pose, buffers, light, overlay);
      BlockRenderDispatcher blocks = Minecraft.getInstance().getBlockRenderer();
      Axis axis = (Axis)be.getBlockState().getValue(TravelerTubeBlock.AXIS);
      float angle = ((float)be.getLevel().getGameTime() + partial) * be.getSpeed() * 0.3F % 360.0F;
      pose.pushPose();
      pose.translate(0.5, 0.5, 0.5);
      if (axis == Axis.X) {
         pose.mulPose(com.mojang.math.Axis.ZP.rotationDegrees(-90.0F));
      } else if (axis == Axis.Z) {
         pose.mulPose(com.mojang.math.Axis.XP.rotationDegrees(90.0F));
      }

      pose.mulPose(com.mojang.math.Axis.YP.rotationDegrees(angle));
      pose.translate(-0.5, -0.5, -0.5);
      blocks.getModelRenderer()
         .renderModel(
            pose.last(),
            buffers.getBuffer(RenderType.cutout()),
            be.getBlockState(),
            Minecraft.getInstance().getModelManager().getModel(ClientSetup.COG),
            1.0F,
            1.0F,
            1.0F,
            light,
            overlay,
            ModelData.EMPTY,
            RenderType.cutout()
         );
      pose.popPose();
   }
}
