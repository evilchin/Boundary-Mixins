#loader mixin

import native.net.minecraft.world.Explosion;
import native.net.minecraftforge.event.world.ExplosionEvent;
import native.chumbanotz.mutantbeasts.entity.mutant.MutantCreeperEntity;
import mixin.CallbackInfo;

#mixin Mixin
#{targets:"com.fantasticsource.dynamicstealth.DynamicStealth"}
zenClass MixinDynamicStealth {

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