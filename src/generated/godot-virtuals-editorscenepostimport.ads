--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorScenePostImport;
with Godot.Node;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorScenePostImport.
package Godot.Virtuals.EditorScenePostImport is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorScenePostImport.EditorScenePostImport with private;
      Callback :
        access function
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class)
          return Godot.Object.Object'Class;
   procedure Post_Import (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorScenePostImport;
