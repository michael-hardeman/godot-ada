--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Virtuals;
with Godot.VisualShader;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.VisualShaderNodeCustom;

package body Godot.VisualShaderNodeCustom is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeCustom.VisualShaderNodeCustom do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeCustom'Class is
   begin
      return VisualShaderNodeCustom'Class (Runtime.Construct_Object ("VisualShaderNodeCustom",
        VisualShaderNodeCustom'Tag));
   end Create;

   Get_Option_Index_Bind : Runtime.Method_Cache;

   function Get_Option_Index
     (Self   : Godot.VisualShaderNodeCustom.VisualShaderNodeCustom;
      Option : Integer) return Integer is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Option_Index_Bind, "VisualShaderNodeCustom", "get_option_index", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Option_Index;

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
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Name
          (Extended, Get_Name_Callback);
      Get_Description_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Description;
      procedure Get_Description_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Description
          (Extended, Get_Description_Callback);
      Get_Category_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Category;
      procedure Get_Category_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Category
          (Extended, Get_Category_Callback);
      Get_Return_Icon_Type_Callback :
        access function
          (Self : in out Extended)
          return Godot.VisualShaderNode.PortType := Get_Return_Icon_Type;
      procedure Get_Return_Icon_Type_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Return_Icon_Type
          (Extended, Get_Return_Icon_Type_Callback);
      Get_Input_Port_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Input_Port_Count;
      procedure Get_Input_Port_Count_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Count
          (Extended, Get_Input_Port_Count_Callback);
      Get_Input_Port_Type_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := Get_Input_Port_Type;
      procedure Get_Input_Port_Type_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Type
          (Extended, Get_Input_Port_Type_Callback);
      Get_Input_Port_Name_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := Get_Input_Port_Name;
      procedure Get_Input_Port_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Name
          (Extended, Get_Input_Port_Name_Callback);
      Get_Input_Port_Default_Value_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.Variant := Get_Input_Port_Default_Value;
      procedure Get_Input_Port_Default_Value_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Default_Value
          (Extended, Get_Input_Port_Default_Value_Callback);
      Get_Default_Input_Port_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.VisualShaderNode.PortType)
          return Integer := Get_Default_Input_Port;
      procedure Get_Default_Input_Port_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Default_Input_Port
          (Extended, Get_Default_Input_Port_Callback);
      Get_Output_Port_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Output_Port_Count;
      procedure Get_Output_Port_Count_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Output_Port_Count
          (Extended, Get_Output_Port_Count_Callback);
      Get_Output_Port_Type_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := Get_Output_Port_Type;
      procedure Get_Output_Port_Type_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Output_Port_Type
          (Extended, Get_Output_Port_Type_Callback);
      Get_Output_Port_Name_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := Get_Output_Port_Name;
      procedure Get_Output_Port_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Output_Port_Name
          (Extended, Get_Output_Port_Name_Callback);
      Get_Property_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Property_Count;
      procedure Get_Property_Count_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Count
          (Extended, Get_Property_Count_Callback);
      Get_Property_Name_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GString := Get_Property_Name;
      procedure Get_Property_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Name
          (Extended, Get_Property_Name_Callback);
      Get_Property_Default_Index_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Get_Property_Default_Index;
      procedure Get_Property_Default_Index_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Default_Index
          (Extended, Get_Property_Default_Index_Callback);
      Get_Property_Options_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.PackedStringArray := Get_Property_Options;
      procedure Get_Property_Options_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Options
          (Extended, Get_Property_Options_Callback);
      Get_Code_Callback :
        access function
          (Self        : in out Extended;
           Input_Vars  : Godot.GArray;
           Output_Vars : Godot.GArray;
           Mode_Value  : Godot.Shader.Mode;
           Type_Value  : Godot.VisualShader.Type_Kind)
          return Godot.GString := Get_Code;
      procedure Get_Code_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Code
          (Extended, Get_Code_Callback);
      Get_Func_Code_Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Godot.GString := Get_Func_Code;
      procedure Get_Func_Code_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Func_Code
          (Extended, Get_Func_Code_Callback);
      Get_Global_Code_Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode)
          return Godot.GString := Get_Global_Code;
      procedure Get_Global_Code_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Global_Code
          (Extended, Get_Global_Code_Callback);
      Is_Highend_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Highend;
      procedure Is_Highend_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Is_Highend
          (Extended, Is_Highend_Callback);
      Is_Available_Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Boolean := Is_Available;
      procedure Is_Available_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Is_Available
          (Extended, Is_Available_Callback);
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
         Class := Registry.New_Class (Name, "VisualShaderNodeCustom", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Name /= null then
            Registry.Add_Virtual (Class, "_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Description /= null then
            Registry.Add_Virtual (Class, "_get_description", Get_Description_Thunk'Unrestricted_Access);
         end if;
         if Get_Category /= null then
            Registry.Add_Virtual (Class, "_get_category", Get_Category_Thunk'Unrestricted_Access);
         end if;
         if Get_Return_Icon_Type /= null then
            Registry.Add_Virtual (Class, "_get_return_icon_type", Get_Return_Icon_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Count /= null then
            Registry.Add_Virtual (Class, "_get_input_port_count", Get_Input_Port_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Type /= null then
            Registry.Add_Virtual (Class, "_get_input_port_type", Get_Input_Port_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Name /= null then
            Registry.Add_Virtual (Class, "_get_input_port_name", Get_Input_Port_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Default_Value /= null then
            Registry.Add_Virtual (Class, "_get_input_port_default_value",
              Get_Input_Port_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Get_Default_Input_Port /= null then
            Registry.Add_Virtual (Class, "_get_default_input_port", Get_Default_Input_Port_Thunk'Unrestricted_Access);
         end if;
         if Get_Output_Port_Count /= null then
            Registry.Add_Virtual (Class, "_get_output_port_count", Get_Output_Port_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Output_Port_Type /= null then
            Registry.Add_Virtual (Class, "_get_output_port_type", Get_Output_Port_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Output_Port_Name /= null then
            Registry.Add_Virtual (Class, "_get_output_port_name", Get_Output_Port_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Count /= null then
            Registry.Add_Virtual (Class, "_get_property_count", Get_Property_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Name /= null then
            Registry.Add_Virtual (Class, "_get_property_name", Get_Property_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Default_Index /= null then
            Registry.Add_Virtual (Class, "_get_property_default_index",
              Get_Property_Default_Index_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Options /= null then
            Registry.Add_Virtual (Class, "_get_property_options", Get_Property_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Code /= null then
            Registry.Add_Virtual (Class, "_get_code", Get_Code_Thunk'Unrestricted_Access);
         end if;
         if Get_Func_Code /= null then
            Registry.Add_Virtual (Class, "_get_func_code", Get_Func_Code_Thunk'Unrestricted_Access);
         end if;
         if Get_Global_Code /= null then
            Registry.Add_Virtual (Class, "_get_global_code", Get_Global_Code_Thunk'Unrestricted_Access);
         end if;
         if Is_Highend /= null then
            Registry.Add_Virtual (Class, "_is_highend", Is_Highend_Thunk'Unrestricted_Access);
         end if;
         if Is_Available /= null then
            Registry.Add_Virtual (Class, "_is_available", Is_Available_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("VisualShaderNodeCustom", Godot.VisualShaderNodeCustom.VisualShaderNodeCustom'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeCustom;
