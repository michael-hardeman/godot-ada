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

package body Godot.BoneConstraint3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.BoneConstraint3D.BoneConstraint3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return BoneConstraint3D'Class is
   begin
      return BoneConstraint3D'Class (Runtime.Construct_Object ("BoneConstraint3D", BoneConstraint3D'Tag));
   end Create;

   Set_Amount_Bind : Runtime.Method_Cache;

   procedure Set_Amount
     (Self   : Godot.BoneConstraint3D.BoneConstraint3D;
      Index  : Integer;
      Amount : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Amount_Bind, "BoneConstraint3D", "set_amount", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Amount_Argument'Address],
         System.Null_Address);
   end Set_Amount;

   Get_Amount_Bind : Runtime.Method_Cache;

   function Get_Amount (Self : Godot.BoneConstraint3D.BoneConstraint3D; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Amount_Bind, "BoneConstraint3D", "get_amount", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Amount;

   Set_Apply_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Apply_Bone_Name
     (Self      : Godot.BoneConstraint3D.BoneConstraint3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Apply_Bone_Name_Bind, "BoneConstraint3D", "set_apply_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Apply_Bone_Name;

   Get_Apply_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Apply_Bone_Name
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Apply_Bone_Name_Bind, "BoneConstraint3D", "get_apply_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Apply_Bone_Name;

   Set_Apply_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Apply_Bone
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Apply_Bone_Bind, "BoneConstraint3D", "set_apply_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Apply_Bone;

   Get_Apply_Bone_Bind : Runtime.Method_Cache;

   function Get_Apply_Bone (Self : Godot.BoneConstraint3D.BoneConstraint3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Apply_Bone_Bind, "BoneConstraint3D", "get_apply_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Apply_Bone;

   Set_Reference_Type_Bind : Runtime.Method_Cache;

   procedure Set_Reference_Type
     (Self       : Godot.BoneConstraint3D.BoneConstraint3D;
      Index      : Integer;
      Type_Value : Godot.BoneConstraint3D.ReferenceType) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BoneConstraint3D.ReferenceType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Reference_Type_Bind, "BoneConstraint3D", "set_reference_type", 1830520418,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Type_Value_Argument'Address],
         System.Null_Address);
   end Set_Reference_Type;

   Get_Reference_Type_Bind : Runtime.Method_Cache;

   function Get_Reference_Type
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.BoneConstraint3D.ReferenceType is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Reference_Type_Bind, "BoneConstraint3D", "get_reference_type", 3456416152,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.BoneConstraint3D.ReferenceType'Enum_Val (Result);
   end Get_Reference_Type;

   Set_Reference_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Reference_Bone_Name
     (Self      : Godot.BoneConstraint3D.BoneConstraint3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Reference_Bone_Name_Bind, "BoneConstraint3D", "set_reference_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Reference_Bone_Name;

   Get_Reference_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Reference_Bone_Name
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Reference_Bone_Name_Bind, "BoneConstraint3D", "get_reference_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Reference_Bone_Name;

   Set_Reference_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Reference_Bone
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Reference_Bone_Bind, "BoneConstraint3D", "set_reference_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Reference_Bone;

   Get_Reference_Bone_Bind : Runtime.Method_Cache;

   function Get_Reference_Bone (Self : Godot.BoneConstraint3D.BoneConstraint3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Reference_Bone_Bind, "BoneConstraint3D", "get_reference_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Reference_Bone;

   Set_Reference_Node_Bind : Runtime.Method_Cache;

   procedure Set_Reference_Node
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer;
      Node  : Godot.NodePath) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Reference_Node_Bind, "BoneConstraint3D", "set_reference_node", 2761262315,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Node.Value.Native'Address],
         System.Null_Address);
   end Set_Reference_Node;

   Get_Reference_Node_Bind : Runtime.Method_Cache;

   function Get_Reference_Node
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.NodePath is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Reference_Node_Bind, "BoneConstraint3D", "get_reference_node", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Reference_Node;

   Set_Setting_Count_Bind : Runtime.Method_Cache;

   procedure Set_Setting_Count (Self : Godot.BoneConstraint3D.BoneConstraint3D; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Setting_Count_Bind, "BoneConstraint3D", "set_setting_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Setting_Count;

   Get_Setting_Count_Bind : Runtime.Method_Cache;

   function Get_Setting_Count (Self : Godot.BoneConstraint3D.BoneConstraint3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Setting_Count_Bind, "BoneConstraint3D", "get_setting_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Setting_Count;

   Clear_Setting_Bind : Runtime.Method_Cache;

   procedure Clear_Setting (Self : Godot.BoneConstraint3D.BoneConstraint3D) is
   begin
      Runtime.Call (Clear_Setting_Bind, "BoneConstraint3D", "clear_setting", 3218959716,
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
      Runtime.Register_Class ("BoneConstraint3D", Godot.BoneConstraint3D.BoneConstraint3D'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.BoneConstraint3D;
