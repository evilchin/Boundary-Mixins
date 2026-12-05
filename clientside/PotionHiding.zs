//Hides potion effects that don't give off particles from the StatusWorks effect hud (by Mahghuuuls).
//If you don't do this then set bonus potion effects will always be there.

#loader mixin
#sideonly client

import native.net.minecraft.potion.PotionEffect;
import mixin.Operation;

#mixin Mixin
#{
#    targets: "com.mahghuuuls.statusworks.client.PotionEntries"
#}
zenClass MixinStatusWorksPotionEntries {

    // Treat ambient effects as if they have no visible particles.
    #mixin WrapOperation
    #{
    #    method: "shown",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lnet/minecraft/potion/PotionEffect;func_188418_e()Z"
    #    }
    #}
    function hideAmbientEffects(
        effect as PotionEffect,
        operation as Operation
    ) as bool {
        return effect.doesShowParticles() && !effect.getIsAmbient();
    }

    // Prevent the inventory-hidden setting from overriding the particle filter.
    #mixin ModifyArg
    #{
    #    method: "shown",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lcom/mahghuuuls/statusworks/client/PotionRules;shown(ZZZZ)Z"
    #    },
    #    index: 3
    #}
    function disableInventoryEffectOverride(
        inventoryListHidden as bool
    ) as bool {
        return false;
    }
}
