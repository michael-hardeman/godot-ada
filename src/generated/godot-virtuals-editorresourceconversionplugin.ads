--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorResourceConversionPlugin;
with Godot.Resource;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorResourceConversionPlugin.
package Godot.Virtuals.EditorResourceConversionPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Converts_To (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Boolean;
   procedure Handles (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Godot.Resource.Resource'Class;
   procedure Convert (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorResourceConversionPlugin;
