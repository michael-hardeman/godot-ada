--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DStackHolder is

   type SkeletonModification2DStackHolder is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DStackHolder, like SkeletonModification2DStackHolder.new () in GDScript.
   function Create return SkeletonModification2DStackHolder'Class;

   procedure Set_Held_Modification_Stack
     (Self                    : Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder;
      Held_Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class);

   function Get_Held_Modification_Stack
     (Self : Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder)
     return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class;

   --  Make Extended, an Ada type derived from SkeletonModification2DStackHolder, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder with private;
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

end Godot.SkeletonModification2DStackHolder;
