--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.ResourceFormatSaver;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of ResourceFormatSaver.
package Godot.Virtuals.ResourceFormatSaver is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.ResourceFormatSaver.ResourceFormatSaver with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString;
           Flags          : Interfaces.Unsigned_32)
          return Godot.Global_Scope.Error;
   procedure Save (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatSaver.ResourceFormatSaver with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString;
           Uid  : Long_Long_Integer)
          return Godot.Global_Scope.Error;
   procedure Set_Uid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatSaver.ResourceFormatSaver with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Boolean;
   procedure Recognize (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatSaver.ResourceFormatSaver with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Godot.PackedStringArray;
   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ResourceFormatSaver.ResourceFormatSaver with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString)
          return Boolean;
   procedure Recognize_Path (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.ResourceFormatSaver;
