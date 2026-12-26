--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
limited with Godot.Node;
limited with Godot.SceneState;

package Godot.PackedScene is

   type PackedScene is new Godot.Resource.Resource with null record;

   type GenEditState is
     (GEN_EDIT_STATE_DISABLED,
      GEN_EDIT_STATE_INSTANCE,
      GEN_EDIT_STATE_MAIN,
      GEN_EDIT_STATE_MAIN_INHERITED);
   for GenEditState use
     (GEN_EDIT_STATE_DISABLED => 0,
      GEN_EDIT_STATE_INSTANCE => 1,
      GEN_EDIT_STATE_MAIN => 2,
      GEN_EDIT_STATE_MAIN_INHERITED => 3);
   for GenEditState'Size use 64;

   --  A new PackedScene, like PackedScene.new () in GDScript.
   function Create return PackedScene'Class;

   function Pack (Self : Godot.PackedScene.PackedScene; Path : Godot.Node.Node'Class) return Godot.Global_Scope.Error;

   function Instantiate
     (Self       : Godot.PackedScene.PackedScene;
      Edit_State : Godot.PackedScene.GenEditState := Godot.PackedScene.GEN_EDIT_STATE_DISABLED)
     return Godot.Node.Node'Class;

   function Can_Instantiate (Self : Godot.PackedScene.PackedScene) return Boolean;

   function Get_State (Self : Godot.PackedScene.PackedScene) return Godot.SceneState.SceneState'Class;

   --  Make Extended, an Ada type derived from PackedScene, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PackedScene.PackedScene with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PackedScene;
