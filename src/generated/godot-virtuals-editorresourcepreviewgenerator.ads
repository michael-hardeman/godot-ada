--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorResourcePreviewGenerator;
with Godot.Resource;
with Godot.Texture2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorResourcePreviewGenerator.
package Godot.Virtuals.EditorResourcePreviewGenerator is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator with private;
      Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean;
   procedure Handles (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Size           : Godot.Vector2i;
           Metadata       : Godot.Dictionary)
          return Godot.Texture2D.Texture2D'Class;
   procedure Generate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator with private;
      Callback :
        access function
          (Self     : in out Extended;
           Path     : Godot.GString;
           Size     : Godot.Vector2i;
           Metadata : Godot.Dictionary)
          return Godot.Texture2D.Texture2D'Class;
   procedure Generate_From_Path (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Generate_Small_Preview_Automatically (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Generate_Small_Preview (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorResourcePreviewGenerator;
