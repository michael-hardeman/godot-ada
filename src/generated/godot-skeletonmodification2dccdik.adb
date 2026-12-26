--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonModificationStack2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SkeletonModification2D;

package body Godot.SkeletonModification2DCCDIK is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModification2DCCDIK'Class is
   begin
      return SkeletonModification2DCCDIK'Class (Runtime.Construct_Object ("SkeletonModification2DCCDIK",
        SkeletonModification2DCCDIK'Tag));
   end Create;

   Set_Target_Node_Bind : Runtime.Method_Cache;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Target_Nodepath : Godot.NodePath) is
   begin
      Runtime.Call (Set_Target_Node_Bind, "SkeletonModification2DCCDIK", "set_target_node", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Nodepath.Value.Native'Address], System.Null_Address);
   end Set_Target_Node;

   Get_Target_Node_Bind : Runtime.Method_Cache;

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Target_Node_Bind, "SkeletonModification2DCCDIK", "get_target_node", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Target_Node;

   Set_Tip_Node_Bind : Runtime.Method_Cache;

   procedure Set_Tip_Node
     (Self         : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Tip_Nodepath : Godot.NodePath) is
   begin
      Runtime.Call (Set_Tip_Node_Bind, "SkeletonModification2DCCDIK", "set_tip_node", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Tip_Nodepath.Value.Native'Address], System.Null_Address);
   end Set_Tip_Node;

   Get_Tip_Node_Bind : Runtime.Method_Cache;

   function Get_Tip_Node (Self : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Tip_Node_Bind, "SkeletonModification2DCCDIK", "get_tip_node", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tip_Node;

   Set_Ccdik_Data_Chain_Length_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Data_Chain_Length
     (Self   : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Length : Integer) is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
   begin
      Runtime.Call (Set_Ccdik_Data_Chain_Length_Bind, "SkeletonModification2DCCDIK", "set_ccdik_data_chain_length",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Ccdik_Data_Chain_Length;

   Get_Ccdik_Data_Chain_Length_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Data_Chain_Length
     (Self : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ccdik_Data_Chain_Length_Bind, "SkeletonModification2DCCDIK", "get_ccdik_data_chain_length",
         2455072627, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Ccdik_Data_Chain_Length;

   Set_Ccdik_Joint_Bone_2d_Node_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Joint_Bone_2d_Node
     (Self             : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx        : Integer;
      Bone_2d_Nodepath : Godot.NodePath) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
   begin
      Runtime.Call (Set_Ccdik_Joint_Bone_2d_Node_Bind, "SkeletonModification2DCCDIK", "set_ccdik_joint_bone2d_node",
         2761262315, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address,
         Bone_2d_Nodepath.Value.Native'Address], System.Null_Address);
   end Set_Ccdik_Joint_Bone_2d_Node;

   Get_Ccdik_Joint_Bone_2d_Node_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Joint_Bone_2d_Node
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer) return Godot.NodePath is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Ccdik_Joint_Bone_2d_Node_Bind, "SkeletonModification2DCCDIK", "get_ccdik_joint_bone2d_node",
         408788394, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Ccdik_Joint_Bone_2d_Node;

   Set_Ccdik_Joint_Bone_Index_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer;
      Bone_Idx  : Integer) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Ccdik_Joint_Bone_Index_Bind, "SkeletonModification2DCCDIK", "set_ccdik_joint_bone_index",
         3937882851, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Bone_Idx_Argument'Address],
         System.Null_Address);
   end Set_Ccdik_Joint_Bone_Index;

   Get_Ccdik_Joint_Bone_Index_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer) return Integer is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ccdik_Joint_Bone_Index_Bind, "SkeletonModification2DCCDIK", "get_ccdik_joint_bone_index",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Ccdik_Joint_Bone_Index;

   Set_Ccdik_Joint_Rotate_From_Joint_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Joint_Rotate_From_Joint
     (Self              : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx         : Integer;
      Rotate_From_Joint : Boolean) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Rotate_From_Joint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Rotate_From_Joint);
   begin
      Runtime.Call (Set_Ccdik_Joint_Rotate_From_Joint_Bind, "SkeletonModification2DCCDIK",
         "set_ccdik_joint_rotate_from_joint", 300928843, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Rotate_From_Joint_Argument'Address], System.Null_Address);
   end Set_Ccdik_Joint_Rotate_From_Joint;

   Get_Ccdik_Joint_Rotate_From_Joint_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Joint_Rotate_From_Joint
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer) return Boolean is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Ccdik_Joint_Rotate_From_Joint_Bind, "SkeletonModification2DCCDIK",
         "get_ccdik_joint_rotate_from_joint", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Ccdik_Joint_Rotate_From_Joint;

   Set_Ccdik_Joint_Enable_Constraint_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Joint_Enable_Constraint
     (Self              : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx         : Integer;
      Enable_Constraint : Boolean) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Enable_Constraint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable_Constraint);
   begin
      Runtime.Call (Set_Ccdik_Joint_Enable_Constraint_Bind, "SkeletonModification2DCCDIK",
         "set_ccdik_joint_enable_constraint", 300928843, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Enable_Constraint_Argument'Address], System.Null_Address);
   end Set_Ccdik_Joint_Enable_Constraint;

   Get_Ccdik_Joint_Enable_Constraint_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Joint_Enable_Constraint
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer) return Boolean is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Ccdik_Joint_Enable_Constraint_Bind, "SkeletonModification2DCCDIK",
         "get_ccdik_joint_enable_constraint", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Ccdik_Joint_Enable_Constraint;

   Set_Ccdik_Joint_Constraint_Angle_Min_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Joint_Constraint_Angle_Min
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer;
      Angle_Min : Float) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Angle_Min_Argument : aliased constant Long_Float := Long_Float (Angle_Min);
   begin
      Runtime.Call (Set_Ccdik_Joint_Constraint_Angle_Min_Bind, "SkeletonModification2DCCDIK",
         "set_ccdik_joint_constraint_angle_min", 1602489585, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Angle_Min_Argument'Address], System.Null_Address);
   end Set_Ccdik_Joint_Constraint_Angle_Min;

   Get_Ccdik_Joint_Constraint_Angle_Min_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Joint_Constraint_Angle_Min
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer) return Float is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ccdik_Joint_Constraint_Angle_Min_Bind, "SkeletonModification2DCCDIK",
         "get_ccdik_joint_constraint_angle_min", 2339986948, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Ccdik_Joint_Constraint_Angle_Min;

   Set_Ccdik_Joint_Constraint_Angle_Max_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Joint_Constraint_Angle_Max
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer;
      Angle_Max : Float) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Angle_Max_Argument : aliased constant Long_Float := Long_Float (Angle_Max);
   begin
      Runtime.Call (Set_Ccdik_Joint_Constraint_Angle_Max_Bind, "SkeletonModification2DCCDIK",
         "set_ccdik_joint_constraint_angle_max", 1602489585, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Angle_Max_Argument'Address], System.Null_Address);
   end Set_Ccdik_Joint_Constraint_Angle_Max;

   Get_Ccdik_Joint_Constraint_Angle_Max_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Joint_Constraint_Angle_Max
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer) return Float is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ccdik_Joint_Constraint_Angle_Max_Bind, "SkeletonModification2DCCDIK",
         "get_ccdik_joint_constraint_angle_max", 2339986948, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Ccdik_Joint_Constraint_Angle_Max;

   Set_Ccdik_Joint_Constraint_Angle_Invert_Bind : Runtime.Method_Cache;

   procedure Set_Ccdik_Joint_Constraint_Angle_Invert
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer;
      Invert    : Boolean) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
   begin
      Runtime.Call (Set_Ccdik_Joint_Constraint_Angle_Invert_Bind, "SkeletonModification2DCCDIK",
         "set_ccdik_joint_constraint_angle_invert", 300928843, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Invert_Argument'Address], System.Null_Address);
   end Set_Ccdik_Joint_Constraint_Angle_Invert;

   Get_Ccdik_Joint_Constraint_Angle_Invert_Bind : Runtime.Method_Cache;

   function Get_Ccdik_Joint_Constraint_Angle_Invert
     (Self      : Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK;
      Joint_Idx : Integer) return Boolean is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Ccdik_Joint_Constraint_Angle_Invert_Bind, "SkeletonModification2DCCDIK",
         "get_ccdik_joint_constraint_angle_invert", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Ccdik_Joint_Constraint_Angle_Invert;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Execute_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Execute;
      procedure Execute_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Execute
          (Extended, Execute_Callback);
      Setup_Modification_Callback :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) :=
             Setup_Modification;
      procedure Setup_Modification_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Setup_Modification
          (Extended, Setup_Modification_Callback);
      Draw_Editor_Gizmo_Callback :
        access procedure
          (Self : in out Extended) := Draw_Editor_Gizmo;
      procedure Draw_Editor_Gizmo_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Draw_Editor_Gizmo
          (Extended, Draw_Editor_Gizmo_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "SkeletonModification2DCCDIK", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Execute /= null then
            Registry.Add_Virtual (Class, "_execute", Execute_Thunk'Unrestricted_Access);
         end if;
         if Setup_Modification /= null then
            Registry.Add_Virtual (Class, "_setup_modification", Setup_Modification_Thunk'Unrestricted_Access);
         end if;
         if Draw_Editor_Gizmo /= null then
            Registry.Add_Virtual (Class, "_draw_editor_gizmo", Draw_Editor_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SkeletonModification2DCCDIK",
        Godot.SkeletonModification2DCCDIK.SkeletonModification2DCCDIK'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonModification2DCCDIK;
