--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Noise is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Noise.Noise do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Noise_1d_Bind : Runtime.Method_Cache;

   function Get_Noise_1d (Self : Godot.Noise.Noise; X : Float) return Float is
      X_Argument : aliased constant Long_Float := Long_Float (X);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Noise_1d_Bind, "Noise", "get_noise_1d", 3919130443, Runtime.Not_Null (Godot.Handle (Self)),
         [X_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Noise_1d;

   Get_Noise_2d_Bind : Runtime.Method_Cache;

   function Get_Noise_2d
     (Self : Godot.Noise.Noise;
      X    : Float;
      Y    : Float) return Float is
      X_Argument : aliased constant Long_Float := Long_Float (X);
      Y_Argument : aliased constant Long_Float := Long_Float (Y);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Noise_2d_Bind, "Noise", "get_noise_2d", 2753205203, Runtime.Not_Null (Godot.Handle (Self)),
         [X_Argument'Address, Y_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Noise_2d;

   Get_Noise_2dv_Bind : Runtime.Method_Cache;

   function Get_Noise_2dv (Self : Godot.Noise.Noise; V : Godot.Vector2) return Float is
      V_Argument : aliased constant Godot.Vector2 := V;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Noise_2dv_Bind, "Noise", "get_noise_2dv", 2276447920, Runtime.Not_Null (Godot.Handle (Self)),
         [V_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Noise_2dv;

   Get_Noise_3d_Bind : Runtime.Method_Cache;

   function Get_Noise_3d
     (Self : Godot.Noise.Noise;
      X    : Float;
      Y    : Float;
      Z    : Float) return Float is
      X_Argument : aliased constant Long_Float := Long_Float (X);
      Y_Argument : aliased constant Long_Float := Long_Float (Y);
      Z_Argument : aliased constant Long_Float := Long_Float (Z);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Noise_3d_Bind, "Noise", "get_noise_3d", 973811851, Runtime.Not_Null (Godot.Handle (Self)),
         [X_Argument'Address, Y_Argument'Address, Z_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Noise_3d;

   Get_Noise_3dv_Bind : Runtime.Method_Cache;

   function Get_Noise_3dv (Self : Godot.Noise.Noise; V : Godot.Vector3) return Float is
      V_Argument : aliased constant Godot.Vector3 := V;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Noise_3dv_Bind, "Noise", "get_noise_3dv", 1109078154, Runtime.Not_Null (Godot.Handle (Self)),
         [V_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Noise_3dv;

   Get_Image_Bind : Runtime.Method_Cache;

   function Get_Image
     (Self        : Godot.Noise.Noise;
      Width       : Integer;
      Height      : Integer;
      Invert      : Boolean := False;
      In_3d_Space : Boolean := False;
      Normalize   : Boolean := True) return Godot.Image.Image'Class is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
      In_3d_Space_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (In_3d_Space);
      Normalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Image_Bind, "Noise", "get_image", 3180683109, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address, Height_Argument'Address, Invert_Argument'Address, In_3d_Space_Argument'Address,
         Normalize_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Get_Image;

   Get_Seamless_Image_Bind : Runtime.Method_Cache;

   function Get_Seamless_Image
     (Self        : Godot.Noise.Noise;
      Width       : Integer;
      Height      : Integer;
      Invert      : Boolean := False;
      In_3d_Space : Boolean := False;
      Skirt       : Float := 0.1;
      Normalize   : Boolean := True) return Godot.Image.Image'Class is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
      In_3d_Space_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (In_3d_Space);
      Skirt_Argument : aliased constant Long_Float := Long_Float (Skirt);
      Normalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Seamless_Image_Bind, "Noise", "get_seamless_image", 2770743602,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address, Height_Argument'Address,
         Invert_Argument'Address, In_3d_Space_Argument'Address, Skirt_Argument'Address, Normalize_Argument'Address],
         Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Get_Seamless_Image;

   Get_Image_3d_Bind : Runtime.Method_Cache;

   function Get_Image_3d
     (Self      : Godot.Noise.Noise;
      Width     : Integer;
      Height    : Integer;
      Depth     : Integer;
      Invert    : Boolean := False;
      Normalize : Boolean := True) return Godot.GArray is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
      Normalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Image_3d_Bind, "Noise", "get_image_3d", 3977814329, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address, Height_Argument'Address, Depth_Argument'Address, Invert_Argument'Address,
         Normalize_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Image_3d;

   Get_Seamless_Image_3d_Bind : Runtime.Method_Cache;

   function Get_Seamless_Image_3d
     (Self      : Godot.Noise.Noise;
      Width     : Integer;
      Height    : Integer;
      Depth     : Integer;
      Invert    : Boolean := False;
      Skirt     : Float := 0.1;
      Normalize : Boolean := True) return Godot.GArray is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
      Skirt_Argument : aliased constant Long_Float := Long_Float (Skirt);
      Normalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Seamless_Image_3d_Bind, "Noise", "get_seamless_image_3d", 451006340,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address, Height_Argument'Address,
         Depth_Argument'Address, Invert_Argument'Address, Skirt_Argument'Address, Normalize_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Seamless_Image_3d;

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
         Class := Registry.New_Class (Name, "Noise", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Noise", Godot.Noise.Noise'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Noise;
