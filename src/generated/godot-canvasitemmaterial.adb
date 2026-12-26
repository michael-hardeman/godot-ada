--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with Godot.Shader;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Material;
with Godot.Virtuals.Resource;

package body Godot.CanvasItemMaterial is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CanvasItemMaterial.CanvasItemMaterial do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CanvasItemMaterial'Class is
   begin
      return CanvasItemMaterial'Class (Runtime.Construct_Object ("CanvasItemMaterial", CanvasItemMaterial'Tag));
   end Create;

   Set_Blend_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Mode
     (Self       : Godot.CanvasItemMaterial.CanvasItemMaterial;
      Blend_Mode : Godot.CanvasItemMaterial.BlendMode) is
      Blend_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CanvasItemMaterial.BlendMode'Enum_Rep (Blend_Mode);
   begin
      Runtime.Call (Set_Blend_Mode_Bind, "CanvasItemMaterial", "set_blend_mode", 1786054936,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Mode_Argument'Address], System.Null_Address);
   end Set_Blend_Mode;

   Get_Blend_Mode_Bind : Runtime.Method_Cache;

   function Get_Blend_Mode
     (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Godot.CanvasItemMaterial.BlendMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Mode_Bind, "CanvasItemMaterial", "get_blend_mode", 3318684035,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasItemMaterial.BlendMode'Enum_Val (Result);
   end Get_Blend_Mode;

   Set_Light_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Light_Mode
     (Self       : Godot.CanvasItemMaterial.CanvasItemMaterial;
      Light_Mode : Godot.CanvasItemMaterial.LightMode) is
      Light_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CanvasItemMaterial.LightMode'Enum_Rep (Light_Mode);
   begin
      Runtime.Call (Set_Light_Mode_Bind, "CanvasItemMaterial", "set_light_mode", 628074070,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Mode_Argument'Address], System.Null_Address);
   end Set_Light_Mode;

   Get_Light_Mode_Bind : Runtime.Method_Cache;

   function Get_Light_Mode
     (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Godot.CanvasItemMaterial.LightMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Light_Mode_Bind, "CanvasItemMaterial", "get_light_mode", 3863292382,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasItemMaterial.LightMode'Enum_Val (Result);
   end Get_Light_Mode;

   Set_Particles_Animation_Bind : Runtime.Method_Cache;

   procedure Set_Particles_Animation (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Particles_Anim : Boolean) is
      Particles_Anim_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Particles_Anim);
   begin
      Runtime.Call (Set_Particles_Animation_Bind, "CanvasItemMaterial", "set_particles_animation", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Anim_Argument'Address], System.Null_Address);
   end Set_Particles_Animation;

   Get_Particles_Animation_Bind : Runtime.Method_Cache;

   function Get_Particles_Animation (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Particles_Animation_Bind, "CanvasItemMaterial", "get_particles_animation", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Particles_Animation;

   Set_Particles_Anim_H_Frames_Bind : Runtime.Method_Cache;

   procedure Set_Particles_Anim_H_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Frames : Integer) is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
   begin
      Runtime.Call (Set_Particles_Anim_H_Frames_Bind, "CanvasItemMaterial", "set_particles_anim_h_frames", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Frames_Argument'Address], System.Null_Address);
   end Set_Particles_Anim_H_Frames;

   Get_Particles_Anim_H_Frames_Bind : Runtime.Method_Cache;

   function Get_Particles_Anim_H_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Particles_Anim_H_Frames_Bind, "CanvasItemMaterial", "get_particles_anim_h_frames", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Particles_Anim_H_Frames;

   Set_Particles_Anim_V_Frames_Bind : Runtime.Method_Cache;

   procedure Set_Particles_Anim_V_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Frames : Integer) is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
   begin
      Runtime.Call (Set_Particles_Anim_V_Frames_Bind, "CanvasItemMaterial", "set_particles_anim_v_frames", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Frames_Argument'Address], System.Null_Address);
   end Set_Particles_Anim_V_Frames;

   Get_Particles_Anim_V_Frames_Bind : Runtime.Method_Cache;

   function Get_Particles_Anim_V_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Particles_Anim_V_Frames_Bind, "CanvasItemMaterial", "get_particles_anim_v_frames", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Particles_Anim_V_Frames;

   Set_Particles_Anim_Loop_Bind : Runtime.Method_Cache;

   procedure Set_Particles_Anim_Loop (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Loop_Value : Boolean) is
      Loop_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Loop_Value);
   begin
      Runtime.Call (Set_Particles_Anim_Loop_Bind, "CanvasItemMaterial", "set_particles_anim_loop", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Loop_Value_Argument'Address], System.Null_Address);
   end Set_Particles_Anim_Loop;

   Get_Particles_Anim_Loop_Bind : Runtime.Method_Cache;

   function Get_Particles_Anim_Loop (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Particles_Anim_Loop_Bind, "CanvasItemMaterial", "get_particles_anim_loop", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Particles_Anim_Loop;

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
      Get_Shader_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Shader_Rid;
      procedure Get_Shader_Rid_Thunk
        is new Godot.Virtuals.Material.Get_Shader_Rid
          (Extended, Get_Shader_Rid_Callback);
      Get_Shader_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := Get_Shader_Mode;
      procedure Get_Shader_Mode_Thunk
        is new Godot.Virtuals.Material.Get_Shader_Mode
          (Extended, Get_Shader_Mode_Callback);
      Can_Do_Next_Pass_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Do_Next_Pass;
      procedure Can_Do_Next_Pass_Thunk
        is new Godot.Virtuals.Material.Can_Do_Next_Pass
          (Extended, Can_Do_Next_Pass_Callback);
      Can_Use_Render_Priority_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Use_Render_Priority;
      procedure Can_Use_Render_Priority_Thunk
        is new Godot.Virtuals.Material.Can_Use_Render_Priority
          (Extended, Can_Use_Render_Priority_Callback);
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
         Class := Registry.New_Class (Name, "CanvasItemMaterial", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Shader_Rid /= null then
            Registry.Add_Virtual (Class, "_get_shader_rid", Get_Shader_Rid_Thunk'Unrestricted_Access);
         end if;
         if Get_Shader_Mode /= null then
            Registry.Add_Virtual (Class, "_get_shader_mode", Get_Shader_Mode_Thunk'Unrestricted_Access);
         end if;
         if Can_Do_Next_Pass /= null then
            Registry.Add_Virtual (Class, "_can_do_next_pass", Can_Do_Next_Pass_Thunk'Unrestricted_Access);
         end if;
         if Can_Use_Render_Priority /= null then
            Registry.Add_Virtual (Class, "_can_use_render_priority", Can_Use_Render_Priority_Thunk'Unrestricted_Access);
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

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

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CanvasItemMaterial", Godot.CanvasItemMaterial.CanvasItemMaterial'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.CanvasItemMaterial;
