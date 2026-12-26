--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AnimationNode.
package Godot.Virtuals.AnimationNode is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary;
   procedure Get_Child_Nodes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Parameter_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class;
   procedure Get_Child_By_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant;
   procedure Get_Parameter_Default_Value (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean;
   procedure Is_Parameter_Read_Only (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float;
   procedure Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Caption (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Filter (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AnimationNode;
