--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Skeleton3D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Node;
with Godot.Virtuals.SkeletonModifier3D;

package body Godot.BoneSpaceAdjuster3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return BoneSpaceAdjuster3D'Class is
   begin
      return BoneSpaceAdjuster3D'Class (Runtime.Construct_Object ("BoneSpaceAdjuster3D", BoneSpaceAdjuster3D'Tag));
   end Create;

   Set_Use_Bone_Skin_Scale_For_All_Bones_Bind : Runtime.Method_Cache;

   procedure Set_Use_Bone_Skin_Scale_For_All_Bones
     (Self    : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Bone_Skin_Scale_For_All_Bones_Bind, "BoneSpaceAdjuster3D",
         "set_use_bone_skin_scale_for_all_bones", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_Bone_Skin_Scale_For_All_Bones;

   Are_All_Bones_Using_Bone_Skin_Scale_Bind : Runtime.Method_Cache;

   function Are_All_Bones_Using_Bone_Skin_Scale (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_All_Bones_Using_Bone_Skin_Scale_Bind, "BoneSpaceAdjuster3D",
         "are_all_bones_using_bone_skin_scale", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Are_All_Bones_Using_Bone_Skin_Scale;

   Set_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Name
     (Self      : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index     : Integer;
      Bone_Name : Godot.StringName) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Bone_Name_Bind, "BoneSpaceAdjuster3D", "set_bone_name", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Bone_Name;

   Get_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Bone_Name
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer) return Godot.StringName is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bone_Name_Bind, "BoneSpaceAdjuster3D", "get_bone_name", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bone_Name;

   Set_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Bone
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Bone_Bind, "BoneSpaceAdjuster3D", "set_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Bone;

   Get_Bone_Bind : Runtime.Method_Cache;

   function Get_Bone (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bone_Bind, "BoneSpaceAdjuster3D", "get_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Bone;

   Set_Use_Bone_Skin_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Use_Bone_Skin_Scale
     (Self    : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Bone_Skin_Scale_Bind, "BoneSpaceAdjuster3D", "set_use_bone_skin_scale", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Use_Bone_Skin_Scale;

   Is_Using_Bone_Skin_Scale_Bind : Runtime.Method_Cache;

   function Is_Using_Bone_Skin_Scale
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Bone_Skin_Scale_Bind, "BoneSpaceAdjuster3D", "is_using_bone_skin_scale", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Using_Bone_Skin_Scale;

   Set_Bone_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Scale
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer;
      Scale : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Set_Bone_Scale_Bind, "BoneSpaceAdjuster3D", "set_bone_scale", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Scale_Argument'Address], System.Null_Address);
   end Set_Bone_Scale;

   Get_Bone_Scale_Bind : Runtime.Method_Cache;

   function Get_Bone_Scale
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Bone_Scale_Bind, "BoneSpaceAdjuster3D", "get_bone_scale", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Scale;

   Set_Setting_Size_Bind : Runtime.Method_Cache;

   procedure Set_Setting_Size (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Setting_Size_Bind, "BoneSpaceAdjuster3D", "set_setting_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Setting_Size;

   Get_Setting_Size_Bind : Runtime.Method_Cache;

   function Get_Setting_Size (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Setting_Size_Bind, "BoneSpaceAdjuster3D", "get_setting_size", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Setting_Size;

   Clear_Setting_Bind : Runtime.Method_Cache;

   procedure Clear_Setting (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D) is
   begin
      Runtime.Call (Clear_Setting_Bind, "BoneSpaceAdjuster3D", "clear_setting", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Setting;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Modification_With_Delta_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process_Modification_With_Delta;
      procedure Process_Modification_With_Delta_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Process_Modification_With_Delta
          (Extended, Process_Modification_With_Delta_Callback);
      Process_Modification_Callback :
        access procedure
          (Self : in out Extended) := Process_Modification;
      procedure Process_Modification_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Process_Modification
          (Extended, Process_Modification_Callback);
      Skeleton_Changed_Callback :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := Skeleton_Changed;
      procedure Skeleton_Changed_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Skeleton_Changed
          (Extended, Skeleton_Changed_Callback);
      Validate_Bone_Names_Callback :
        access procedure
          (Self : in out Extended) := Validate_Bone_Names;
      procedure Validate_Bone_Names_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Validate_Bone_Names
          (Extended, Validate_Bone_Names_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Process_Modification_With_Delta /= null then
            Shared.Add_Virtual ("_process_modification_with_delta",
              Process_Modification_With_Delta_Thunk'Unrestricted_Access);
         end if;
         if Process_Modification /= null then
            Shared.Add_Virtual ("_process_modification", Process_Modification_Thunk'Unrestricted_Access);
         end if;
         if Skeleton_Changed /= null then
            Shared.Add_Virtual ("_skeleton_changed", Skeleton_Changed_Thunk'Unrestricted_Access);
         end if;
         if Validate_Bone_Names /= null then
            Shared.Add_Virtual ("_validate_bone_names", Validate_Bone_Names_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Shared.Add_Virtual ("_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Shared.Add_Virtual ("_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Shared.Add_Virtual ("_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Shared.Add_Virtual ("_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Shared.Add_Virtual ("_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Shared.Add_Virtual ("_get_configuration_warnings", Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Shared.Add_Virtual ("_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Shared.Add_Virtual ("_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Shared.Add_Virtual ("_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Shared.Add_Virtual ("_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Shared.Add_Virtual ("_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Shared.Add_Virtual ("_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("BoneSpaceAdjuster3D", Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.BoneSpaceAdjuster3D;
