--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.PackedScene;

package Godot.SceneState is

   type SceneState is new Godot.RefCounted.RefCounted with null record;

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

   function Get_Path (Self : Godot.SceneState.SceneState) return Godot.GString;

   function Get_Base_Scene_State (Self : Godot.SceneState.SceneState) return Godot.SceneState.SceneState'Class;

   function Get_Node_Count (Self : Godot.SceneState.SceneState) return Integer;

   function Get_Node_Type (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   function Get_Node_Name (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   function Get_Node_Path
     (Self       : Godot.SceneState.SceneState;
      Idx        : Integer;
      For_Parent : Boolean := False) return Godot.NodePath;

   function Get_Node_Owner_Path (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath;

   function Is_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Boolean;

   function Get_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GString;

   function Get_Node_Instance
     (Self : Godot.SceneState.SceneState;
      Idx  : Integer) return Godot.PackedScene.PackedScene'Class;

   function Get_Node_Groups (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.PackedStringArray;

   function Get_Node_Index (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   function Get_Node_Property_Count (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   function Get_Node_Property_Name
     (Self     : Godot.SceneState.SceneState;
      Idx      : Integer;
      Prop_Idx : Integer) return Godot.StringName;

   function Get_Node_Property_Value
     (Self     : Godot.SceneState.SceneState;
      Idx      : Integer;
      Prop_Idx : Integer) return Godot.Variant;

   function Get_Connection_Count (Self : Godot.SceneState.SceneState) return Integer;

   function Get_Connection_Source (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath;

   function Get_Connection_Signal (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   function Get_Connection_Target (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath;

   function Get_Connection_Method (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   function Get_Connection_Flags (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   function Get_Connection_Binds (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GArray;

   function Get_Connection_Unbinds (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   --  Make Extended, an Ada type derived from SceneState, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneState.SceneState with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SceneState;
