--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ConfigFile;
with Godot.EditorDock;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorDock.
package Godot.Virtuals.EditorDock is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorDock.EditorDock with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Layout : Integer;
           Slot   : Integer);
   procedure Update_Layout_And_Slot (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDock.EditorDock with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString);
   procedure Save_Layout_To_Config (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDock.EditorDock with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString);
   procedure Load_Layout_From_Config (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDock.EditorDock with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Layout : Integer);
   procedure Update_Layout (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorDock;
