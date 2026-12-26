--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNodeExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AnimationNodeExtension.
package Godot.Virtuals.AnimationNodeExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AnimationNodeExtension.AnimationNodeExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Playback_Info : Godot.PackedFloat64Array;
           Test_Only     : Boolean)
          return Godot.PackedFloat32Array;
   procedure Process_Animation_Node (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AnimationNodeExtension;
