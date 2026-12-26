--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingServer;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RenderSceneBuffersConfiguration is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RenderSceneBuffersConfiguration'Class is
   begin
      return RenderSceneBuffersConfiguration'Class (Runtime.Construct_Object ("RenderSceneBuffersConfiguration",
        RenderSceneBuffersConfiguration'Tag));
   end Create;

   Get_Render_Target_Bind : Runtime.Method_Cache;

   function Get_Render_Target
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Render_Target_Bind, "RenderSceneBuffersConfiguration", "get_render_target", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Render_Target;

   Set_Render_Target_Bind : Runtime.Method_Cache;

   procedure Set_Render_Target
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Render_Target : Godot.RID) is
      Render_Target_Argument : aliased constant Godot.RID := Render_Target;
   begin
      Runtime.Call (Set_Render_Target_Bind, "RenderSceneBuffersConfiguration", "set_render_target", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Render_Target_Argument'Address], System.Null_Address);
   end Set_Render_Target;

   Get_Internal_Size_Bind : Runtime.Method_Cache;

   function Get_Internal_Size
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Internal_Size_Bind, "RenderSceneBuffersConfiguration", "get_internal_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Internal_Size;

   Set_Internal_Size_Bind : Runtime.Method_Cache;

   procedure Set_Internal_Size
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Internal_Size : Godot.Vector2i) is
      Internal_Size_Argument : aliased constant Godot.Vector2i := Internal_Size;
   begin
      Runtime.Call (Set_Internal_Size_Bind, "RenderSceneBuffersConfiguration", "set_internal_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Internal_Size_Argument'Address], System.Null_Address);
   end Set_Internal_Size;

   Get_Target_Size_Bind : Runtime.Method_Cache;

   function Get_Target_Size
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Target_Size_Bind, "RenderSceneBuffersConfiguration", "get_target_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Target_Size;

   Set_Target_Size_Bind : Runtime.Method_Cache;

   procedure Set_Target_Size
     (Self        : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Target_Size : Godot.Vector2i) is
      Target_Size_Argument : aliased constant Godot.Vector2i := Target_Size;
   begin
      Runtime.Call (Set_Target_Size_Bind, "RenderSceneBuffersConfiguration", "set_target_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Size_Argument'Address], System.Null_Address);
   end Set_Target_Size;

   Get_View_Count_Bind : Runtime.Method_Cache;

   function Get_View_Count
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Count_Bind, "RenderSceneBuffersConfiguration", "get_view_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_View_Count;

   Set_View_Count_Bind : Runtime.Method_Cache;

   procedure Set_View_Count
     (Self       : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      View_Count : Interfaces.Unsigned_32) is
      View_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View_Count);
   begin
      Runtime.Call (Set_View_Count_Bind, "RenderSceneBuffersConfiguration", "set_view_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [View_Count_Argument'Address], System.Null_Address);
   end Set_View_Count;

   Get_Scaling_3d_Mode_Bind : Runtime.Method_Cache;

   function Get_Scaling_3d_Mode
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportScaling3DMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scaling_3d_Mode_Bind, "RenderSceneBuffersConfiguration", "get_scaling_3d_mode", 976778074,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportScaling3DMode'Enum_Val (Result);
   end Get_Scaling_3d_Mode;

   Set_Scaling_3d_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Scaling_3d_Mode
     (Self            : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Scaling_3d_Mode : Godot.RenderingServer.ViewportScaling3DMode) is
      Scaling_3d_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportScaling3DMode'Enum_Rep (Scaling_3d_Mode);
   begin
      Runtime.Call (Set_Scaling_3d_Mode_Bind, "RenderSceneBuffersConfiguration", "set_scaling_3d_mode", 447477857,
         Runtime.Not_Null (Godot.Handle (Self)), [Scaling_3d_Mode_Argument'Address], System.Null_Address);
   end Set_Scaling_3d_Mode;

   Get_Msaa_3d_Bind : Runtime.Method_Cache;

   function Get_Msaa_3d
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportMSAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msaa_3d_Bind, "RenderSceneBuffersConfiguration", "get_msaa_3d", 3109158617,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportMSAA'Enum_Val (Result);
   end Get_Msaa_3d;

   Set_Msaa_3d_Bind : Runtime.Method_Cache;

   procedure Set_Msaa_3d
     (Self    : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Msaa_3d : Godot.RenderingServer.ViewportMSAA) is
      Msaa_3d_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportMSAA'Enum_Rep (Msaa_3d);
   begin
      Runtime.Call (Set_Msaa_3d_Bind, "RenderSceneBuffersConfiguration", "set_msaa_3d", 3952630748,
         Runtime.Not_Null (Godot.Handle (Self)), [Msaa_3d_Argument'Address], System.Null_Address);
   end Set_Msaa_3d;

   Get_Screen_Space_Aa_Bind : Runtime.Method_Cache;

   function Get_Screen_Space_Aa
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportScreenSpaceAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_Space_Aa_Bind, "RenderSceneBuffersConfiguration", "get_screen_space_aa", 641513172,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportScreenSpaceAA'Enum_Val (Result);
   end Get_Screen_Space_Aa;

   Set_Screen_Space_Aa_Bind : Runtime.Method_Cache;

   procedure Set_Screen_Space_Aa
     (Self            : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Screen_Space_Aa : Godot.RenderingServer.ViewportScreenSpaceAA) is
      Screen_Space_Aa_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportScreenSpaceAA'Enum_Rep (Screen_Space_Aa);
   begin
      Runtime.Call (Set_Screen_Space_Aa_Bind, "RenderSceneBuffersConfiguration", "set_screen_space_aa", 139543108,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Space_Aa_Argument'Address], System.Null_Address);
   end Set_Screen_Space_Aa;

   Get_Fsr_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Fsr_Sharpness
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fsr_Sharpness_Bind, "RenderSceneBuffersConfiguration", "get_fsr_sharpness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fsr_Sharpness;

   Set_Fsr_Sharpness_Bind : Runtime.Method_Cache;

   procedure Set_Fsr_Sharpness
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Fsr_Sharpness : Float) is
      Fsr_Sharpness_Argument : aliased constant Long_Float := Long_Float (Fsr_Sharpness);
   begin
      Runtime.Call (Set_Fsr_Sharpness_Bind, "RenderSceneBuffersConfiguration", "set_fsr_sharpness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Fsr_Sharpness_Argument'Address], System.Null_Address);
   end Set_Fsr_Sharpness;

   Get_Texture_Mipmap_Bias_Bind : Runtime.Method_Cache;

   function Get_Texture_Mipmap_Bias
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Texture_Mipmap_Bias_Bind, "RenderSceneBuffersConfiguration", "get_texture_mipmap_bias",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Texture_Mipmap_Bias;

   Set_Texture_Mipmap_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Mipmap_Bias
     (Self                : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Texture_Mipmap_Bias : Float) is
      Texture_Mipmap_Bias_Argument : aliased constant Long_Float := Long_Float (Texture_Mipmap_Bias);
   begin
      Runtime.Call (Set_Texture_Mipmap_Bias_Bind, "RenderSceneBuffersConfiguration", "set_texture_mipmap_bias",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Texture_Mipmap_Bias_Argument'Address],
         System.Null_Address);
   end Set_Texture_Mipmap_Bias;

   Get_Anisotropic_Filtering_Level_Bind : Runtime.Method_Cache;

   function Get_Anisotropic_Filtering_Level
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportAnisotropicFiltering is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Anisotropic_Filtering_Level_Bind, "RenderSceneBuffersConfiguration",
         "get_anisotropic_filtering_level", 1617414954, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.RenderingServer.ViewportAnisotropicFiltering'Enum_Val (Result);
   end Get_Anisotropic_Filtering_Level;

   Set_Anisotropic_Filtering_Level_Bind : Runtime.Method_Cache;

   procedure Set_Anisotropic_Filtering_Level
     (Self                        : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Anisotropic_Filtering_Level : Godot.RenderingServer.ViewportAnisotropicFiltering) is
      Anisotropic_Filtering_Level_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportAnisotropicFiltering'Enum_Rep (Anisotropic_Filtering_Level);
   begin
      Runtime.Call (Set_Anisotropic_Filtering_Level_Bind, "RenderSceneBuffersConfiguration",
         "set_anisotropic_filtering_level", 2559658741, Runtime.Not_Null (Godot.Handle (Self)),
         [Anisotropic_Filtering_Level_Argument'Address], System.Null_Address);
   end Set_Anisotropic_Filtering_Level;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RenderSceneBuffersConfiguration", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("RenderSceneBuffersConfiguration",
        Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RenderSceneBuffersConfiguration;
