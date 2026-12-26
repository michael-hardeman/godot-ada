--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Skeleton3D;
with Godot.Virtuals;
with System;
with Godot.Virtuals.Node;
with Godot.Virtuals.SkeletonModifier3D;

package body Godot.CopyTransformModifier3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CopyTransformModifier3D.CopyTransformModifier3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CopyTransformModifier3D'Class is
   begin
      return CopyTransformModifier3D'Class (Runtime.Construct_Object ("CopyTransformModifier3D",
        CopyTransformModifier3D'Tag));
   end Create;

   Set_Copy_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Copy_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Copy_Flags : Godot.CopyTransformModifier3D.TransformFlag) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Copy_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Copy_Flags));
   begin
      Runtime.Call (Set_Copy_Flags_Bind, "CopyTransformModifier3D", "set_copy_flags", 2252507859,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Copy_Flags_Argument'Address],
         System.Null_Address);
   end Set_Copy_Flags;

   Get_Copy_Flags_Bind : Runtime.Method_Cache;

   function Get_Copy_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.TransformFlag is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Copy_Flags_Bind, "CopyTransformModifier3D", "get_copy_flags", 1685185931,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.CopyTransformModifier3D.TransformFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Copy_Flags;

   Set_Axis_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Axis_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Axis_Flags : Godot.CopyTransformModifier3D.AxisFlag) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Axis_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Axis_Flags));
   begin
      Runtime.Call (Set_Axis_Flags_Bind, "CopyTransformModifier3D", "set_axis_flags", 2044211897,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Axis_Flags_Argument'Address],
         System.Null_Address);
   end Set_Axis_Flags;

   Get_Axis_Flags_Bind : Runtime.Method_Cache;

   function Get_Axis_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.AxisFlag is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Axis_Flags_Bind, "CopyTransformModifier3D", "get_axis_flags", 992162046,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.CopyTransformModifier3D.AxisFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Axis_Flags;

   Set_Invert_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Invert_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Axis_Flags : Godot.CopyTransformModifier3D.AxisFlag) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Axis_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Axis_Flags));
   begin
      Runtime.Call (Set_Invert_Flags_Bind, "CopyTransformModifier3D", "set_invert_flags", 2044211897,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Axis_Flags_Argument'Address],
         System.Null_Address);
   end Set_Invert_Flags;

   Get_Invert_Flags_Bind : Runtime.Method_Cache;

   function Get_Invert_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.AxisFlag is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Invert_Flags_Bind, "CopyTransformModifier3D", "get_invert_flags", 992162046,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.CopyTransformModifier3D.AxisFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Invert_Flags;

   Set_Copy_Position_Bind : Runtime.Method_Cache;

   procedure Set_Copy_Position
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Copy_Position_Bind, "CopyTransformModifier3D", "set_copy_position", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Copy_Position;

   Is_Position_Copying_Bind : Runtime.Method_Cache;

   function Is_Position_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Position_Copying_Bind, "CopyTransformModifier3D", "is_position_copying", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Position_Copying;

   Set_Copy_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Copy_Rotation
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Copy_Rotation_Bind, "CopyTransformModifier3D", "set_copy_rotation", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Copy_Rotation;

   Is_Rotation_Copying_Bind : Runtime.Method_Cache;

   function Is_Rotation_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Rotation_Copying_Bind, "CopyTransformModifier3D", "is_rotation_copying", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Rotation_Copying;

   Set_Copy_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Copy_Scale
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Copy_Scale_Bind, "CopyTransformModifier3D", "set_copy_scale", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Copy_Scale;

   Is_Scale_Copying_Bind : Runtime.Method_Cache;

   function Is_Scale_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scale_Copying_Bind, "CopyTransformModifier3D", "is_scale_copying", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Scale_Copying;

   Set_Axis_X_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Axis_X_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Axis_X_Enabled_Bind, "CopyTransformModifier3D", "set_axis_x_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Axis_X_Enabled;

   Is_Axis_X_Enabled_Bind : Runtime.Method_Cache;

   function Is_Axis_X_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Axis_X_Enabled_Bind, "CopyTransformModifier3D", "is_axis_x_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Axis_X_Enabled;

   Set_Axis_Y_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Axis_Y_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Axis_Y_Enabled_Bind, "CopyTransformModifier3D", "set_axis_y_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Axis_Y_Enabled;

   Is_Axis_Y_Enabled_Bind : Runtime.Method_Cache;

   function Is_Axis_Y_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Axis_Y_Enabled_Bind, "CopyTransformModifier3D", "is_axis_y_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Axis_Y_Enabled;

   Set_Axis_Z_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Axis_Z_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Axis_Z_Enabled_Bind, "CopyTransformModifier3D", "set_axis_z_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Axis_Z_Enabled;

   Is_Axis_Z_Enabled_Bind : Runtime.Method_Cache;

   function Is_Axis_Z_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Axis_Z_Enabled_Bind, "CopyTransformModifier3D", "is_axis_z_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Axis_Z_Enabled;

   Set_Axis_X_Inverted_Bind : Runtime.Method_Cache;

   procedure Set_Axis_X_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Axis_X_Inverted_Bind, "CopyTransformModifier3D", "set_axis_x_inverted", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Axis_X_Inverted;

   Is_Axis_X_Inverted_Bind : Runtime.Method_Cache;

   function Is_Axis_X_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Axis_X_Inverted_Bind, "CopyTransformModifier3D", "is_axis_x_inverted", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Axis_X_Inverted;

   Set_Axis_Y_Inverted_Bind : Runtime.Method_Cache;

   procedure Set_Axis_Y_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Axis_Y_Inverted_Bind, "CopyTransformModifier3D", "set_axis_y_inverted", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Axis_Y_Inverted;

   Is_Axis_Y_Inverted_Bind : Runtime.Method_Cache;

   function Is_Axis_Y_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Axis_Y_Inverted_Bind, "CopyTransformModifier3D", "is_axis_y_inverted", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Axis_Y_Inverted;

   Set_Axis_Z_Inverted_Bind : Runtime.Method_Cache;

   procedure Set_Axis_Z_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Axis_Z_Inverted_Bind, "CopyTransformModifier3D", "set_axis_z_inverted", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Axis_Z_Inverted;

   Is_Axis_Z_Inverted_Bind : Runtime.Method_Cache;

   function Is_Axis_Z_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Axis_Z_Inverted_Bind, "CopyTransformModifier3D", "is_axis_z_inverted", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Axis_Z_Inverted;

   Set_Global_Bind : Runtime.Method_Cache;

   procedure Set_Global
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Global_Bind, "CopyTransformModifier3D", "set_global", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Global;

   Is_Global_Bind : Runtime.Method_Cache;

   function Is_Global (Self : Godot.CopyTransformModifier3D.CopyTransformModifier3D; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Global_Bind, "CopyTransformModifier3D", "is_global", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Global;

   Set_Relative_Bind : Runtime.Method_Cache;

   procedure Set_Relative
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Relative_Bind, "CopyTransformModifier3D", "set_relative", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Relative;

   Is_Relative_Bind : Runtime.Method_Cache;

   function Is_Relative
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Relative_Bind, "CopyTransformModifier3D", "is_relative", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Relative;

   Set_Additive_Bind : Runtime.Method_Cache;

   procedure Set_Additive
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Additive_Bind, "CopyTransformModifier3D", "set_additive", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Additive;

   Is_Additive_Bind : Runtime.Method_Cache;

   function Is_Additive
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Additive_Bind, "CopyTransformModifier3D", "is_additive", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Additive;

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
      Runtime.Register_Class ("CopyTransformModifier3D", Godot.CopyTransformModifier3D.CopyTransformModifier3D'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.CopyTransformModifier3D;
