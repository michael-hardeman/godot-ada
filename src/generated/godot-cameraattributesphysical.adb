--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.CameraAttributesPhysical is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraAttributesPhysical.CameraAttributesPhysical do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CameraAttributesPhysical'Class is
   begin
      return CameraAttributesPhysical'Class (Runtime.Construct_Object ("CameraAttributesPhysical",
        CameraAttributesPhysical'Tag));
   end Create;

   Set_Aperture_Bind : Runtime.Method_Cache;

   procedure Set_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Aperture : Float) is
      Aperture_Argument : aliased constant Long_Float := Long_Float (Aperture);
   begin
      Runtime.Call (Set_Aperture_Bind, "CameraAttributesPhysical", "set_aperture", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Aperture_Argument'Address], System.Null_Address);
   end Set_Aperture;

   Get_Aperture_Bind : Runtime.Method_Cache;

   function Get_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Aperture_Bind, "CameraAttributesPhysical", "get_aperture", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Aperture;

   Set_Shutter_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Shutter_Speed
     (Self          : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Shutter_Speed : Float) is
      Shutter_Speed_Argument : aliased constant Long_Float := Long_Float (Shutter_Speed);
   begin
      Runtime.Call (Set_Shutter_Speed_Bind, "CameraAttributesPhysical", "set_shutter_speed", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Shutter_Speed_Argument'Address], System.Null_Address);
   end Set_Shutter_Speed;

   Get_Shutter_Speed_Bind : Runtime.Method_Cache;

   function Get_Shutter_Speed (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Shutter_Speed_Bind, "CameraAttributesPhysical", "get_shutter_speed", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Shutter_Speed;

   Set_Focal_Length_Bind : Runtime.Method_Cache;

   procedure Set_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Focal_Length : Float) is
      Focal_Length_Argument : aliased constant Long_Float := Long_Float (Focal_Length);
   begin
      Runtime.Call (Set_Focal_Length_Bind, "CameraAttributesPhysical", "set_focal_length", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Focal_Length_Argument'Address], System.Null_Address);
   end Set_Focal_Length;

   Get_Focal_Length_Bind : Runtime.Method_Cache;

   function Get_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Focal_Length_Bind, "CameraAttributesPhysical", "get_focal_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Focal_Length;

   Set_Focus_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Focus_Distance
     (Self           : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Focus_Distance : Float) is
      Focus_Distance_Argument : aliased constant Long_Float := Long_Float (Focus_Distance);
   begin
      Runtime.Call (Set_Focus_Distance_Bind, "CameraAttributesPhysical", "set_focus_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Focus_Distance_Argument'Address], System.Null_Address);
   end Set_Focus_Distance;

   Get_Focus_Distance_Bind : Runtime.Method_Cache;

   function Get_Focus_Distance (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Focus_Distance_Bind, "CameraAttributesPhysical", "get_focus_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Focus_Distance;

   Set_Near_Bind : Runtime.Method_Cache;

   procedure Set_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Near : Float) is
      Near_Argument : aliased constant Long_Float := Long_Float (Near);
   begin
      Runtime.Call (Set_Near_Bind, "CameraAttributesPhysical", "set_near", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Near_Argument'Address], System.Null_Address);
   end Set_Near;

   Get_Near_Bind : Runtime.Method_Cache;

   function Get_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Near_Bind, "CameraAttributesPhysical", "get_near", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Near;

   Set_Far_Bind : Runtime.Method_Cache;

   procedure Set_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Far : Float) is
      Far_Argument : aliased constant Long_Float := Long_Float (Far);
   begin
      Runtime.Call (Set_Far_Bind, "CameraAttributesPhysical", "set_far", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Far_Argument'Address], System.Null_Address);
   end Set_Far;

   Get_Far_Bind : Runtime.Method_Cache;

   function Get_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Far_Bind, "CameraAttributesPhysical", "get_far", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Far;

   Get_Fov_Bind : Runtime.Method_Cache;

   function Get_Fov (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fov_Bind, "CameraAttributesPhysical", "get_fov", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fov;

   Set_Auto_Exposure_Max_Exposure_Value_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Max_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Max : Float) is
      Exposure_Value_Max_Argument : aliased constant Long_Float := Long_Float (Exposure_Value_Max);
   begin
      Runtime.Call (Set_Auto_Exposure_Max_Exposure_Value_Bind, "CameraAttributesPhysical",
         "set_auto_exposure_max_exposure_value", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Exposure_Value_Max_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Max_Exposure_Value;

   Get_Auto_Exposure_Max_Exposure_Value_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Max_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Max_Exposure_Value_Bind, "CameraAttributesPhysical",
         "get_auto_exposure_max_exposure_value", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Max_Exposure_Value;

   Set_Auto_Exposure_Min_Exposure_Value_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Min_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Min : Float) is
      Exposure_Value_Min_Argument : aliased constant Long_Float := Long_Float (Exposure_Value_Min);
   begin
      Runtime.Call (Set_Auto_Exposure_Min_Exposure_Value_Bind, "CameraAttributesPhysical",
         "set_auto_exposure_min_exposure_value", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Exposure_Value_Min_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Min_Exposure_Value;

   Get_Auto_Exposure_Min_Exposure_Value_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Min_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Min_Exposure_Value_Bind, "CameraAttributesPhysical",
         "get_auto_exposure_min_exposure_value", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Min_Exposure_Value;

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
         Class := Registry.New_Class (Name, "CameraAttributesPhysical", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("CameraAttributesPhysical", Godot.CameraAttributesPhysical.CameraAttributesPhysical'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.CameraAttributesPhysical;
