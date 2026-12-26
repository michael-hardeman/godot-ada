--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;

package Godot.Joint3D is

   type Joint3D is new Godot.Node3D.Node3D with null record;

   procedure Set_Node_A (Self : Godot.Joint3D.Joint3D; Node : Godot.NodePath);

   function Get_Node_A (Self : Godot.Joint3D.Joint3D) return Godot.NodePath;

   procedure Set_Node_B (Self : Godot.Joint3D.Joint3D; Node : Godot.NodePath);

   function Get_Node_B (Self : Godot.Joint3D.Joint3D) return Godot.NodePath;

   procedure Set_Solver_Priority (Self : Godot.Joint3D.Joint3D; Priority : Integer);

   function Get_Solver_Priority (Self : Godot.Joint3D.Joint3D) return Integer;

   procedure Set_Exclude_Nodes_From_Collision (Self : Godot.Joint3D.Joint3D; Enable : Boolean);

   function Get_Exclude_Nodes_From_Collision (Self : Godot.Joint3D.Joint3D) return Boolean;

   function Get_Rid (Self : Godot.Joint3D.Joint3D) return Godot.RID;

   --  Make Extended, an Ada type derived from Joint3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Joint3D.Joint3D with private;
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

end Godot.Joint3D;
