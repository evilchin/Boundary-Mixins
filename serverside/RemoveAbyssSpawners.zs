//Removes all the random AC mobs being registered as valid mobs for regular dungeon spawners.


#loader mixin

import mixin.CallbackInfo;

#mixin Mixin
#{
#    targets:"com.shinoow.abyssalcraft.init.MiscHandler"
#}
zenClass MixinRemoveAbyssSpawners {
    #mixin Inject
    #{
    #    method: "addDungeonHooks()V",
    #    at: {
    #        value: "HEAD"
    #    },
    #    cancellable: true
    #}
    function disableDungeonMobRegistration(ci as CallbackInfo) as void {
        ci.cancel();
    }
}