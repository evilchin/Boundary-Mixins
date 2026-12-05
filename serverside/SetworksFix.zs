//Turns a logging option in SetWorks off, as it starts early or something and freaks zenutils out.

#loader mixin

import mixin.CallbackInfo;

#mixin Mixin
#{
#    targets: "com.mahghuuuls.setworks.compat.crafttweaker.CraftTweakerBridge"
#}
zenClass MixinSetworksCraftTweakerBridge {

    #mixin Static
    #mixin Inject
    #{
#        method: "installRecorder",
#        at: {
#            value: "HEAD"
#        },
#        cancellable: true
#    }
    function skipInstallRecorder(ci as CallbackInfo) as void {
        ci.cancel();
    }
}
