//Removes the bookmark button (in the bottom left corner) for JEI in your inventory. That's it lol.


#loader mixin
#sideonly client

import native.mezz.jei.gui.elements.GuiIconToggleButton;
import native.net.minecraft.client.Minecraft;
import mixin.Operation;

#mixin Mixin
#{
#    targets: "mezz.jei.gui.overlay.bookmarks.BookmarkOverlay"
#}
zenClass MixinBookmarkOverlay {

    #mixin WrapOperation
    #{
    #    method: "drawScreen",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lmezz/jei/gui/elements/GuiIconToggleButton;draw(Lnet/minecraft/client/Minecraft;IIF)V"
    #    }
    #}

    function hideBookmarkButton(
        button as GuiIconToggleButton,
        minecraft as Minecraft,
        mouseX as int,
        mouseY as int,
        partialTicks as float,
        operation as Operation
    ) as void {
    }

    #mixin WrapOperation
    #{
    #    method: "drawTooltips",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lmezz/jei/gui/elements/GuiIconToggleButton;drawTooltips(Lnet/minecraft/client/Minecraft;II)V"
    #    }
    #}

    function hideBookmarkTooltip(
        button as GuiIconToggleButton,
        minecraft as Minecraft,
        mouseX as int,
        mouseY as int,
        operation as Operation
    ) as void {
    }

    #mixin WrapOperation
    #{
    #    method: "handleMouseClicked",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lmezz/jei/gui/elements/GuiIconToggleButton;isMouseOver(II)Z"
    #    }
    #}

    function disableBookmarkHitbox(
        button as GuiIconToggleButton,
        mouseX as int,
        mouseY as int,
        operation as Operation
    ) as bool {
        return false;
    }
}
