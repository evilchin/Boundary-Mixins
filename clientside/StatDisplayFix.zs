//Reformats some Immersive Combat (by Burgggy) weapon stats to show decimal points into the hundredths place. 
//So 1.45 attack speed wont convert to 1.5 on the tooltip, and instead list as 1.45. 


#loader mixin
#sideonly client

#mixin Mixin
#{
#     targets:"bettercombat.mod.client.EventHandlersClient"
#}

zenClass MixinBetterCombatAttackSpeed {
    #mixin Static
    #mixin ModifyArg
    #{
    #    method: "reformatAttackString",
    #    at: {
    #        value: "INVOKE",
    #        target: "Ljava/lang/String;format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;"
    #    },
    #    index: 0
    #}
    function changeNormalAttackFormat(format as string) as string {
        if (format == "%.1f") {
            return "%.2f";
        }
        return format;
    }

    #mixin Static
    #mixin ModifyArg
    #{
    #    method: "updateBetterCombatTooltipHigh",
    #    at: {
    #        value: "INVOKE",
    #        target: "Ljava/lang/String;format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;"
    #    },
    #    index: 0
    #}
    function changeCustomWeaponFormat(format as string) as string {
        if (format == "%.1f") {
            return "%.2f";
        }
        return format;
    }
}
