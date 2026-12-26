--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Skeleton2D;
limited with Godot.SkeletonModification2D;

package Godot.SkeletonModificationStack2D is

   type SkeletonModificationStack2D is new Godot.Resource.Resource with null record;

   --  A new SkeletonModificationStack2D, like SkeletonModificationStack2D.new () in GDScript.
   function Create return SkeletonModificationStack2D'Class;

   procedure Setup (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D);

   procedure Execute
     (Self           : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Delta_Value    : Float;
      Execution_Mode : Integer);

   procedure Enable_All_Modifications
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Enabled : Boolean);

   function Get_Modification
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx : Integer) return Godot.SkeletonModification2D.SkeletonModification2D'Class;

   procedure Add_Modification
     (Self         : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Modification : Godot.SkeletonModification2D.SkeletonModification2D'Class);

   procedure Delete_Modification
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx : Integer);

   procedure Set_Modification
     (Self         : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx      : Integer;
      Modification : Godot.SkeletonModification2D.SkeletonModification2D'Class);

   procedure Set_Modification_Count
     (Self  : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Count : Integer);

   function Get_Modification_Count
     (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Integer;

   function Get_Is_Setup (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Boolean;

   procedure Set_Enabled (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D; Enabled : Boolean);

   function Get_Enabled (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Boolean;

   procedure Set_Strength (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D; Strength : Float);

   function Get_Strength (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Float;

   function Get_Skeleton
     (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Godot.Skeleton2D.Skeleton2D'Class;

   --  Make Extended, an Ada type derived from SkeletonModificationStack2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModificationStack2D.SkeletonModificationStack2D with private;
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

end Godot.SkeletonModificationStack2D;
