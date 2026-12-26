--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Skeleton3D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.SkeletonModifier3D;

package body Godot.AimModifier3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AimModifier3D.AimModifier3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AimModifier3D'Class is
   begin
      return AimModifier3D'Class (Runtime.Construct_Object ("AimModifier3D", AimModifier3D'Tag, Counted => False));
   end Create;

   Set_Forward_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Forward_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer;
      Axis  : Godot.SkeletonModifier3D.BoneAxis) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.SkeletonModifier3D.BoneAxis'Enum_Rep (Axis);
   begin
      Runtime.Call (Set_Forward_Axis_Bind, "AimModifier3D", "set_forward_axis", 2496831085, Godot.Handle (Self),
         [Index_Argument'Address, Axis_Argument'Address], System.Null_Address);
   end Set_Forward_Axis;

   Get_Forward_Axis_Bind : Runtime.Method_Cache;

   function Get_Forward_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneAxis is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Forward_Axis_Bind, "AimModifier3D", "get_forward_axis", 3949866735, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.BoneAxis'Enum_Val (Result);
   end Get_Forward_Axis;

   Set_Use_Euler_Bind : Runtime.Method_Cache;

   procedure Set_Use_Euler
     (Self    : Godot.AimModifier3D.AimModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Euler_Bind, "AimModifier3D", "set_use_euler", 300928843, Godot.Handle (Self),
         [Index_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Use_Euler;

   Is_Using_Euler_Bind : Runtime.Method_Cache;

   function Is_Using_Euler (Self : Godot.AimModifier3D.AimModifier3D; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Euler_Bind, "AimModifier3D", "is_using_euler", 1116898809, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Using_Euler;

   Set_Primary_Rotation_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Primary_Rotation_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer;
      Axis  : Godot.Vector3_Axis) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
   begin
      Runtime.Call (Set_Primary_Rotation_Axis_Bind, "AimModifier3D", "set_primary_rotation_axis", 776736805,
         Godot.Handle (Self), [Index_Argument'Address, Axis_Argument'Address], System.Null_Address);
   end Set_Primary_Rotation_Axis;

   Get_Primary_Rotation_Axis_Bind : Runtime.Method_Cache;

   function Get_Primary_Rotation_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer) return Godot.Vector3_Axis is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Primary_Rotation_Axis_Bind, "AimModifier3D", "get_primary_rotation_axis", 4131134770,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Godot.Vector3_Axis'Enum_Val (Result);
   end Get_Primary_Rotation_Axis;

   Set_Use_Secondary_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Use_Secondary_Rotation
     (Self    : Godot.AimModifier3D.AimModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Secondary_Rotation_Bind, "AimModifier3D", "set_use_secondary_rotation", 300928843,
         Godot.Handle (Self), [Index_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Use_Secondary_Rotation;

   Is_Using_Secondary_Rotation_Bind : Runtime.Method_Cache;

   function Is_Using_Secondary_Rotation (Self : Godot.AimModifier3D.AimModifier3D; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Secondary_Rotation_Bind, "AimModifier3D", "is_using_secondary_rotation", 1116898809,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Using_Secondary_Rotation;

   Set_Relative_Bind : Runtime.Method_Cache;

   procedure Set_Relative
     (Self    : Godot.AimModifier3D.AimModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Relative_Bind, "AimModifier3D", "set_relative", 300928843, Godot.Handle (Self),
         [Index_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Relative;

   Is_Relative_Bind : Runtime.Method_Cache;

   function Is_Relative (Self : Godot.AimModifier3D.AimModifier3D; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Relative_Bind, "AimModifier3D", "is_relative", 1116898809, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Relative;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "AimModifier3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process_Modification_With_Delta /= null then
            Registry.Add_Virtual (Class, "_process_modification_with_delta",
              Process_Modification_With_Delta_Thunk'Unrestricted_Access);
         end if;
         if Process_Modification /= null then
            Registry.Add_Virtual (Class, "_process_modification", Process_Modification_Thunk'Unrestricted_Access);
         end if;
         if Skeleton_Changed /= null then
            Registry.Add_Virtual (Class, "_skeleton_changed", Skeleton_Changed_Thunk'Unrestricted_Access);
         end if;
         if Validate_Bone_Names /= null then
            Registry.Add_Virtual (Class, "_validate_bone_names", Validate_Bone_Names_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AimModifier3D", Godot.AimModifier3D.AimModifier3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AimModifier3D;
