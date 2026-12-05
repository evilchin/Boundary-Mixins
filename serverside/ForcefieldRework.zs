//Changes to forcefield spell from EBWizardry (by Electroblob77) to instead put fear on mobs instead of pushing them around and stuff.
//I like this version better because pushing mobs around can cause issues to say the least...
//And it functions like the most based destiny super! It's Saint 14 Ward of Dawn! Gotta make some more improvements though.

#loader mixin

import native.electroblob.wizardry.entity.construct.EntityForcefield;
import native.net.minecraft.entity.Entity;
import native.net.minecraft.entity.EntityLiving;
import native.net.minecraft.potion.PotionEffect;
import native.electroblob.wizardry.registry.WizardryPotions;
import mixin.Operation;

#mixin Mixin
    #{
    #    targets: "electroblob.wizardry.entity.construct.EntityForcefield"
    #}
zenClass MixinForcefield {

    #mixin WrapOperation
        #{
        #    method: "func_70071_h_()V",
        #    at: {
        #        value: "INVOKE",
        #        target: "Lelectroblob/wizardry/entity/construct/EntityForcefield;isValidTarget(Lnet/minecraft/entity/Entity;)Z"
        #    }
        #}
    function replaceRepulsion(field as EntityForcefield, target as Entity, original as Operation) as bool {

    val valid = original.call(field, target) as bool;

    if (!valid) return false;

    if (target instanceof EntityLiving) {
        val mob = target as EntityLiving;

        if (field.contains(mob)) {
            val fear = mob.getActivePotionEffect(WizardryPotions.fear);

            if (fear == null || fear.getDuration() <= 10) {
                mob.addPotionEffect(PotionEffect(WizardryPotions.fear, 100, 0, false, false));
            }
        }

        // Never allow the Forcefield to process mobs for repulsion.
        return false;
    }

    return true;
	}
}
