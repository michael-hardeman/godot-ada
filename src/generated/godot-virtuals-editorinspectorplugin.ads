--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorInspectorPlugin;
with Godot.Global_Scope;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorInspectorPlugin.
package Godot.Virtuals.EditorInspectorPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorInspectorPlugin.EditorInspectorPlugin with private;
      Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean;
   procedure Can_Handle (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorInspectorPlugin.EditorInspectorPlugin with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class);
   procedure Parse_Begin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorInspectorPlugin.EditorInspectorPlugin with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Category     : Godot.GString);
   procedure Parse_Category (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorInspectorPlugin.EditorInspectorPlugin with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Group        : Godot.GString);
   procedure Parse_Group (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorInspectorPlugin.EditorInspectorPlugin with private;
      Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Type_Value   : Godot.Variant_Type;
           Name         : Godot.GString;
           Hint_Type    : Godot.Global_Scope.PropertyHint;
           Hint_String  : Godot.GString;
           Usage_Flags  : Godot.Global_Scope.PropertyUsageFlags;
           Wide         : Boolean)
          return Boolean;
   procedure Parse_Property (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorInspectorPlugin.EditorInspectorPlugin with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class);
   procedure Parse_End (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorInspectorPlugin;
