--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
with Interfaces;
limited with Godot.GeometryInstance3D;
limited with Godot.ImporterMesh;
limited with Godot.InputEvent;
limited with Godot.Skin;

package Godot.ImporterMeshInstance3D is

   type ImporterMeshInstance3D is new Godot.Node3D.Node3D with null record;

   --  A new ImporterMeshInstance3D, like ImporterMeshInstance3D.new () in GDScript.
   function Create return ImporterMeshInstance3D'Class;

   procedure Set_Mesh
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Mesh : Godot.ImporterMesh.ImporterMesh'Class);

   function Get_Mesh
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Godot.ImporterMesh.ImporterMesh'Class;

   procedure Set_Skin
     (Self       : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Skin_Value : Godot.Skin.Skin'Class);

   function Get_Skin (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Godot.Skin.Skin'Class;

   procedure Set_Skeleton_Path
     (Self          : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Skeleton_Path : Godot.NodePath);

   function Get_Skeleton_Path (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Godot.NodePath;

   procedure Set_Layer_Mask
     (Self       : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Layer_Mask : Interfaces.Unsigned_32);

   function Get_Layer_Mask (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Interfaces.Unsigned_32;

   procedure Set_Cast_Shadows_Setting
     (Self                   : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Shadow_Casting_Setting : Godot.GeometryInstance3D.ShadowCastingSetting);

   function Get_Cast_Shadows_Setting
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D)
     return Godot.GeometryInstance3D.ShadowCastingSetting;

   procedure Set_Visibility_Range_End_Margin
     (Self     : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Distance : Float);

   function Get_Visibility_Range_End_Margin (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_End (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D; Distance : Float);

   function Get_Visibility_Range_End (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_Begin_Margin
     (Self     : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Distance : Float);

   function Get_Visibility_Range_Begin_Margin
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_Begin
     (Self     : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Distance : Float);

   function Get_Visibility_Range_Begin (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_Fade_Mode
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Mode : Godot.GeometryInstance3D.VisibilityRangeFadeMode);

   function Get_Visibility_Range_Fade_Mode
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D)
     return Godot.GeometryInstance3D.VisibilityRangeFadeMode;

   --  Make Extended, an Ada type derived from ImporterMeshInstance3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ImporterMeshInstance3D.ImporterMeshInstance3D with private;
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

end Godot.ImporterMeshInstance3D;
