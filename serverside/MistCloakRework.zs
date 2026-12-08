//Cool Compat with Dynamic Stealth and TFSpellpack. Makes mist cloak make you 100% harder to see (doesn't really do anything before this).
//Yes this is a just a stolen idea. Get mad, it's my idea originally anyways!


#loader mixin

import native.net.minecraft.potion.Potion;
import native.net.minecraftforge.registries.IForgeRegistry;
import native.com.fantasticsource.dynamicstealth.server.Attributes;
import mixin.CallbackInfo;

#mixin Mixin
#{
#    targets: "electroblob.tfspellpack.registry.TFSPPotions"
#}
zenClass MixinMistCloakRework {
	#mixin Static
    #mixin Inject
    #{
    #    method: "registerPotion(Lnet/minecraftforge/registries/IForgeRegistry;Ljava/lang/String;Lnet/minecraft/potion/Potion;)V",
    #    at: { value: "RETURN" }
    #}
    function addMistCloakVisibilityReduction(registry as IForgeRegistry, name as string, potion as Potion, ci as CallbackInfo) as void {
        if (name != "mist_cloak") return;
		potion.registerPotionAttributeModifier(
            Attributes.VISIBILITY_REDUCTION,
            "f2c7a91e-8d34-4b65-a120-9e7d3c6f501d",
            1.0,
            1
        );
    }
}