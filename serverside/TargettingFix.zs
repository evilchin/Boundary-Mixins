//Another Dynamic Stealth fix. Prevents mobs from targetting players when they have certain effects that should mess up their AI.
//Super easy to add more effects if you want more from other mobs.

#loader mixin

import native.net.minecraft.entity.Entity;
import native.net.minecraft.entity.EntityLiving;
import native.net.minecraft.entity.EntityLivingBase;
import native.net.minecraft.entity.IEntityOwnable;
import native.net.minecraft.entity.player.EntityPlayer;
import native.net.minecraft.potion.Potion;
import native.com.fantasticsource.dynamicstealth.server.senses.sight.Sight;
import mixin.CallbackInfoReturnable;

#mixin Mixin
#{
#    targets: "com.fantasticsource.dynamicstealth.server.ai.edited.AITargetEdit"
#}
zenClass MixinAITargetEdit {
    #mixin Static
    #mixin Inject
    #{
        #method: "isSuitableTarget(Lnet/minecraft/entity/EntityLiving;Lnet/minecraft/entity/EntityLivingBase;)Z",
        #at: { value: "HEAD" },
        #cancellable: true
    #}
    function allowPotionControlledTargeting(attacker as EntityLiving, target as EntityLivingBase, cir as CallbackInfoReturnable) as void {
        val mindTrick = Potion.getPotionFromResourceLocation("ebwizardry:mind_trick");
        val mindControl = Potion.getPotionFromResourceLocation("ebwizardry:mind_control");
        val fear = Potion.getPotionFromResourceLocation("ebwizardry:fear");

		val blacklist = (mindTrick != null && attacker.isPotionActive(mindTrick))
			|| (mindControl != null && attacker.isPotionActive(mindControl))
			|| (fear != null && attacker.isPotionActive(fear));
			
		if (!blacklist) return;

        // Never allow these mobs to target players.
        if (target instanceof EntityPlayer) {
            cir.setReturnValue(false);
            return;
        }

        // Reproduce the original checks, intentionally omitting
        // the EntityThreatData.isPassive(attacker) rejection.
        if (target == null
            || target == attacker
            || !target.isEntityAlive()
            || !attacker.canAttackClass(target.getClass())
            || attacker.isOnSameTeam(target)) {
            cir.setReturnValue(false);
            return;
        }

        if (attacker instanceof IEntityOwnable) {
            val owner as Entity = (attacker as IEntityOwnable).getOwner();

            if (owner != null) {
                if (target == owner) {
                    cir.setReturnValue(false);
                    return;
                }

                if (target instanceof IEntityOwnable
                    && owner == (target as IEntityOwnable).getOwner()) {
                    cir.setReturnValue(false);
                    return;
                }
            }
        }

        cir.setReturnValue(Sight.canSee(attacker, target, true));
    }
}
