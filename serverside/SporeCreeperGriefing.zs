//Prevent Spore Creepers from NetherEX from griefing blocks.
//Changed this because they infect other nether mobs to spawn more and more of them.
//Thus they'll blow up and grief the entire nether from spreading their sickness or whatever.


#loader mixin

import mixin.CallbackInfo;

#mixin Mixin
#{
#    targets:"logictechcorp.netherex.world.ExplosionSpore"
#}
zenClass MixinSporeCreeperGriefing {
    #mixin Inject
    #{
    #    method: "func_77278_a",
    #    at: {
    #        value: "RETURN"
    #    }
    #}
    function preventBlockDamage(x as CallbackInfo) as void {
        this0.clearAffectedBlockPositions();
    }
}
