//Tells Dynamic Stealth's invis rendering changes to fuck off and instead defer back to vanilla. 
//This fixes a pretty big problem with the mod, which is that it hijacks visibility rendering even with player senses off.
//Mobs and stuff can go invis again! For real guise!


#loader mixin

import native.net.minecraft.entity.EntityLivingBase;
import mixin.Operation;

#mixin Mixin
#{
#     targets:"com.fantasticsource.dynamicstealth.client.RenderAlterer"
#}
zenClass MixinInvisRenderFix {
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
