//Remaps the paraylsis chance attribute in Hyxcate to cause EBWizardry's Paralyze instead of Hyxcate's
//Hyxcate's paralyze is kinda BS, so that's why I changed this.

#loader mixin

import native.net.minecraft.potion.Potion;

#mixin Mixin
#    {
#        targets: "de.ellpeck.nyx.event.NyxEvents"
#    }
zenClass MixinNyxEvents {

    #mixin Static
    #mixin ModifyArg
    #    {
    #        method: "onDamageEvent(Lnet/minecraftforge/event/entity/living/LivingDamageEvent;)V",
    #        at: {
    #            value: "INVOKE",
    #            target: "Lnet/minecraft/potion/PotionEffect;<init>(Lnet/minecraft/potion/Potion;II)V",
    #            ordinal: 0
    #        },
    #        index: 0
    #    }
    function replaceParalysisPotion(potion as Potion) as Potion {
        val replacement = Potion.getPotionFromResourceLocation("ebwizardry:paralysis");

        return replacement == null ? potion : replacement;
    }

    #mixin Static
    #mixin ModifyArg
    #    {
    #        method: "onDamageEvent(Lnet/minecraftforge/event/entity/living/LivingDamageEvent;)V",
    #        at: {
    #            value: "INVOKE",
    #            target: "Lnet/minecraft/potion/PotionEffect;<init>(Lnet/minecraft/potion/Potion;II)V",
    #            ordinal: 0
    #        },
    #        index: 1
    #    }
    function reduceParalysisDuration(duration as int) as int {
        return 50;
    }
}
