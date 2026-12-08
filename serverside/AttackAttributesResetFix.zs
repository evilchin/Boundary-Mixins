//Compat for Immersive Combat and Attribute Keeper (by InvaderMonky). 
//Immersive Combat force attack damage and attack speed to reset to a config'ed value upon death, so I turn that code off.
//This lets you save those stats with AttributeKeeper and modify them with leveling bonuses or skills from reskillable.


#loader mixin

import native.net.minecraft.entity.ai.attributes.IAttributeInstance;

#mixin Mixin
#{targets:"bettercombat.mod.server.EventHandlers"}
zenClass MixinAttackAttributesResetFix {
    #mixin Redirect
    #{
    #    method: "entityJoinWorldEvent",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lnet/minecraft/entity/ai/attributes/IAttributeInstance;func_111128_a(D)V"
    #    }
    #}
    function preventAttackAttributeReset(attribute as IAttributeInstance, value as double) as void {
    }
}
