--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2D is

   type SkeletonModification2D is new Godot.Resource.Resource with null record;

   --  A new SkeletonModification2D, like SkeletonModification2D.new () in GDScript.
   function Create return SkeletonModification2D'Class;

   procedure Set_Enabled (Self : Godot.SkeletonModification2D.SkeletonModification2D; Enabled : Boolean);

   function Get_Enabled (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Boolean;

   function Get_Modification_Stack
     (Self : Godot.SkeletonModification2D.SkeletonModification2D)
     return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class;

   procedure Set_Is_Setup (Self : Godot.SkeletonModification2D.SkeletonModification2D; Is_Setup : Boolean);

   function Get_Is_Setup (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Boolean;

   procedure Set_Execution_Mode
     (Self           : Godot.SkeletonModification2D.SkeletonModification2D;
      Execution_Mode : Integer);

   function Get_Execution_Mode (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Integer;

   function Clamp_Angle
     (Self   : Godot.SkeletonModification2D.SkeletonModification2D;
      Angle  : Float;
      Min    : Float;
      Max    : Float;
      Invert : Boolean) return Float;

   procedure Set_Editor_Draw_Gizmo (Self : Godot.SkeletonModification2D.SkeletonModification2D; Draw_Gizmo : Boolean);

   function Get_Editor_Draw_Gizmo (Self : Godot.SkeletonModification2D.SkeletonModification2D) return Boolean;

   --  Make Extended, an Ada type derived from SkeletonModification2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2D.SkeletonModification2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Execute :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Setup_Modification :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) := null;
      Draw_Editor_Gizmo :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.SkeletonModification2D;
