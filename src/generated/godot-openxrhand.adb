--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.OpenXRHand is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRHand.OpenXRHand do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRHand'Class is
   begin
      return OpenXRHand'Class (Runtime.Construct_Object ("OpenXRHand", OpenXRHand'Tag, Counted => False));
   end Create;

   Set_Hand_Bind : Runtime.Method_Cache;

   procedure Set_Hand (Self : Godot.OpenXRHand.OpenXRHand; Hand : Godot.OpenXRHand.Hands) is
      Hand_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRHand.Hands'Enum_Rep (Hand);
   begin
      Runtime.Call (Set_Hand_Bind, "OpenXRHand", "set_hand", 1849328560, Godot.Handle (Self), [Hand_Argument'Address],
         System.Null_Address);
   end Set_Hand;

   Get_Hand_Bind : Runtime.Method_Cache;

   function Get_Hand (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.Hands is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hand_Bind, "OpenXRHand", "get_hand", 2850644561, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.OpenXRHand.Hands'Enum_Val (Result);
   end Get_Hand;

   Set_Hand_Skeleton_Bind : Runtime.Method_Cache;

   procedure Set_Hand_Skeleton (Self : Godot.OpenXRHand.OpenXRHand; Hand_Skeleton : Godot.NodePath) is
   begin
      Runtime.Call (Set_Hand_Skeleton_Bind, "OpenXRHand", "set_hand_skeleton", 1348162250, Godot.Handle (Self),
         [Hand_Skeleton.Value.Native'Address], System.Null_Address);
   end Set_Hand_Skeleton;

   Get_Hand_Skeleton_Bind : Runtime.Method_Cache;

   function Get_Hand_Skeleton (Self : Godot.OpenXRHand.OpenXRHand) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Hand_Skeleton_Bind, "OpenXRHand", "get_hand_skeleton", 4075236667, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Hand_Skeleton;

   Set_Motion_Range_Bind : Runtime.Method_Cache;

   procedure Set_Motion_Range (Self : Godot.OpenXRHand.OpenXRHand; Motion_Range : Godot.OpenXRHand.MotionRange) is
      Motion_Range_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRHand.MotionRange'Enum_Rep (Motion_Range);
   begin
      Runtime.Call (Set_Motion_Range_Bind, "OpenXRHand", "set_motion_range", 3326516003, Godot.Handle (Self),
         [Motion_Range_Argument'Address], System.Null_Address);
   end Set_Motion_Range;

   Get_Motion_Range_Bind : Runtime.Method_Cache;

   function Get_Motion_Range (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.MotionRange is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Motion_Range_Bind, "OpenXRHand", "get_motion_range", 2191822314, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRHand.MotionRange'Enum_Val (Result);
   end Get_Motion_Range;

   Set_Skeleton_Rig_Bind : Runtime.Method_Cache;

   procedure Set_Skeleton_Rig (Self : Godot.OpenXRHand.OpenXRHand; Skeleton_Rig : Godot.OpenXRHand.SkeletonRig) is
      Skeleton_Rig_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRHand.SkeletonRig'Enum_Rep (Skeleton_Rig);
   begin
      Runtime.Call (Set_Skeleton_Rig_Bind, "OpenXRHand", "set_skeleton_rig", 1528072213, Godot.Handle (Self),
         [Skeleton_Rig_Argument'Address], System.Null_Address);
   end Set_Skeleton_Rig;

   Get_Skeleton_Rig_Bind : Runtime.Method_Cache;

   function Get_Skeleton_Rig (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.SkeletonRig is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Skeleton_Rig_Bind, "OpenXRHand", "get_skeleton_rig", 968409338, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRHand.SkeletonRig'Enum_Val (Result);
   end Get_Skeleton_Rig;

   Set_Bone_Update_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Update (Self : Godot.OpenXRHand.OpenXRHand; Bone_Update : Godot.OpenXRHand.BoneUpdate) is
      Bone_Update_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRHand.BoneUpdate'Enum_Rep (Bone_Update);
   begin
      Runtime.Call (Set_Bone_Update_Bind, "OpenXRHand", "set_bone_update", 3144625444, Godot.Handle (Self),
         [Bone_Update_Argument'Address], System.Null_Address);
   end Set_Bone_Update;

   Get_Bone_Update_Bind : Runtime.Method_Cache;

   function Get_Bone_Update (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.BoneUpdate is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bone_Update_Bind, "OpenXRHand", "get_bone_update", 1310695248, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRHand.BoneUpdate'Enum_Val (Result);
   end Get_Bone_Update;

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
         Class := Registry.New_Class (Name, "OpenXRHand", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("OpenXRHand", Godot.OpenXRHand.OpenXRHand'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRHand;
