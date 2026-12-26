--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorScenePostImportPlugin;
with Godot.Node;
with Godot.Resource;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorScenePostImportPlugin.
package Godot.Virtuals.EditorScenePostImportPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Category : Integer);
   procedure Get_Internal_Import_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access function
          (Self          : in out Extended;
           Category      : Integer;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant;
   procedure Get_Internal_Option_Visibility (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Category : Integer;
           Option   : Godot.GString)
          return Godot.Variant;
   procedure Get_Internal_Option_Update_View_Required (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Category       : Integer;
           Base_Node      : Godot.Node.Node'Class;
           Node_Value     : Godot.Node.Node'Class;
           Resource_Value : Godot.Resource.Resource'Class);
   procedure Internal_Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString);
   procedure Get_Import_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant;
   procedure Get_Option_Visibility (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class);
   procedure Pre_Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class);
   procedure Post_Process (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorScenePostImportPlugin;
