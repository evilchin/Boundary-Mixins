//Reformats the mining tooltip from insightful tooltips to be blue instead of green. 
//I use blue formatting in Boundary for all tooltips, so that's why I wrote this.


#loader mixin
#sideonly client

#mixin Mixin
#{
#     targets:"com.hom.insightful_tooltips.events.ModTooltipEvents"
#}

zenClass MixinInsightfulTooltips {
    #mixin Static
    #mixin ModifyArg
    #{
    #    method: "onItemTooltip",
    #    at: {
    #        value: "INVOKE",
    #        target: "Ljava/lang/String;format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;"
    #    },
    #    index: 0
    #}

    function changeMiningSpeedFormat(format as string) as string {
        if (format == "§2 %.1f Mining Speed") {
            return "§9 %.2f Mining Speed";
        }
        if (format == "§2 %d Mining Speed") {
            return "§9 %d Mining Speed";
        }
        return format;
    }
}
