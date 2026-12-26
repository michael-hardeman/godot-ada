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

package body Godot.Gradient is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Gradient.Gradient do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Gradient'Class is
   begin
      return Gradient'Class (Runtime.Construct_Object ("Gradient", Gradient'Tag));
   end Create;

   Add_Point_Bind : Runtime.Method_Cache;

   procedure Add_Point
     (Self        : Godot.Gradient.Gradient;
      Offset      : Float;
      Color_Value : Godot.Color) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Point_Bind, "Gradient", "add_point", 3629403827, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Add_Point;

   Remove_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Point (Self : Godot.Gradient.Gradient; Point : Integer) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
   begin
      Runtime.Call (Remove_Point_Bind, "Gradient", "remove_point", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Argument'Address], System.Null_Address);
   end Remove_Point;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset
     (Self   : Godot.Gradient.Gradient;
      Point  : Integer;
      Offset : Float) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Offset_Bind, "Gradient", "set_offset", 1602489585, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.Gradient.Gradient; Point : Integer) return Float is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Offset_Bind, "Gradient", "get_offset", 4025615559, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Offset;

   Reverse_Value_Bind : Runtime.Method_Cache;

   procedure Reverse_Value (Self : Godot.Gradient.Gradient) is
   begin
      Runtime.Call (Reverse_Value_Bind, "Gradient", "reverse", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color
     (Self        : Godot.Gradient.Gradient;
      Point       : Integer;
      Color_Value : Godot.Color) is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "Gradient", "set_color", 2878471219, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color (Self : Godot.Gradient.Gradient; Point : Integer) return Godot.Color is
      Point_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "Gradient", "get_color", 2624840992, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Argument'Address], Result'Address);
      return Result;
   end Get_Color;

   Sample_Bind : Runtime.Method_Cache;

   function Sample (Self : Godot.Gradient.Gradient; Offset : Float) return Godot.Color is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Sample_Bind, "Gradient", "sample", 1250405064, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], Result'Address);
      return Result;
   end Sample;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.Gradient.Gradient) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "Gradient", "get_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Point_Count;

   Set_Offsets_Bind : Runtime.Method_Cache;

   procedure Set_Offsets (Self : Godot.Gradient.Gradient; Offsets : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Offsets_Bind, "Gradient", "set_offsets", 2899603908, Runtime.Not_Null (Godot.Handle (Self)),
         [Offsets.Value.Native'Address], System.Null_Address);
   end Set_Offsets;

   Get_Offsets_Bind : Runtime.Method_Cache;

   function Get_Offsets (Self : Godot.Gradient.Gradient) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Offsets_Bind, "Gradient", "get_offsets", 675695659, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Offsets;

   Set_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Colors (Self : Godot.Gradient.Gradient; Colors : Godot.PackedColorArray) is
   begin
      Runtime.Call (Set_Colors_Bind, "Gradient", "set_colors", 3546319833, Runtime.Not_Null (Godot.Handle (Self)),
         [Colors.Value.Native'Address], System.Null_Address);
   end Set_Colors;

   Get_Colors_Bind : Runtime.Method_Cache;

   function Get_Colors (Self : Godot.Gradient.Gradient) return Godot.PackedColorArray is
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call (Get_Colors_Bind, "Gradient", "get_colors", 1392750486, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Colors;

   Set_Interpolation_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Interpolation_Mode
     (Self               : Godot.Gradient.Gradient;
      Interpolation_Mode : Godot.Gradient.InterpolationMode) is
      Interpolation_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Gradient.InterpolationMode'Enum_Rep (Interpolation_Mode);
   begin
      Runtime.Call (Set_Interpolation_Mode_Bind, "Gradient", "set_interpolation_mode", 1971444490,
         Runtime.Not_Null (Godot.Handle (Self)), [Interpolation_Mode_Argument'Address], System.Null_Address);
   end Set_Interpolation_Mode;

   Get_Interpolation_Mode_Bind : Runtime.Method_Cache;

   function Get_Interpolation_Mode (Self : Godot.Gradient.Gradient) return Godot.Gradient.InterpolationMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interpolation_Mode_Bind, "Gradient", "get_interpolation_mode", 3674172981,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.InterpolationMode'Enum_Val (Result);
   end Get_Interpolation_Mode;

   Set_Interpolation_Color_Space_Bind : Runtime.Method_Cache;

   procedure Set_Interpolation_Color_Space
     (Self                      : Godot.Gradient.Gradient;
      Interpolation_Color_Space : Godot.Gradient.ColorSpace) is
      Interpolation_Color_Space_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Gradient.ColorSpace'Enum_Rep (Interpolation_Color_Space);
   begin
      Runtime.Call (Set_Interpolation_Color_Space_Bind, "Gradient", "set_interpolation_color_space", 3685995981,
         Runtime.Not_Null (Godot.Handle (Self)), [Interpolation_Color_Space_Argument'Address], System.Null_Address);
   end Set_Interpolation_Color_Space;

   Get_Interpolation_Color_Space_Bind : Runtime.Method_Cache;

   function Get_Interpolation_Color_Space (Self : Godot.Gradient.Gradient) return Godot.Gradient.ColorSpace is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interpolation_Color_Space_Bind, "Gradient", "get_interpolation_color_space", 1538296000,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.ColorSpace'Enum_Val (Result);
   end Get_Interpolation_Color_Space;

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
         Class := Registry.New_Class (Name, "Gradient", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Gradient", Godot.Gradient.Gradient'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Gradient;
