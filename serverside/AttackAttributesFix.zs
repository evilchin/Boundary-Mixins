#loader mixin

import native.net.minecraft.entity.ai.attributes.IAttributeInstance;

#mixin Mixin
#{targets:"bettercombat.mod.server.EventHandlers"}
zenClass MixinBetterCombat {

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