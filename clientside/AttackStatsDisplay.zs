//Reformats some Immersive Combat (by Burgggy) weapon stats to show decimal points into the hundredths place. 
//So 1.45 attack speed wont convert to 1.5 on the tooltip, and instead list as 1.45. 


#loader mixin
#sideonly client

#mixin Mixin
#{
#     targets:"bettercombat.mod.client.EventHandlersClient"
#}
zenClass MixinAttackStatsDisplay {
    #mixin Static
    #mixin ModifyArg
    #{
    #    method: "reformatDamageString",
    #    at: {
    #        value: "INVOKE",
    #        target: "Ljava/lang/String;format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;"
    #    },
    #    index: 0
    #}
    function changeAttackFormat(format as string) as string {
        if (format == "%.1f") {
            return "%.2f";
        }
        return format;
    }

    #mixin Static
    #mixin ModifyArg
    #{
    #    method: "reformatSpeedString",
    #    at: {
    #        value: "INVOKE",
    #        target: "Ljava/lang/String;format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;"
    #    },
    #    index: 0
    #}
    function changeSpeedFormat(format as string) as string {
        if (format == "%.1f") {
            return "%.2f";
        }
        return format;
    }
}
