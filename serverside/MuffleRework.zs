//Cool Compat with Dynamic Stealth and EBWizardry. Makes muffle make you 50% harder to see (doesn't really do anything before this).
//There is a noise reduction attribute, but it doesn't seem to do much or work. So this is the next best step!

#loader mixin

import native.net.minecraft.potion.Potion;
import native.net.minecraftforge.registries.IForgeRegistry;
import native.com.fantasticsource.dynamicstealth.server.Attributes;
import mixin.CallbackInfo;

#mixin Mixin
#{
#    targets: "electroblob.wizardry.registry.WizardryPotions"
#}
zenClass MixinWizardryMuffle {
    #mixin Static
    #mixin Inject
    #{
    #    method: "registerPotion(Lnet/minecraftforge/registries/IForgeRegistry;Ljava/lang/String;Lnet/minecraft/potion/Potion;)V",
    #    at: { value: "RETURN" }
    #}
    function addMuffleNoiseReduction(registry as IForgeRegistry, name as string, potion as Potion, ci as CallbackInfo) as void {
        if (name != "muffle") return;

        potion.registerPotionAttributeModifier(
            Attributes.VISIBILITY_REDUCTION,
            "d1e6f3b2-7a41-4c85-9e12-6b3f8a2d501c",
            0.5,
            1
        );
    }
}

//mistcloak
