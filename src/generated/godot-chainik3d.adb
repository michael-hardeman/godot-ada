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

package body Godot.ChainIK3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ChainIK3D.ChainIK3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Root_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Root_Bone_Name
     (Self      : Godot.ChainIK3D.ChainIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Root_Bone_Name_Bind, "ChainIK3D", "set_root_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Root_Bone_Name;

   Get_Root_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Root_Bone_Name (Self : Godot.ChainIK3D.ChainIK3D; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Root_Bone_Name_Bind, "ChainIK3D", "get_root_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Root_Bone_Name;

   Set_Root_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Root_Bone
     (Self  : Godot.ChainIK3D.ChainIK3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Root_Bone_Bind, "ChainIK3D", "set_root_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Root_Bone;

   Get_Root_Bone_Bind : Runtime.Method_Cache;

   function Get_Root_Bone (Self : Godot.ChainIK3D.ChainIK3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Root_Bone_Bind, "ChainIK3D", "get_root_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Root_Bone;

   Set_End_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Name
     (Self      : Godot.ChainIK3D.ChainIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_End_Bone_Name_Bind, "ChainIK3D", "set_end_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_End_Bone_Name;

   Get_End_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Name (Self : Godot.ChainIK3D.ChainIK3D; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_End_Bone_Name_Bind, "ChainIK3D", "get_end_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_End_Bone_Name;

   Set_End_Bone_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone
     (Self  : Godot.ChainIK3D.ChainIK3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_End_Bone_Bind, "ChainIK3D", "set_end_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_End_Bone;

   Get_End_Bone_Bind : Runtime.Method_Cache;

   function Get_End_Bone (Self : Godot.ChainIK3D.ChainIK3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bone_Bind, "ChainIK3D", "get_end_bone", 923996154, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_End_Bone;

   Set_Extend_End_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Extend_End_Bone
     (Self    : Godot.ChainIK3D.ChainIK3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Extend_End_Bone_Bind, "ChainIK3D", "set_extend_end_bone", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Extend_End_Bone;

   Is_End_Bone_Extended_Bind : Runtime.Method_Cache;

   function Is_End_Bone_Extended (Self : Godot.ChainIK3D.ChainIK3D; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_End_Bone_Extended_Bind, "ChainIK3D", "is_end_bone_extended", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_End_Bone_Extended;

   Set_End_Bone_Direction_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Direction
     (Self           : Godot.ChainIK3D.ChainIK3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SkeletonModifier3D.BoneDirection'Enum_Rep (Bone_Direction);
   begin
      Runtime.Call (Set_End_Bone_Direction_Bind, "ChainIK3D", "set_end_bone_direction", 2838484201,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Direction_Argument'Address],
         System.Null_Address);
   end Set_End_Bone_Direction;

   Get_End_Bone_Direction_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Direction
     (Self  : Godot.ChainIK3D.ChainIK3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bone_Direction_Bind, "ChainIK3D", "get_end_bone_direction", 1843036459,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.BoneDirection'Enum_Val (Result);
   end Get_End_Bone_Direction;

   Set_End_Bone_Length_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Length
     (Self   : Godot.ChainIK3D.ChainIK3D;
      Index  : Integer;
      Length : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_End_Bone_Length_Bind, "ChainIK3D", "set_end_bone_length", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Length_Argument'Address],
         System.Null_Address);
   end Set_End_Bone_Length;

   Get_End_Bone_Length_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Length (Self : Godot.ChainIK3D.ChainIK3D; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_End_Bone_Length_Bind, "ChainIK3D", "get_end_bone_length", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_End_Bone_Length;

   Get_Joint_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Joint_Bone_Name
     (Self  : Godot.ChainIK3D.ChainIK3D;
      Index : Integer;
      Joint : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Joint_Bone_Name_Bind, "ChainIK3D", "get_joint_bone_name", 1391810591,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Joint_Bone_Name;

   Get_Joint_Bone_Bind : Runtime.Method_Cache;

   function Get_Joint_Bone
     (Self  : Godot.ChainIK3D.ChainIK3D;
      Index : Integer;
      Joint : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Bone_Bind, "ChainIK3D", "get_joint_bone", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Joint_Bone;

   Get_Joint_Count_Bind : Runtime.Method_Cache;

   function Get_Joint_Count (Self : Godot.ChainIK3D.ChainIK3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Count_Bind, "ChainIK3D", "get_joint_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Joint_Count;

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
      Runtime.Register_Class ("ChainIK3D", Godot.ChainIK3D.ChainIK3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ChainIK3D;
