with Godot.EditorPlugin;

--  An editor plugin in Ada, registered at the Editor level: make editor-smoke opens the project in the editor and
--  looks for the line it prints as the editor adds it.
private package Smoke.Plugin is

   type Plugin is new Godot.EditorPlugin.EditorPlugin with null record;

   procedure Enter_Tree (Self : in out Plugin);

   package Plugin_Class is new Godot.EditorPlugin.Extension
     (Plugin, "AdaSmokePlugin", Runs_In_Editor => True, Enter_Tree => Enter_Tree'Access);

   procedure Register;

end Smoke.Plugin;
