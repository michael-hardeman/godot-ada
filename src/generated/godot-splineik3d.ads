--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ChainIK3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.SplineIK3D is

   type SplineIK3D is new Godot.ChainIK3D.ChainIK3D with null record;

   --  A new SplineIK3D, like SplineIK3D.new () in GDScript.
   function Create return SplineIK3D'Class;

   procedure Set_Path_3d
     (Self    : Godot.SplineIK3D.SplineIK3D;
      Index   : Integer;
      Path_3d : Godot.NodePath);

   function Get_Path_3d (Self : Godot.SplineIK3D.SplineIK3D; Index : Integer) return Godot.NodePath;

   procedure Set_Tilt_Enabled
     (Self    : Godot.SplineIK3D.SplineIK3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Tilt_Enabled (Self : Godot.SplineIK3D.SplineIK3D; Index : Integer) return Boolean;

   procedure Set_Tilt_Fade_In
     (Self  : Godot.SplineIK3D.SplineIK3D;
      Index : Integer;
      Size  : Integer);

   function Get_Tilt_Fade_In (Self : Godot.SplineIK3D.SplineIK3D; Index : Integer) return Integer;

   procedure Set_Tilt_Fade_Out
     (Self  : Godot.SplineIK3D.SplineIK3D;
      Index : Integer;
      Size  : Integer);

   function Get_Tilt_Fade_Out (Self : Godot.SplineIK3D.SplineIK3D; Index : Integer) return Integer;

   --  Make Extended, an Ada type derived from SplineIK3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SplineIK3D.SplineIK3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process_Modification_With_Delta :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Process_Modification :
        access procedure
          (Self : in out Extended) := null;
      Skeleton_Changed :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := null;
      Validate_Bone_Names :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.SplineIK3D;
