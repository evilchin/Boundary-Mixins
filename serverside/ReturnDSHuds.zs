//Compat for Dynamic Surroundings HUDs (by OreCruncher) and Dynamic Stealth (by Laike Endaril). 
//Dynamic stealth's custom crosshair replaces the regular crosshair, which doesn't let the clock and compass hud work with DSHuds.
//We do a little trickery and trolling to bring it back ;)


#loader mixin

import native.net.minecraftforge.client.event.RenderGameOverlayEvent;
import native.net.minecraftforge.client.event.RenderGameOverlayEvent.ElementType;
import mixin.Operation;

#mixin Mixin
#{targets:"org.orecruncher.dshuds.hud.CompassHUD"}
zenClass MixinReturnDSHuds {
    #mixin Static
    #mixin WrapOperation
    #{
    #    method: "doRender",
    #    at: {
    #        value: "INVOKE",
    #        target: "Lnet/minecraftforge/client/event/RenderGameOverlayEvent$Pre;getType()Lnet/minecraftforge/client/event/RenderGameOverlayEvent$ElementType;"
    #    }
    #}
    function allowHotbarRender(event as RenderGameOverlayEvent.Pre, original as Operation) as ElementType {
        var element as ElementType = original.call(event) as ElementType;
        if (element == ElementType.HOTBAR) {
            return ElementType.CROSSHAIRS;
        }
        return element;
    }
}
