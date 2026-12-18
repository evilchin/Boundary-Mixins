//Words can not describe how terrible this was to create.
//Optional patch for botania 3D armor models to work with mo' bends.
//You can safely remove Mo' Bends and keep this script.


#modloaded mobends
#loader mixin
#sideonly client

import mixin.CallbackInfo;
import native.goblinbob.mobends.core.client.model.IModelPart;
import native.net.minecraft.client.model.ModelRenderer;
import native.net.minecraft.inventory.EntityEquipmentSlot;
import native.vazkii.botania.client.model.armor.ModelArmorElementium;
import native.vazkii.botania.client.model.armor.ModelArmorManasteel;
import native.vazkii.botania.client.model.armor.ModelArmorManaweave;
import native.vazkii.botania.client.model.armor.ModelArmorTerrasteel;

#mixin Mixin
#{
#    targets:"vazkii.botania.client.model.armor.ModelArmorManasteel"
#}
zenClass MixinManasteelModelFix {
    #mixin Inject
    #{
    #    method: "<init>(Lnet/minecraft/inventory/EntityEquipmentSlot;)V",
    #    at: {
    #        value: "RETURN"
    #    }
    #}
    function initializeBipedParts(slot as EntityEquipmentSlot, ci as CallbackInfo) as void {
        this0.bipedHead = this0.helmAnchor;
        this0.bipedBody = this0.bodyAnchor;
        this0.bipedRightArm = this0.armRAnchor;
        this0.bipedLeftArm = this0.armLAnchor;
        if (slot == EntityEquipmentSlot.LEGS) {
            this0.bipedBody = this0.pantsAnchor;
            this0.bipedRightLeg = this0.legR;
            this0.bipedLeftLeg = this0.legL;
        } else {
            this0.bipedRightLeg = this0.bootR;
            this0.bipedLeftLeg = this0.bootL;
        }
        this0.armLAnchor.mirror = this0.armL.mirror;
        this0.armRAnchor.mirror = this0.armR.mirror;
        this0.armLAnchor.cubeList.addAll(this0.armL.cubeList);
        this0.armL.cubeList.clear();
        this0.armRAnchor.cubeList.addAll(this0.armR.cubeList);
        this0.armR.cubeList.clear();
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManasteel;field_78116_c:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveHead(model as ModelArmorManasteel, part as ModelRenderer) as void {
        if (!(model.bipedHead instanceof IModelPart)) model.bipedHead = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManasteel;field_78115_e:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181,
    #        ordinal: 0
    #    }
    #}
    function preserveBody(model as ModelArmorManasteel, part as ModelRenderer) as void {
        if (!(model.bipedBody instanceof IModelPart)) model.bipedBody = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManasteel;field_78115_e:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181,
    #        ordinal: 1
    #    }
    #}
    function preservePantsBody(model as ModelArmorManasteel, part as ModelRenderer) as void {
        if (!(model.bipedBody instanceof IModelPart)) model.bipedBody = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManasteel;field_178723_h:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightArm(model as ModelArmorManasteel, part as ModelRenderer) as void {
        if (!(model.bipedRightArm instanceof IModelPart)) model.bipedRightArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManasteel;field_178724_i:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftArm(model as ModelArmorManasteel, part as ModelRenderer) as void {
        if (!(model.bipedLeftArm instanceof IModelPart)) model.bipedLeftArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManasteel;field_178721_j:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightLeg(model as ModelArmorManasteel, part as ModelRenderer) as void {
        if (!(model.bipedRightLeg instanceof IModelPart)) model.bipedRightLeg = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManasteel;field_178722_k:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftLeg(model as ModelArmorManasteel, part as ModelRenderer) as void {
        if (!(model.bipedLeftLeg instanceof IModelPart)) model.bipedLeftLeg = part;
    }
}

#mixin Mixin
#{
#    targets:"vazkii.botania.client.model.armor.ModelArmorElementium"
#}
zenClass MixinElementiumModelFix {
    #mixin Inject
    #{
    #    method: "<init>(Lnet/minecraft/inventory/EntityEquipmentSlot;)V",
    #    at: {
    #        value: "RETURN"
    #    }
    #}
    function initializeBipedParts(slot as EntityEquipmentSlot, ci as CallbackInfo) as void {
        this0.bipedHead = this0.helmAnchor;
        this0.bipedBody = this0.bodyAnchor;
        this0.bipedRightArm = this0.armRAnchor;
        this0.bipedLeftArm = this0.armLAnchor;
        if (slot == EntityEquipmentSlot.LEGS) {
            this0.bipedBody = this0.pantsAnchor;
            this0.bipedRightLeg = this0.legR;
            this0.bipedLeftLeg = this0.legL;
        } else {
            this0.bipedRightLeg = this0.bootR;
            this0.bipedLeftLeg = this0.bootL;
        }
        this0.armLAnchor.mirror = this0.armL.mirror;
        this0.armRAnchor.mirror = this0.armR.mirror;
        this0.armLAnchor.cubeList.addAll(this0.armL.cubeList);
        this0.armL.cubeList.clear();
        this0.armRAnchor.cubeList.addAll(this0.armR.cubeList);
        this0.armR.cubeList.clear();
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorElementium;field_78116_c:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveHead(model as ModelArmorElementium, part as ModelRenderer) as void {
        if (!(model.bipedHead instanceof IModelPart)) model.bipedHead = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorElementium;field_78115_e:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181,
    #        ordinal: 0
    #    }
    #}
    function preserveBody(model as ModelArmorElementium, part as ModelRenderer) as void {
        if (!(model.bipedBody instanceof IModelPart)) model.bipedBody = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorElementium;field_78115_e:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181,
    #        ordinal: 1
    #    }
    #}
    function preservePantsBody(model as ModelArmorElementium, part as ModelRenderer) as void {
        if (!(model.bipedBody instanceof IModelPart)) model.bipedBody = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorElementium;field_178723_h:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightArm(model as ModelArmorElementium, part as ModelRenderer) as void {
        if (!(model.bipedRightArm instanceof IModelPart)) model.bipedRightArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorElementium;field_178724_i:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftArm(model as ModelArmorElementium, part as ModelRenderer) as void {
        if (!(model.bipedLeftArm instanceof IModelPart)) model.bipedLeftArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorElementium;field_178721_j:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightLeg(model as ModelArmorElementium, part as ModelRenderer) as void {
        if (!(model.bipedRightLeg instanceof IModelPart)) model.bipedRightLeg = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorElementium;field_178722_k:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftLeg(model as ModelArmorElementium, part as ModelRenderer) as void {
        if (!(model.bipedLeftLeg instanceof IModelPart)) model.bipedLeftLeg = part;
    }
}

#mixin Mixin
#{
#    targets:"vazkii.botania.client.model.armor.ModelArmorTerrasteel"
#}
zenClass MixinTerrasteelModelFix {
    #mixin Inject
    #{
    #    method: "<init>(Lnet/minecraft/inventory/EntityEquipmentSlot;)V",
    #    at: {
    #        value: "RETURN"
    #    }
    #}
    function initializeBipedParts(slot as EntityEquipmentSlot, ci as CallbackInfo) as void {
        this0.bipedHead = this0.helmAnchor;
        this0.bipedBody = this0.bodyAnchor;
        this0.bipedRightArm = this0.armRAnchor;
        this0.bipedLeftArm = this0.armLAnchor;
        if (slot == EntityEquipmentSlot.LEGS) {
            this0.bipedBody = this0.pantsAnchor;
            this0.bipedRightLeg = this0.legR;
            this0.bipedLeftLeg = this0.legL;
        } else {
            this0.bipedRightLeg = this0.bootR;
            this0.bipedLeftLeg = this0.bootL;
        }
        this0.armLAnchor.mirror = this0.armL.mirror;
        this0.armRAnchor.mirror = this0.armR.mirror;
        this0.armLAnchor.cubeList.addAll(this0.armL.cubeList);
        this0.armL.cubeList.clear();
        this0.armRAnchor.cubeList.addAll(this0.armR.cubeList);
        this0.armR.cubeList.clear();
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorTerrasteel;field_78116_c:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveHead(model as ModelArmorTerrasteel, part as ModelRenderer) as void {
        if (!(model.bipedHead instanceof IModelPart)) model.bipedHead = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorTerrasteel;field_78115_e:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181,
    #        ordinal: 0
    #    }
    #}
    function preserveBody(model as ModelArmorTerrasteel, part as ModelRenderer) as void {
        if (!(model.bipedBody instanceof IModelPart)) model.bipedBody = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorTerrasteel;field_78115_e:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181,
    #        ordinal: 1
    #    }
    #}
    function preservePantsBody(model as ModelArmorTerrasteel, part as ModelRenderer) as void {
        if (!(model.bipedBody instanceof IModelPart)) model.bipedBody = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorTerrasteel;field_178723_h:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightArm(model as ModelArmorTerrasteel, part as ModelRenderer) as void {
        if (!(model.bipedRightArm instanceof IModelPart)) model.bipedRightArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorTerrasteel;field_178724_i:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftArm(model as ModelArmorTerrasteel, part as ModelRenderer) as void {
        if (!(model.bipedLeftArm instanceof IModelPart)) model.bipedLeftArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorTerrasteel;field_178721_j:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightLeg(model as ModelArmorTerrasteel, part as ModelRenderer) as void {
        if (!(model.bipedRightLeg instanceof IModelPart)) model.bipedRightLeg = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorTerrasteel;field_178722_k:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftLeg(model as ModelArmorTerrasteel, part as ModelRenderer) as void {
        if (!(model.bipedLeftLeg instanceof IModelPart)) model.bipedLeftLeg = part;
    }
}

#mixin Mixin
#{
#    targets:"vazkii.botania.client.model.armor.ModelArmorManaweave"
#}
zenClass MixinManaweaveModelFix {
    #mixin Inject
    #{
    #    method: "<init>(Lnet/minecraft/inventory/EntityEquipmentSlot;)V",
    #    at: {
    #        value: "RETURN"
    #    }
    #}
    function initializeBipedParts(slot as EntityEquipmentSlot, ci as CallbackInfo) as void {
        this0.bipedHead = this0.helmAnchor;
        this0.bipedBody = this0.bodyAnchor;
        this0.bipedRightArm = this0.armRAnchor;
        this0.bipedLeftArm = this0.armLAnchor;
        if (slot == EntityEquipmentSlot.LEGS) {
            this0.bipedRightLeg = this0.legR;
            this0.bipedLeftLeg = this0.legL;
        } else {
            this0.bipedRightLeg = this0.bootR;
            this0.bipedLeftLeg = this0.bootL;
        }
        this0.armLAnchor.mirror = this0.armL.mirror;
        this0.armRAnchor.mirror = this0.armR.mirror;
        this0.armLAnchor.cubeList.addAll(this0.armL.cubeList);
        this0.armL.cubeList.clear();
        this0.armRAnchor.cubeList.addAll(this0.armR.cubeList);
        this0.armR.cubeList.clear();
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManaweave;field_78116_c:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveHead(model as ModelArmorManaweave, part as ModelRenderer) as void {
        if (!(model.bipedHead instanceof IModelPart)) model.bipedHead = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManaweave;field_78115_e:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveBody(model as ModelArmorManaweave, part as ModelRenderer) as void {
        if (!(model.bipedBody instanceof IModelPart)) model.bipedBody = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManaweave;field_178723_h:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightArm(model as ModelArmorManaweave, part as ModelRenderer) as void {
        if (!(model.bipedRightArm instanceof IModelPart)) model.bipedRightArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManaweave;field_178724_i:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftArm(model as ModelArmorManaweave, part as ModelRenderer) as void {
        if (!(model.bipedLeftArm instanceof IModelPart)) model.bipedLeftArm = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManaweave;field_178721_j:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveRightLeg(model as ModelArmorManaweave, part as ModelRenderer) as void {
        if (!(model.bipedRightLeg instanceof IModelPart)) model.bipedRightLeg = part;
    }

    #mixin Static
    #mixin Redirect
    #{
    #    method: "func_78088_a(Lnet/minecraft/entity/Entity;FFFFFF)V",
    #    at: {
    #        value: "FIELD",
    #        target: "Lvazkii/botania/client/model/armor/ModelArmorManaweave;field_178722_k:Lnet/minecraft/client/model/ModelRenderer;",
    #        opcode: 181
    #    }
    #}
    function preserveLeftLeg(model as ModelArmorManaweave, part as ModelRenderer) as void {
        if (!(model.bipedLeftLeg instanceof IModelPart)) model.bipedLeftLeg = part;
    }
}