#loader mixin
#sideonly client

#mixin Mixin
#{targets:"bettercombat.mod.client.EventHandlersClient"}
zenClass MixinBetterCombatSweep {

    #mixin ModifyConstant
    #{
    #    method: "updateBetterCombatTooltipHigh",
    #    constant: {
    #        stringValue: "",
    #        ordinal: 0
    #    },
    #    slice: {
    #        from: {
    #            value: "INVOKE",
    #            target: "Ljava/util/List;add(Ljava/lang/Object;)Z",
    #            ordinal: 11
    #        },
    #        to: {
    #            value: "INVOKE",
    #            target: "Ljava/util/List;add(Ljava/lang/Object;)Z",
    #            ordinal: 13
    #        }
    #    }
    #}
    function replaceSweepBlankLine(value as string) as string {
        return "- ";
    }
}