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
with Godot.Virtuals.SyntaxHighlighter;

package body Godot.CodeHighlighter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CodeHighlighter.CodeHighlighter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CodeHighlighter'Class is
   begin
      return CodeHighlighter'Class (Runtime.Construct_Object ("CodeHighlighter", CodeHighlighter'Tag));
   end Create;

   Add_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Add_Keyword_Color
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Keyword     : Godot.GString;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Keyword_Color_Bind, "CodeHighlighter", "add_keyword_color", 1636512886,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Add_Keyword_Color;

   Remove_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Remove_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString) is
   begin
      Runtime.Call (Remove_Keyword_Color_Bind, "CodeHighlighter", "remove_keyword_color", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address], System.Null_Address);
   end Remove_Keyword_Color;

   Has_Keyword_Color_Bind : Runtime.Method_Cache;

   function Has_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Keyword_Color_Bind, "CodeHighlighter", "has_keyword_color", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Keyword_Color;

   Get_Keyword_Color_Bind : Runtime.Method_Cache;

   function Get_Keyword_Color
     (Self    : Godot.CodeHighlighter.CodeHighlighter;
      Keyword : Godot.GString) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Keyword_Color_Bind, "CodeHighlighter", "get_keyword_color", 3855908743,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address], Result'Address);
      return Result;
   end Get_Keyword_Color;

   Set_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter; Keywords : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Keyword_Colors_Bind, "CodeHighlighter", "set_keyword_colors", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Keywords.Value.Native'Address], System.Null_Address);
   end Set_Keyword_Colors;

   Clear_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Clear_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) is
   begin
      Runtime.Call (Clear_Keyword_Colors_Bind, "CodeHighlighter", "clear_keyword_colors", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Keyword_Colors;

   Get_Keyword_Colors_Bind : Runtime.Method_Cache;

   function Get_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Keyword_Colors_Bind, "CodeHighlighter", "get_keyword_colors", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Keyword_Colors;

   Add_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Add_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString;
      Color_Value    : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Member_Keyword_Color_Bind, "CodeHighlighter", "add_member_keyword_color", 1636512886,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Add_Member_Keyword_Color;

   Remove_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Remove_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) is
   begin
      Runtime.Call (Remove_Member_Keyword_Color_Bind, "CodeHighlighter", "remove_member_keyword_color", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], System.Null_Address);
   end Remove_Member_Keyword_Color;

   Has_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   function Has_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Member_Keyword_Color_Bind, "CodeHighlighter", "has_member_keyword_color", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Member_Keyword_Color;

   Get_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   function Get_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Member_Keyword_Color_Bind, "CodeHighlighter", "get_member_keyword_color", 3855908743,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], Result'Address);
      return Result;
   end Get_Member_Keyword_Color;

   Set_Member_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Member_Keyword_Colors
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Member_Keyword_Colors_Bind, "CodeHighlighter", "set_member_keyword_colors", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], System.Null_Address);
   end Set_Member_Keyword_Colors;

   Clear_Member_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Clear_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) is
   begin
      Runtime.Call (Clear_Member_Keyword_Colors_Bind, "CodeHighlighter", "clear_member_keyword_colors", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Member_Keyword_Colors;

   Get_Member_Keyword_Colors_Bind : Runtime.Method_Cache;

   function Get_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Member_Keyword_Colors_Bind, "CodeHighlighter", "get_member_keyword_colors", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Member_Keyword_Colors;

   Add_Color_Region_Bind : Runtime.Method_Cache;

   procedure Add_Color_Region
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Start_Key   : Godot.GString;
      End_Key     : Godot.GString;
      Color_Value : Godot.Color;
      Line_Only   : Boolean := False) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Line_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Line_Only);
   begin
      Runtime.Call (Add_Color_Region_Bind, "CodeHighlighter", "add_color_region", 2924977451,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address, End_Key.Value.Native'Address,
         Color_Value_Argument'Address, Line_Only_Argument'Address], System.Null_Address);
   end Add_Color_Region;

   Remove_Color_Region_Bind : Runtime.Method_Cache;

   procedure Remove_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString) is
   begin
      Runtime.Call (Remove_Color_Region_Bind, "CodeHighlighter", "remove_color_region", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], System.Null_Address);
   end Remove_Color_Region;

   Has_Color_Region_Bind : Runtime.Method_Cache;

   function Has_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Color_Region_Bind, "CodeHighlighter", "has_color_region", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Color_Region;

   Set_Color_Regions_Bind : Runtime.Method_Cache;

   procedure Set_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Regions : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Color_Regions_Bind, "CodeHighlighter", "set_color_regions", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Regions.Value.Native'Address], System.Null_Address);
   end Set_Color_Regions;

   Clear_Color_Regions_Bind : Runtime.Method_Cache;

   procedure Clear_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter) is
   begin
      Runtime.Call (Clear_Color_Regions_Bind, "CodeHighlighter", "clear_color_regions", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Color_Regions;

   Get_Color_Regions_Bind : Runtime.Method_Cache;

   function Get_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Color_Regions_Bind, "CodeHighlighter", "get_color_regions", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Color_Regions;

   Set_Function_Color_Bind : Runtime.Method_Cache;

   procedure Set_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Function_Color_Bind, "CodeHighlighter", "set_function_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Function_Color;

   Get_Function_Color_Bind : Runtime.Method_Cache;

   function Get_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Function_Color_Bind, "CodeHighlighter", "get_function_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Function_Color;

   Set_Number_Color_Bind : Runtime.Method_Cache;

   procedure Set_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Number_Color_Bind, "CodeHighlighter", "set_number_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Number_Color;

   Get_Number_Color_Bind : Runtime.Method_Cache;

   function Get_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Number_Color_Bind, "CodeHighlighter", "get_number_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Number_Color;

   Set_Symbol_Color_Bind : Runtime.Method_Cache;

   procedure Set_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Symbol_Color_Bind, "CodeHighlighter", "set_symbol_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Symbol_Color;

   Get_Symbol_Color_Bind : Runtime.Method_Cache;

   function Get_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Symbol_Color_Bind, "CodeHighlighter", "get_symbol_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Symbol_Color;

   Set_Member_Variable_Color_Bind : Runtime.Method_Cache;

   procedure Set_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Member_Variable_Color_Bind, "CodeHighlighter", "set_member_variable_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Member_Variable_Color;

   Get_Member_Variable_Color_Bind : Runtime.Method_Cache;

   function Get_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Member_Variable_Color_Bind, "CodeHighlighter", "get_member_variable_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Member_Variable_Color;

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
      Get_Line_Syntax_Highlighting_Callback :
        access function
          (Self : in out Extended;
           Line : Integer)
          return Godot.Dictionary := Get_Line_Syntax_Highlighting;
      procedure Get_Line_Syntax_Highlighting_Thunk
        is new Godot.Virtuals.SyntaxHighlighter.Get_Line_Syntax_Highlighting
          (Extended, Get_Line_Syntax_Highlighting_Callback);
      Clear_Highlighting_Cache_Callback :
        access procedure
          (Self : in out Extended) := Clear_Highlighting_Cache;
      procedure Clear_Highlighting_Cache_Thunk
        is new Godot.Virtuals.SyntaxHighlighter.Clear_Highlighting_Cache
          (Extended, Clear_Highlighting_Cache_Callback);
      Update_Cache_Callback :
        access procedure
          (Self : in out Extended) := Update_Cache;
      procedure Update_Cache_Thunk
        is new Godot.Virtuals.SyntaxHighlighter.Update_Cache
          (Extended, Update_Cache_Callback);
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
         Class := Registry.New_Class (Name, "CodeHighlighter", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Line_Syntax_Highlighting /= null then
            Registry.Add_Virtual (Class, "_get_line_syntax_highlighting",
              Get_Line_Syntax_Highlighting_Thunk'Unrestricted_Access);
         end if;
         if Clear_Highlighting_Cache /= null then
            Registry.Add_Virtual (Class, "_clear_highlighting_cache",
              Clear_Highlighting_Cache_Thunk'Unrestricted_Access);
         end if;
         if Update_Cache /= null then
            Registry.Add_Virtual (Class, "_update_cache", Update_Cache_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("CodeHighlighter", Godot.CodeHighlighter.CodeHighlighter'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.CodeHighlighter;
