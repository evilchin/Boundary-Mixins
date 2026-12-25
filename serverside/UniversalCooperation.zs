//YADSF! Makes mobs work together and cooperate by ignoring species.
//They'll now listen to warnings from each other and work together.
//For example husks help damaged creepers and vice versa. Divide and conquer bitch!


#loader mixin

import native.net.minecraft.entity.EntityLivingBase;
import native.com.fantasticsource.dynamicstealth.server.threat.Threat.THREAT_TYPE;
import native.net.minecraft.util.math.BlockPos;
import mixin.Operation;

#mixin Mixin
#{
#   targets:"com.fantasticsource.dynamicstealth.server.senses.hearing.Communication"
#}
zenClass MixinUniversalCooperation {
    #mixin Static
    #mixin WrapOperation
    #{
    #   method: "tryWarn",
    #   at: {
    #       value: "INVOKE",
    #       target: "Lcom/fantasticsource/dynamicstealth/server/HelperSystem;rep(Lnet/minecraft/entity/EntityLivingBase;Lnet/minecraft/entity/EntityLivingBase;)I",
    #       ordinal: 0
    #   }
    #}
    function allowCrossSpeciesWarnings(helper as EntityLivingBase, warner as EntityLivingBase, original as Operation) as int {
        return 2147483647;
    }

    #mixin Static
    #mixin WrapOperation
    #{
    #   method: "tryWarn",
    #   at: {
    #       value: "INVOKE",
    #       target: "Lcom/fantasticsource/dynamicstealth/server/threat/Threat;apply(Lnet/minecraft/entity/EntityLivingBase;Lnet/minecraft/entity/EntityLivingBase;DLcom/fantasticsource/dynamicstealth/server/threat/Threat$THREAT_TYPE;Z)V"
    #   }
    #}
    function makeWarningsNeutral(searcher as EntityLivingBase, target as EntityLivingBase, threatPercentage as double, type as THREAT_TYPE, canSee as bool, original as Operation) as void {
        original.call(searcher, target, threatPercentage, type, false);
    }
}

//Need this because mobs make moshpits around the victim with just the stuff above.
#mixin Mixin
#{
#   targets:"com.fantasticsource.dynamicstealth.DynamicStealth"
#}
zenClass MixinRemoveReverseWarning {
    #mixin Static
    #mixin WrapOperation
    #{
    #   method: "entityAttackedPost",
    #   at: {
    #       value: "INVOKE",
    #       target: "Lcom/fantasticsource/dynamicstealth/server/senses/hearing/Communication;warn(Lnet/minecraft/entity/EntityLivingBase;Lnet/minecraft/entity/EntityLivingBase;Lnet/minecraft/util/math/BlockPos;Z)V",
    #       ordinal: 1
    #   }
    #}
    function ignoreReverseWarning(searcher as EntityLivingBase, danger as EntityLivingBase, dangerPos as BlockPos, canSee as bool, original as Operation) as void {}
}