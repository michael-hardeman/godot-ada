--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Control;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorInspectorPlugin;

package body Godot.EditorInspectorPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorInspectorPlugin.EditorInspectorPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorInspectorPlugin'Class is
   begin
      return EditorInspectorPlugin'Class (Runtime.Construct_Object ("EditorInspectorPlugin",
        EditorInspectorPlugin'Tag));
   end Create;

   Add_Custom_Control_Bind : Runtime.Method_Cache;

   procedure Add_Custom_Control
     (Self          : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Control_Value : Godot.Control.Control'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Add_Custom_Control_Bind, "EditorInspectorPlugin", "add_custom_control", 1496901182,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address], System.Null_Address);
   end Add_Custom_Control;

   Add_Property_Editor_Bind : Runtime.Method_Cache;

   procedure Add_Property_Editor
     (Self       : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Property   : Godot.GString;
      Editor     : Godot.Control.Control'Class;
      Add_To_End : Boolean := False;
      Label      : Godot.GString := "") is
      Editor_Argument : aliased constant System.Address := Godot.Handle (Editor);
      Add_To_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Add_To_End);
   begin
      Runtime.Call (Add_Property_Editor_Bind, "EditorInspectorPlugin", "add_property_editor", 2042698479,
         Runtime.Not_Null (Godot.Handle (Self)), [Property.Value.Native'Address, Editor_Argument'Address,
         Add_To_End_Argument'Address, Label.Value.Native'Address], System.Null_Address);
   end Add_Property_Editor;

   Add_Property_Editor_For_Multiple_Properties_Bind : Runtime.Method_Cache;

   procedure Add_Property_Editor_For_Multiple_Properties
     (Self       : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Label      : Godot.GString;
      Properties : Godot.PackedStringArray;
      Editor     : Godot.Control.Control'Class) is
      Editor_Argument : aliased constant System.Address := Godot.Handle (Editor);
   begin
      Runtime.Call (Add_Property_Editor_For_Multiple_Properties_Bind, "EditorInspectorPlugin",
         "add_property_editor_for_multiple_properties", 788598683, Runtime.Not_Null (Godot.Handle (Self)),
         [Label.Value.Native'Address, Properties.Value.Native'Address, Editor_Argument'Address], System.Null_Address);
   end Add_Property_Editor_For_Multiple_Properties;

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
      Can_Handle_Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := Can_Handle;
      procedure Can_Handle_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Can_Handle
          (Extended, Can_Handle_Callback);
      Parse_Begin_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := Parse_Begin;
      procedure Parse_Begin_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Begin
          (Extended, Parse_Begin_Callback);
      Parse_Category_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Category     : Godot.GString) := Parse_Category;
      procedure Parse_Category_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Category
          (Extended, Parse_Category_Callback);
      Parse_Group_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Group        : Godot.GString) := Parse_Group;
      procedure Parse_Group_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Group
          (Extended, Parse_Group_Callback);
      Parse_Property_Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Type_Value   : Godot.Variant_Type;
           Name         : Godot.GString;
           Hint_Type    : Godot.Global_Scope.PropertyHint;
           Hint_String  : Godot.GString;
           Usage_Flags  : Godot.Global_Scope.PropertyUsageFlags;
           Wide         : Boolean)
          return Boolean := Parse_Property;
      procedure Parse_Property_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Property
          (Extended, Parse_Property_Callback);
      Parse_End_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := Parse_End;
      procedure Parse_End_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_End
          (Extended, Parse_End_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorInspectorPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Can_Handle /= null then
            Registry.Add_Virtual (Class, "_can_handle", Can_Handle_Thunk'Unrestricted_Access);
         end if;
         if Parse_Begin /= null then
            Registry.Add_Virtual (Class, "_parse_begin", Parse_Begin_Thunk'Unrestricted_Access);
         end if;
         if Parse_Category /= null then
            Registry.Add_Virtual (Class, "_parse_category", Parse_Category_Thunk'Unrestricted_Access);
         end if;
         if Parse_Group /= null then
            Registry.Add_Virtual (Class, "_parse_group", Parse_Group_Thunk'Unrestricted_Access);
         end if;
         if Parse_Property /= null then
            Registry.Add_Virtual (Class, "_parse_property", Parse_Property_Thunk'Unrestricted_Access);
         end if;
         if Parse_End /= null then
            Registry.Add_Virtual (Class, "_parse_end", Parse_End_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("EditorInspectorPlugin", Godot.EditorInspectorPlugin.EditorInspectorPlugin'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorInspectorPlugin;
