//Fixes Brume (by WinDanesz) so that fog can get denser in biomes without rain during storms.
//We do this by turning the can precipitate check off for rain and thunder checks.
//Also makes it so those biomes can now have effects tied to the newly gained fog,
//by turning the can precipitate check off in effect application logic.


#modloaded brume
#loader mixin

#mixin Mixin
#{
#   targets: "com.windanesz.brume.client.FogGrid"
#}
zenClass MixinFogExpansion {
    #mixin ModifyExpressionValue
    #{
    #   method: "update",
    #   at: {
    #       value: "FIELD",
    #       target: "Lcom/windanesz/brume/client/FogGrid;profileDryDensity:[F"
    #   }
    #}
    function useWeatherDensity(original as float[]) as float[] {
        return this0.profileDensity;
    }
}

#mixin Mixin
#{
#   targets: "com.windanesz.brume.fog.FogEffects"
#}
zenClass MixinEffectExpansion {
    #mixin ModifyExpressionValue
    #{
    #   method: "affect",
    #   at: {
    #       value: "INVOKE",
    #       target: "Lnet/minecraft/world/biome/Biome;func_76738_d()Z"
    #   }
    #}
    #mixin Static
    function allowStormEffects(original as bool) as bool {
        return true;
    }
}
