//Fix for Just Another Food System. Normally causes health to regen at 5% a secoond every tick (so 0.25% a tick).
//This looks really weird on the hud. So I've changed it so it's staggered to heal the config'ed amount (default 5%)
//every second or 20 ticks accumulated instead. It looks way better this way for players.

#loader mixin

import native.net.minecraft.entity.player.EntityPlayerMP;
import mixin.Operation;
import mixin.CallbackInfo;

#mixin Mixin
#    {
#        targets: "com.mahghuuuls.jafs.gameplay.RecoveryService"
#    }
zenClass MixinJAFSRecovery {

    #mixin WrapOperation
    #    {
    #        method: "tick(Lnet/minecraft/entity/player/EntityPlayerMP;)V",
    #        at: {
    #            value: "INVOKE",
    #            target: "Lnet/minecraft/entity/player/EntityPlayerMP;func_70691_i(F)V"
    #        }
    #    }
    function batchRecovery(player as EntityPlayerMP, amount as float, original as Operation) as void {

        val data = player.getEntityData();

        val pending = data.getFloat("jafs_recovery_pending") + amount;
        val ticks = data.getInteger("jafs_recovery_ticks") + 1;

        if (ticks >= 20) {
            original.call(player, pending);

            data.setFloat("jafs_recovery_pending", 0.0F);
            data.setInteger("jafs_recovery_ticks", 0);
        } 
        else {
            data.setFloat("jafs_recovery_pending", pending);
            data.setInteger("jafs_recovery_ticks", ticks);
        }
    }

    #mixin Inject
    #    {
    #        method: "onDamage(Lnet/minecraft/entity/player/EntityPlayerMP;F)V",
    #        at: {
    #            value: "HEAD"
    #        }
    #    }
    function resetRecoveryBatch(player as EntityPlayerMP, amount as float, ci as CallbackInfo) as void {
        val data = player.getEntityData();

        data.setFloat("jafs_recovery_pending", 0.0F);
        data.setInteger("jafs_recovery_ticks", 0);
    }
}
