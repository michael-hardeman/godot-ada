--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.ResourceFormatLoader;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of ResourceFormatLoader.
package Godot.Virtuals.ResourceFormatLoader is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.StringName)
          return Boolean;
   procedure Recognize_Path (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.StringName)
          return Boolean;
   procedure Handles_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString;
   procedure Get_Resource_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString;
   procedure Get_Resource_Script_Class (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Long_Long_Integer;
   procedure Get_Resource_Uid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self      : in out Extended;
           Path      : Godot.GString;
           Add_Types : Boolean)
          return Godot.PackedStringArray;
   procedure Get_Dependencies (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           Renames_Value : Godot.Dictionary)
          return Godot.Global_Scope.Error;
   procedure Rename_Dependencies (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean;
   procedure Exists (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray;
   procedure Get_Classes_Used (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Callback :
        access function
          (Self            : in out Extended;
           Path            : Godot.GString;
           Original_Path   : Godot.GString;
           Use_Sub_Threads : Boolean;
           Cache_Mode      : Integer)
          return Godot.Variant;
   procedure Load (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.ResourceFormatLoader;
