//Another small Immersive Combat fix to make sweep display like all other weapon stats. 
//No weird line break or indent. It looks way nicer to say the least.


#loader mixin
#sideonly client

#mixin Mixin
#{
#     targets:"bettercombat.mod.client.EventHandlersClient"
#}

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
