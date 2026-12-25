//Turns off the alt sweep attack animation that looks gross.


#loader mixin
#sideonly client

import native.java.util.Random;

#mixin Mixin
#{
#   targets:"bettercombat.mod.client.BetterCombatHand"
#}
zenClass MixinSweepAnimationFix {
    #mixin Static
    #mixin Redirect
    #{
    #   method: "setSweeping(I)V",
    #   at: {
    #       value: "INVOKE",
    #       target: "Ljava/util/Random;nextBoolean()Z"
    #   }
    #}
    function forceSweepAnimation(random as Random) as bool {
        return false;
    }
}