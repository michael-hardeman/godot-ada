--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.PhysicalBoneSimulator3D is

   type PhysicalBoneSimulator3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   --  A new PhysicalBoneSimulator3D, like PhysicalBoneSimulator3D.new () in GDScript.
   function Create return PhysicalBoneSimulator3D'Class;

   function Is_Simulating_Physics (Self : Godot.PhysicalBoneSimulator3D.PhysicalBoneSimulator3D) return Boolean;

   procedure Physical_Bones_Stop_Simulation (Self : Godot.PhysicalBoneSimulator3D.PhysicalBoneSimulator3D);

   procedure Physical_Bones_Start_Simulation
     (Self  : Godot.PhysicalBoneSimulator3D.PhysicalBoneSimulator3D;
      Bones : Godot.GArray := Godot.Empty);

   procedure Physical_Bones_Add_Collision_Exception
     (Self            : Godot.PhysicalBoneSimulator3D.PhysicalBoneSimulator3D;
      Exception_Value : Godot.RID);

   procedure Physical_Bones_Remove_Collision_Exception
     (Self            : Godot.PhysicalBoneSimulator3D.PhysicalBoneSimulator3D;
      Exception_Value : Godot.RID);

   --  Make Extended, an Ada type derived from PhysicalBoneSimulator3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicalBoneSimulator3D.PhysicalBoneSimulator3D with private;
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

end Godot.PhysicalBoneSimulator3D;
