--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.BoneAttachment3D is

   type BoneAttachment3D is new Godot.Node3D.Node3D with null record;

   --  A new BoneAttachment3D, like BoneAttachment3D.new () in GDScript.
   function Create return BoneAttachment3D'Class;

   function Get_Skeleton (Self : Godot.BoneAttachment3D.BoneAttachment3D) return Godot.Skeleton3D.Skeleton3D'Class;

   procedure Set_Bone_Name (Self : Godot.BoneAttachment3D.BoneAttachment3D; Bone_Name : Godot.GString);

   function Get_Bone_Name (Self : Godot.BoneAttachment3D.BoneAttachment3D) return Godot.GString;

   procedure Set_Bone_Idx (Self : Godot.BoneAttachment3D.BoneAttachment3D; Bone_Idx : Integer);

   function Get_Bone_Idx (Self : Godot.BoneAttachment3D.BoneAttachment3D) return Integer;

   procedure On_Skeleton_Update (Self : Godot.BoneAttachment3D.BoneAttachment3D);

   procedure Set_Override_Pose (Self : Godot.BoneAttachment3D.BoneAttachment3D; Override_Pose : Boolean);

   function Get_Override_Pose (Self : Godot.BoneAttachment3D.BoneAttachment3D) return Boolean;

   procedure Set_Use_External_Skeleton
     (Self                  : Godot.BoneAttachment3D.BoneAttachment3D;
      Use_External_Skeleton : Boolean);

   function Get_Use_External_Skeleton (Self : Godot.BoneAttachment3D.BoneAttachment3D) return Boolean;

   procedure Set_External_Skeleton
     (Self              : Godot.BoneAttachment3D.BoneAttachment3D;
      External_Skeleton : Godot.NodePath);

   function Get_External_Skeleton (Self : Godot.BoneAttachment3D.BoneAttachment3D) return Godot.NodePath;

   --  Make Extended, an Ada type derived from BoneAttachment3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BoneAttachment3D.BoneAttachment3D with private;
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

end Godot.BoneAttachment3D;
