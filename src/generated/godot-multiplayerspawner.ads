--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Interfaces;
limited with Godot.InputEvent;

package Godot.MultiplayerSpawner is

   type MultiplayerSpawner is new Godot.Node.Node with null record;

   --  A new MultiplayerSpawner, like MultiplayerSpawner.new () in GDScript.
   function Create return MultiplayerSpawner'Class;

   procedure Add_Spawnable_Scene (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Path : Godot.GString);

   function Get_Spawnable_Scene_Count (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Integer;

   function Get_Spawnable_Scene
     (Self  : Godot.MultiplayerSpawner.MultiplayerSpawner;
      Index : Integer) return Godot.GString;

   procedure Clear_Spawnable_Scenes (Self : Godot.MultiplayerSpawner.MultiplayerSpawner);

   function Spawn
     (Self : Godot.MultiplayerSpawner.MultiplayerSpawner;
      Data : Godot.Variant := Godot.NIL) return Godot.Node.Node'Class;

   function Get_Spawn_Path (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Godot.NodePath;

   procedure Set_Spawn_Path (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Path : Godot.NodePath);

   function Get_Spawn_Limit (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Interfaces.Unsigned_32;

   procedure Set_Spawn_Limit (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Limit : Interfaces.Unsigned_32);

   function Get_Spawn_Function (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Godot.Callable;

   procedure Set_Spawn_Function (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Spawn_Function : Godot.Callable);

   --  Make Extended, an Ada type derived from MultiplayerSpawner, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerSpawner.MultiplayerSpawner with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MultiplayerSpawner;
