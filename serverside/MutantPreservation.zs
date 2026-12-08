//Compat with Mutant Beast and Dynamic Stealth. 
//Dynamic Stealth causes mutant creepers to be removed when they do their jump attack due to spaghetti blah blah blah.
//All you need to know is this prevents them from getting silently removed.


#loader mixin

import native.net.minecraft.world.Explosion;
import native.net.minecraftforge.event.world.ExplosionEvent;
import native.chumbanotz.mutantbeasts.entity.mutant.MutantCreeperEntity;
import mixin.CallbackInfo;

#mixin Mixin
#{
#     targets:"com.fantasticsource.dynamicstealth.DynamicStealth"
#}
zenClass MixinMutantPreservation {
    #mixin Static
    #mixin Inject
    #{
    #    method: "kamikazeDeath",
    #    at: {
    #        value: "HEAD"
    #    },
    #    cancellable: true
    #}
    function preventMutantCreeperKamikazeDeath(event as ExplosionEvent, x as CallbackInfo) as void {
        var explosion as Explosion = event.getExplosion();
        var exploder = explosion.getExplosivePlacedBy();
        if (exploder instanceof MutantCreeperEntity) {
            x.cancel();
        }
    }
}
