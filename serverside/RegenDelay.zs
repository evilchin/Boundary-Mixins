//Replaces the inhibited check within JAFS with the injured effect from champions.
//I don't like inhibited doing this normally, as I use the mod Combat Inhibited.
//Combat Inhibited makes bosses apply inhibit when you're near them so you cant cheese them.
//So you'll never regen in boss fights without this mixin. Super niche problem I know.


#loader mixin

import mixin.CallbackInfoReturnable;
import native.net.minecraft.potion.Potion;

#mixin Mixin
#{
#     targets:"com.mahghuuuls.jafs.compat.inhibited.InhibitedRecoveryGate"
#}
zenClass MixinRegenDelay {
    #mixin Static
    #mixin Inject
    #{
    #     method: "lookup()Lnet/minecraft/potion/Potion;",
    #     at: {
    #         value: "RETURN"
    #     },
    #     cancellable: true
    #}
    function replaceInhibited(ci as CallbackInfoReturnable) as void {
        ci.setReturnValue(Potion.getPotionFromResourceLocation("champions:injured"));
    }
}