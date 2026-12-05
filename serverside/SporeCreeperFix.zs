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