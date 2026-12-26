--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Animation;
with Godot.AnimationMixer;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AnimationMixer.
package Godot.Virtuals.AnimationMixer is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AnimationMixer.AnimationMixer with private;
      Callback :
        access function
          (Self            : in out Extended;
           Animation_Value : Godot.Animation.Animation'Class;
           Track           : Integer;
           Value           : Godot.Variant;
           Object_Id       : Interfaces.Unsigned_64;
           Object_Sub_Idx  : Integer)
          return Godot.Variant;
   procedure Post_Process_Key_Value (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AnimationMixer;
