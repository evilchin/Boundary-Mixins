#loader mixin

import native.net.minecraft.entity.EntityLivingBase;
import mixin.Operation;

#mixin Mixin
#{targets:"com.fantasticsource.dynamicstealth.client.RenderAlterer"}
zenClass MixinRenderAlterer {

    #mixin Static
    #mixin WrapOperation
    #{
    #    method: "preRender",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lnet/minecraft/entity/EntityLivingBase;func_82142_c(Z)V"
    #    }
    #}
    function preserveVanillaInvisibility(entity as EntityLivingBase, invisible as bool, original as Operation) as void {
        original.call(entity, entity.isInvisible());
    }
}