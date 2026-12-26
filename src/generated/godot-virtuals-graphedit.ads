--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GraphEdit;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of GraphEdit.
package Godot.Virtuals.GraphEdit is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.GraphEdit.GraphEdit with private;
      Callback :
        access function
          (Self           : in out Extended;
           In_Node        : Godot.Object.Object'Class;
           In_Port        : Integer;
           Mouse_Position : Godot.Vector2)
          return Boolean;
   procedure Is_In_Input_Hotzone (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GraphEdit.GraphEdit with private;
      Callback :
        access function
          (Self           : in out Extended;
           In_Node        : Godot.Object.Object'Class;
           In_Port        : Integer;
           Mouse_Position : Godot.Vector2)
          return Boolean;
   procedure Is_In_Output_Hotzone (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GraphEdit.GraphEdit with private;
      Callback :
        access function
          (Self          : in out Extended;
           From_Position : Godot.Vector2;
           To_Position   : Godot.Vector2)
          return Godot.PackedVector2Array;
   procedure Get_Connection_Line (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GraphEdit.GraphEdit with private;
      Callback :
        access function
          (Self      : in out Extended;
           From_Node : Godot.StringName;
           From_Port : Integer;
           To_Node   : Godot.StringName;
           To_Port   : Integer)
          return Boolean;
   procedure Is_Node_Hover_Valid (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.GraphEdit;
