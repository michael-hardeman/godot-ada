--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.SpringBoneCollision3D is

   type SpringBoneCollision3D is new Godot.Node3D.Node3D with null record;

   --  A new SpringBoneCollision3D, like SpringBoneCollision3D.new () in GDScript.
   function Create return SpringBoneCollision3D'Class;

   function Get_Skeleton
     (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D) return Godot.Skeleton3D.Skeleton3D'Class;

   procedure Set_Bone_Name (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D; Bone_Name : Godot.GString);

   function Get_Bone_Name (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D) return Godot.GString;

   procedure Set_Bone (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D; Bone : Integer);

   function Get_Bone (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D) return Integer;

   procedure Set_Position_Offset (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D; Offset : Godot.Vector3);

   function Get_Position_Offset (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D) return Godot.Vector3;

   procedure Set_Rotation_Offset
     (Self   : Godot.SpringBoneCollision3D.SpringBoneCollision3D;
      Offset : Godot.Quaternion);

   function Get_Rotation_Offset (Self : Godot.SpringBoneCollision3D.SpringBoneCollision3D) return Godot.Quaternion;

   --  Make Extended, an Ada type derived from SpringBoneCollision3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpringBoneCollision3D.SpringBoneCollision3D with private;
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

end Godot.SpringBoneCollision3D;
