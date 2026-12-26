--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.ReflectionProbe is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ReflectionProbe.ReflectionProbe do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ReflectionProbe'Class is
   begin
      return ReflectionProbe'Class (Runtime.Construct_Object ("ReflectionProbe", ReflectionProbe'Tag));
   end Create;

   Set_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Intensity (Self : Godot.ReflectionProbe.ReflectionProbe; Intensity : Float) is
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
   begin
      Runtime.Call (Set_Intensity_Bind, "ReflectionProbe", "set_intensity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Intensity_Argument'Address], System.Null_Address);
   end Set_Intensity;

   Get_Intensity_Bind : Runtime.Method_Cache;

   function Get_Intensity (Self : Godot.ReflectionProbe.ReflectionProbe) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Intensity_Bind, "ReflectionProbe", "get_intensity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Intensity;

   Set_Blend_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Distance (Self : Godot.ReflectionProbe.ReflectionProbe; Blend_Distance : Float) is
      Blend_Distance_Argument : aliased constant Long_Float := Long_Float (Blend_Distance);
   begin
      Runtime.Call (Set_Blend_Distance_Bind, "ReflectionProbe", "set_blend_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Distance_Argument'Address], System.Null_Address);
   end Set_Blend_Distance;

   Get_Blend_Distance_Bind : Runtime.Method_Cache;

   function Get_Blend_Distance (Self : Godot.ReflectionProbe.ReflectionProbe) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Blend_Distance_Bind, "ReflectionProbe", "get_blend_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Blend_Distance;

   Set_Ambient_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Ambient_Mode
     (Self    : Godot.ReflectionProbe.ReflectionProbe;
      Ambient : Godot.ReflectionProbe.AmbientMode) is
      Ambient_Argument : aliased constant Interfaces.Integer_64 := Godot.ReflectionProbe.AmbientMode'Enum_Rep (Ambient);
   begin
      Runtime.Call (Set_Ambient_Mode_Bind, "ReflectionProbe", "set_ambient_mode", 1748981278,
         Runtime.Not_Null (Godot.Handle (Self)), [Ambient_Argument'Address], System.Null_Address);
   end Set_Ambient_Mode;

   Get_Ambient_Mode_Bind : Runtime.Method_Cache;

   function Get_Ambient_Mode (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.ReflectionProbe.AmbientMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ambient_Mode_Bind, "ReflectionProbe", "get_ambient_mode", 1014607621,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ReflectionProbe.AmbientMode'Enum_Val (Result);
   end Get_Ambient_Mode;

   Set_Ambient_Color_Bind : Runtime.Method_Cache;

   procedure Set_Ambient_Color (Self : Godot.ReflectionProbe.ReflectionProbe; Ambient : Godot.Color) is
      Ambient_Argument : aliased constant Godot.Color := Ambient;
   begin
      Runtime.Call (Set_Ambient_Color_Bind, "ReflectionProbe", "set_ambient_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Ambient_Argument'Address], System.Null_Address);
   end Set_Ambient_Color;

   Get_Ambient_Color_Bind : Runtime.Method_Cache;

   function Get_Ambient_Color (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Ambient_Color_Bind, "ReflectionProbe", "get_ambient_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Ambient_Color;

   Set_Ambient_Color_Energy_Bind : Runtime.Method_Cache;

   procedure Set_Ambient_Color_Energy (Self : Godot.ReflectionProbe.ReflectionProbe; Ambient_Energy : Float) is
      Ambient_Energy_Argument : aliased constant Long_Float := Long_Float (Ambient_Energy);
   begin
      Runtime.Call (Set_Ambient_Color_Energy_Bind, "ReflectionProbe", "set_ambient_color_energy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ambient_Energy_Argument'Address], System.Null_Address);
   end Set_Ambient_Color_Energy;

   Get_Ambient_Color_Energy_Bind : Runtime.Method_Cache;

   function Get_Ambient_Color_Energy (Self : Godot.ReflectionProbe.ReflectionProbe) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ambient_Color_Energy_Bind, "ReflectionProbe", "get_ambient_color_energy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ambient_Color_Energy;

   Set_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Max_Distance (Self : Godot.ReflectionProbe.ReflectionProbe; Max_Distance : Float) is
      Max_Distance_Argument : aliased constant Long_Float := Long_Float (Max_Distance);
   begin
      Runtime.Call (Set_Max_Distance_Bind, "ReflectionProbe", "set_max_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Distance_Argument'Address], System.Null_Address);
   end Set_Max_Distance;

   Get_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Max_Distance (Self : Godot.ReflectionProbe.ReflectionProbe) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Distance_Bind, "ReflectionProbe", "get_max_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Distance;

   Set_Mesh_Lod_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Mesh_Lod_Threshold (Self : Godot.ReflectionProbe.ReflectionProbe; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Mesh_Lod_Threshold_Bind, "ReflectionProbe", "set_mesh_lod_threshold", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Mesh_Lod_Threshold;

   Get_Mesh_Lod_Threshold_Bind : Runtime.Method_Cache;

   function Get_Mesh_Lod_Threshold (Self : Godot.ReflectionProbe.ReflectionProbe) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mesh_Lod_Threshold_Bind, "ReflectionProbe", "get_mesh_lod_threshold", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mesh_Lod_Threshold;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size (Self : Godot.ReflectionProbe.ReflectionProbe; Size : Godot.Vector3) is
      Size_Argument : aliased constant Godot.Vector3 := Size;
   begin
      Runtime.Call (Set_Size_Bind, "ReflectionProbe", "set_size", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Set_Size;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Size_Bind, "ReflectionProbe", "get_size", 3360562783, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Set_Origin_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Origin_Offset (Self : Godot.ReflectionProbe.ReflectionProbe; Origin_Offset : Godot.Vector3) is
      Origin_Offset_Argument : aliased constant Godot.Vector3 := Origin_Offset;
   begin
      Runtime.Call (Set_Origin_Offset_Bind, "ReflectionProbe", "set_origin_offset", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Origin_Offset_Argument'Address], System.Null_Address);
   end Set_Origin_Offset;

   Get_Origin_Offset_Bind : Runtime.Method_Cache;

   function Get_Origin_Offset (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Origin_Offset_Bind, "ReflectionProbe", "get_origin_offset", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Origin_Offset;

   Set_As_Interior_Bind : Runtime.Method_Cache;

   procedure Set_As_Interior (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_As_Interior_Bind, "ReflectionProbe", "set_as_interior", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_As_Interior;

   Is_Set_As_Interior_Bind : Runtime.Method_Cache;

   function Is_Set_As_Interior (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Set_As_Interior_Bind, "ReflectionProbe", "is_set_as_interior", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Set_As_Interior;

   Set_Enable_Box_Projection_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Box_Projection (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Enable_Box_Projection_Bind, "ReflectionProbe", "set_enable_box_projection", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Enable_Box_Projection;

   Is_Box_Projection_Enabled_Bind : Runtime.Method_Cache;

   function Is_Box_Projection_Enabled (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Box_Projection_Enabled_Bind, "ReflectionProbe", "is_box_projection_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Box_Projection_Enabled;

   Set_Enable_Shadows_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Shadows (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Enable_Shadows_Bind, "ReflectionProbe", "set_enable_shadows", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Enable_Shadows;

   Are_Shadows_Enabled_Bind : Runtime.Method_Cache;

   function Are_Shadows_Enabled (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_Shadows_Enabled_Bind, "ReflectionProbe", "are_shadows_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Are_Shadows_Enabled;

   Set_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Cull_Mask (Self : Godot.ReflectionProbe.ReflectionProbe; Layers : Interfaces.Unsigned_32) is
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Set_Cull_Mask_Bind, "ReflectionProbe", "set_cull_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layers_Argument'Address], System.Null_Address);
   end Set_Cull_Mask;

   Get_Cull_Mask_Bind : Runtime.Method_Cache;

   function Get_Cull_Mask (Self : Godot.ReflectionProbe.ReflectionProbe) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cull_Mask_Bind, "ReflectionProbe", "get_cull_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Cull_Mask;

   Set_Reflection_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Reflection_Mask (Self : Godot.ReflectionProbe.ReflectionProbe; Layers : Interfaces.Unsigned_32) is
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Set_Reflection_Mask_Bind, "ReflectionProbe", "set_reflection_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layers_Argument'Address], System.Null_Address);
   end Set_Reflection_Mask;

   Get_Reflection_Mask_Bind : Runtime.Method_Cache;

   function Get_Reflection_Mask (Self : Godot.ReflectionProbe.ReflectionProbe) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Reflection_Mask_Bind, "ReflectionProbe", "get_reflection_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Reflection_Mask;

   Set_Update_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Update_Mode (Self : Godot.ReflectionProbe.ReflectionProbe; Mode : Godot.ReflectionProbe.UpdateMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.ReflectionProbe.UpdateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Update_Mode_Bind, "ReflectionProbe", "set_update_mode", 4090221187,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Update_Mode;

   Get_Update_Mode_Bind : Runtime.Method_Cache;

   function Get_Update_Mode (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.ReflectionProbe.UpdateMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Update_Mode_Bind, "ReflectionProbe", "get_update_mode", 2367550552,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ReflectionProbe.UpdateMode'Enum_Val (Result);
   end Get_Update_Mode;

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
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.VisualInstance3D.Get_Aabb
          (Extended, Get_Aabb_Callback);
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
         Class := Registry.New_Class (Name, "ReflectionProbe", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("ReflectionProbe", Godot.ReflectionProbe.ReflectionProbe'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.ReflectionProbe;
