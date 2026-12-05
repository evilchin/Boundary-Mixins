//Prevent Spore Creepers from NetherEX from griefing blocks.
//Changed this because they infect other nether mobs and which causes them to cascade into blowing up all neighboring areas near where they spawn.

#loader mixin

import mixin.CallbackInfo;

#mixin Mixin
#{targets:"logictechcorp.netherex.world.ExplosionSpore"}
zenClass MixinExplosionSpore {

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
