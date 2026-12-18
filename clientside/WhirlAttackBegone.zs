//Removes the spin or whirl attack from Mo' Bends, because the config is bugged.
//You can safely remove Mo' Bends and keep this script.


#modloaded mobends
#loader mixin
#sideonly client

#mixin Mixin
#{
#    targets:"goblinbob.mobends.standard.animation.bit.biped.item.SwordAction"
#}
zenClass MixinWhirlAttackBegone {
    #mixin Static
    #mixin ModifyExpressionValue
    #{
    #    method: "nextMove(Lgoblinbob/mobends/standard/data/BipedEntityData;)V",
    #    at: {
    #        value: "INVOKE",
    #        target: "Ljava/util/List;size()I"
    #    }
    #}
    function limitSwordAnimationCount(original as int) as int {
        return 4;
    }
}