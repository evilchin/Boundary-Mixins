#loader mixin
#sideonly client

#mixin Mixin
#{targets:"bettercombat.mod.client.EventHandlersClient"}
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