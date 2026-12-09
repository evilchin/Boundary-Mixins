//Replaces Menhir's repair message, and disables GetItemAbility chat feedback.
//Made this script for a custom menhir birthsign, as it threw sus chat messages.


#loader mixin

import native.net.minecraft.entity.player.EntityPlayer;
import native.net.minecraft.item.ItemStack;
import mixin.CallbackInfo;

#mixin Mixin
#{
#    targets: "com.windanesz.menhir.ability.minercaft.RepairItemAbility"
#}
zenClass MixinRepairItemAbility {
    #mixin Static
    #mixin ModifyArg
    #{
    #    method: "repairItem(Lnet/minecraft/entity/player/EntityPlayer;Lnet/minecraft/item/ItemStack;Lnet/minecraft/util/EnumHand;)Z",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lnet/minecraft/util/text/TextComponentString;<init>(Ljava/lang/String;)V"
    #    },
    #    index: 0
    #}
    function changeRepairMessage(message as string) as string {
        val delimiterIndex = message.indexOf(" durability to ");
        if (delimiterIndex < 0) return message;
        val itemName = message.substring(delimiterIndex + 15, message.length() - 1);
        return "You repaired your " + itemName + "!";
    }
}

#mixin Mixin
#{
#    targets: "com.windanesz.menhir.ability.minercaft.GetItemAbility"
#}
zenClass MixinGetItemAbility {
    #mixin Static
    #mixin Inject
    #{
    #    method: "sendNoItemConfiguredMessage(Lnet/minecraft/entity/player/EntityPlayer;)V",
    #    at: { value: "HEAD" },
    #    cancellable: true
    #}
    function suppressNoItemConfiguredMessage(player as EntityPlayer, ci as CallbackInfo) as void {
        ci.cancel();
    }
    #mixin Static
    #mixin Inject
    #{
    #    method: "sendItemNotFoundMessage(Lnet/minecraft/entity/player/EntityPlayer;Ljava/lang/String;)V",
    #    at: { value: "HEAD" },
    #    cancellable: true
    #}
    function suppressItemNotFoundMessage(player as EntityPlayer, itemId as string, ci as CallbackInfo) as void {
        ci.cancel();
    }
    #mixin Static
    #mixin Inject
    #{
    #    method: "sendItemGivenMessage(Lnet/minecraft/entity/player/EntityPlayer;Lnet/minecraft/item/ItemStack;)V",
    #    at: { value: "HEAD" },
    #    cancellable: true
    #}
    function suppressItemGivenMessage(player as EntityPlayer, itemStack as ItemStack, ci as CallbackInfo) as void {
        ci.cancel();
    }
}