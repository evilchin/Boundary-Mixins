//Yet another Dynamic Stealth fix, or YADSF!
//Prevents mobs from getting stupid fast for no reason due to oversights.


#loader mixin

#mixin Mixin
#{
#    targets:"com.fantasticsource.dynamicstealth.server.ai.AIDynamicStealth"
#}
zenClass MixinPatchDSMovement {
    #mixin ModifyConstant
    #{
    #    method: "<init>(Lnet/minecraft/entity/EntityLiving;D)V",
    #    constant: {doubleValue: 1.25}
    #}
    function removeFleeSpeedBonus(original as double) as double {
        return 1.0;
    }

    #mixin Static
    #mixin ModifyConstant
    #{
    #    method: "getInstance(Lnet/minecraft/entity/EntityLiving;)Lcom/fantasticsource/dynamicstealth/server/ai/AIDynamicStealth;",
    #    constant: {doubleValue: 1.7}
    #}
    function removeWanderSpeedBonus(original as double) as double {
        return 1.0;
    }
    
    #mixin Static
    #mixin ModifyConstant
    #{
    #    method: "getInstance(Lnet/minecraft/entity/EntityLiving;)Lcom/fantasticsource/dynamicstealth/server/ai/AIDynamicStealth;",
    #    constant: {doubleValue: 1.2}
    #}
    function removeHighSpeedReduction(original as double) as double {
        return 1.0;
    }
    
    #mixin Static
    #mixin ModifyArg
    #{
    #    method: "getInstance(Lnet/minecraft/entity/EntityLiving;)Lcom/fantasticsource/dynamicstealth/server/ai/AIDynamicStealth;",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lcom/fantasticsource/dynamicstealth/server/ai/AIDynamicStealth;<init>(Lnet/minecraft/entity/EntityLiving;D)V"
    #    },
    #    index: 1
    #}
    function capNavigationSpeed(original as double) as double {
        if (original > 1.0) return 1.0;
        return original;
    }
}
