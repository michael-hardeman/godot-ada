--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.Object is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Object.Object do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Object'Class is
   begin
      return Object'Class (Runtime.Construct_Object ("Object", Object'Tag));
   end Create;

   procedure Free (Self : Godot.Object.Object'Class) is
   begin
      Runtime.Destroy_Object (Godot.Handle (Self));
   end Free;

   Get_Class_Bind : Runtime.Method_Cache;

   function Get_Class (Self : Godot.Object.Object) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Class_Bind, "Object", "get_class", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Class;

   Is_Class_Bind : Runtime.Method_Cache;

   function Is_Class (Self : Godot.Object.Object; Class : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Bind, "Object", "is_class", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Class.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class;

   Set_Bind : Runtime.Method_Cache;

   procedure Set
     (Self     : Godot.Object.Object;
      Property : Godot.StringName;
      Value    : Godot.Variant) is
   begin
      Runtime.Call (Set_Bind, "Object", "set", 3776071444, Runtime.Not_Null (Godot.Handle (Self)),
         [Property.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set;

   Get_Bind : Runtime.Method_Cache;

   function Get (Self : Godot.Object.Object; Property : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Bind, "Object", "get", 2760726917, Runtime.Not_Null (Godot.Handle (Self)),
         [Property.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get;

   Set_Indexed_Bind : Runtime.Method_Cache;

   procedure Set_Indexed
     (Self          : Godot.Object.Object;
      Property_Path : Godot.NodePath;
      Value         : Godot.Variant) is
   begin
      Runtime.Call (Set_Indexed_Bind, "Object", "set_indexed", 3500910842, Runtime.Not_Null (Godot.Handle (Self)),
         [Property_Path.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Indexed;

   Get_Indexed_Bind : Runtime.Method_Cache;

   function Get_Indexed (Self : Godot.Object.Object; Property_Path : Godot.NodePath) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Indexed_Bind, "Object", "get_indexed", 4006125091, Runtime.Not_Null (Godot.Handle (Self)),
         [Property_Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Indexed;

   Get_Property_List_Bind : Runtime.Method_Cache;

   function Get_Property_List (Self : Godot.Object.Object) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Property_List_Bind, "Object", "get_property_list", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Property_List;

   Get_Method_List_Bind : Runtime.Method_Cache;

   function Get_Method_List (Self : Godot.Object.Object) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Method_List_Bind, "Object", "get_method_list", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Method_List;

   Property_Can_Revert_Bind : Runtime.Method_Cache;

   function Property_Can_Revert (Self : Godot.Object.Object; Property : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Property_Can_Revert_Bind, "Object", "property_can_revert", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Property.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Property_Can_Revert;

   Property_Get_Revert_Bind : Runtime.Method_Cache;

   function Property_Get_Revert (Self : Godot.Object.Object; Property : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Property_Get_Revert_Bind, "Object", "property_get_revert", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Property.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Property_Get_Revert;

   Notification_Bind : Runtime.Method_Cache;

   procedure Notification
     (Self     : Godot.Object.Object;
      What     : Integer;
      Reversed : Boolean := False) is
      What_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (What);
      Reversed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Reversed);
   begin
      Runtime.Call (Notification_Bind, "Object", "notification", 4023243586, Runtime.Not_Null (Godot.Handle (Self)),
         [What_Argument'Address, Reversed_Argument'Address], System.Null_Address);
   end Notification;

   To_String_Bind : Runtime.Method_Cache;

   function To_String (Self : Godot.Object.Object) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (To_String_Bind, "Object", "to_string", 2841200299, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_String;

   Get_Instance_Id_Bind : Runtime.Method_Cache;

   function Get_Instance_Id (Self : Godot.Object.Object) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Instance_Id_Bind, "Object", "get_instance_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Instance_Id;

   Set_Script_Bind : Runtime.Method_Cache;

   procedure Set_Script (Self : Godot.Object.Object; Script : Godot.Variant) is
   begin
      Runtime.Call (Set_Script_Bind, "Object", "set_script", 1114965689, Runtime.Not_Null (Godot.Handle (Self)),
         [Script.Value.Native'Address], System.Null_Address);
   end Set_Script;

   Get_Script_Bind : Runtime.Method_Cache;

   function Get_Script (Self : Godot.Object.Object) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Script_Bind, "Object", "get_script", 1214101251, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Script;

   Set_Meta_Bind : Runtime.Method_Cache;

   procedure Set_Meta
     (Self  : Godot.Object.Object;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Meta_Bind, "Object", "set_meta", 3776071444, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Meta;

   Remove_Meta_Bind : Runtime.Method_Cache;

   procedure Remove_Meta (Self : Godot.Object.Object; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Meta_Bind, "Object", "remove_meta", 3304788590, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], System.Null_Address);
   end Remove_Meta;

   Get_Meta_Bind : Runtime.Method_Cache;

   function Get_Meta
     (Self    : Godot.Object.Object;
      Name    : Godot.StringName;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Meta_Bind, "Object", "get_meta", 3990617847, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Default.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Meta;

   Has_Meta_Bind : Runtime.Method_Cache;

   function Has_Meta (Self : Godot.Object.Object; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Meta_Bind, "Object", "has_meta", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Meta;

   Get_Meta_List_Bind : Runtime.Method_Cache;

   function Get_Meta_List (Self : Godot.Object.Object) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Meta_List_Bind, "Object", "get_meta_list", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Meta_List;

   Add_User_Signal_Bind : Runtime.Method_Cache;

   procedure Add_User_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.GString;
      Arguments : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Add_User_Signal_Bind, "Object", "add_user_signal", 85656714,
         Runtime.Not_Null (Godot.Handle (Self)), [Signal.Value.Native'Address, Arguments.Value.Native'Address],
         System.Null_Address);
   end Add_User_Signal;

   Has_User_Signal_Bind : Runtime.Method_Cache;

   function Has_User_Signal (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_User_Signal_Bind, "Object", "has_user_signal", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Signal.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_User_Signal;

   Remove_User_Signal_Bind : Runtime.Method_Cache;

   procedure Remove_User_Signal (Self : Godot.Object.Object; Signal : Godot.StringName) is
   begin
      Runtime.Call (Remove_User_Signal_Bind, "Object", "remove_user_signal", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Signal.Value.Native'Address], System.Null_Address);
   end Remove_User_Signal;

   Emit_Signal_Bind : Runtime.Method_Cache;

   function Emit_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Signal)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Emit_Signal_Bind, "Object", "emit_signal", 4047867050,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
      return Godot.Global_Scope.Error'Enum_Val (Godot.To_Integer (Result));
   end Emit_Signal;

   procedure Emit_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Emit_Signal (Self => Self, Signal => Signal,
        Arguments => Arguments);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK)
        and then not (Godot.Global_Scope."=" (Status_Of_Call, Godot.Global_Scope.ERR_UNAVAILABLE)
                      and then Has_Signal (Self, Signal))
      then
         raise Godot_Error with "Object.emit_signal: " & Status_Of_Call'Image;
      end if;
   end Emit_Signal;

   Call_Bind : Runtime.Method_Cache;

   function Call
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Call_Bind, "Object", "call", 3400424181, Runtime.Not_Null (Godot.Handle (Self)),
         Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Call;

   Call_Deferred_Bind : Runtime.Method_Cache;

   function Call_Deferred
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Call_Deferred_Bind, "Object", "call_deferred", 3400424181,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Call_Deferred;

   Set_Deferred_Bind : Runtime.Method_Cache;

   procedure Set_Deferred
     (Self     : Godot.Object.Object;
      Property : Godot.StringName;
      Value    : Godot.Variant) is
   begin
      Runtime.Call (Set_Deferred_Bind, "Object", "set_deferred", 3776071444, Runtime.Not_Null (Godot.Handle (Self)),
         [Property.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Deferred;

   Callv_Bind : Runtime.Method_Cache;

   function Callv
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arg_Array : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Callv_Bind, "Object", "callv", 1260104456, Runtime.Not_Null (Godot.Handle (Self)),
         [Method.Value.Native'Address, Arg_Array.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Callv;

   Has_Method_Bind : Runtime.Method_Cache;

   function Has_Method (Self : Godot.Object.Object; Method : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Method_Bind, "Object", "has_method", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Method.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Method;

   Get_Method_Argument_Count_Bind : Runtime.Method_Cache;

   function Get_Method_Argument_Count (Self : Godot.Object.Object; Method : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Method_Argument_Count_Bind, "Object", "get_method_argument_count", 2458036349,
         Runtime.Not_Null (Godot.Handle (Self)), [Method.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Method_Argument_Count;

   Has_Signal_Bind : Runtime.Method_Cache;

   function Has_Signal (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Signal_Bind, "Object", "has_signal", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Signal.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Signal;

   Get_Signal_List_Bind : Runtime.Method_Cache;

   function Get_Signal_List (Self : Godot.Object.Object) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Signal_List_Bind, "Object", "get_signal_list", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Signal_List;

   Get_Signal_Connection_List_Bind : Runtime.Method_Cache;

   function Get_Signal_Connection_List (Self : Godot.Object.Object; Signal : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Signal_Connection_List_Bind, "Object", "get_signal_connection_list", 3147814860,
         Runtime.Not_Null (Godot.Handle (Self)), [Signal.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Signal_Connection_List;

   Get_Incoming_Connections_Bind : Runtime.Method_Cache;

   function Get_Incoming_Connections (Self : Godot.Object.Object) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Incoming_Connections_Bind, "Object", "get_incoming_connections", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Incoming_Connections;

   Connect_Bind : Runtime.Method_Cache;

   function Connect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable;
      Flags          : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_Bind, "Object", "connect", 1518946055, Runtime.Not_Null (Godot.Handle (Self)),
         [Signal.Value.Native'Address, Callable_Value.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect;

   procedure Connect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable;
      Flags          : Interfaces.Unsigned_32 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect (Self => Self, Signal => Signal,
        Callable_Value => Callable_Value, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Object.connect: " & Status_Of_Call'Image;
      end if;
   end Connect;

   Disconnect_Bind : Runtime.Method_Cache;

   procedure Disconnect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Disconnect_Bind, "Object", "disconnect", 1874754934, Runtime.Not_Null (Godot.Handle (Self)),
         [Signal.Value.Native'Address, Callable_Value.Value.Native'Address], System.Null_Address);
   end Disconnect;

   Is_Connected_Bind : Runtime.Method_Cache;

   function Is_Connected
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Connected_Bind, "Object", "is_connected", 768136979, Runtime.Not_Null (Godot.Handle (Self)),
         [Signal.Value.Native'Address, Callable_Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Connected;

   Has_Connections_Bind : Runtime.Method_Cache;

   function Has_Connections (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Connections_Bind, "Object", "has_connections", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Signal.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Connections;

   Set_Block_Signals_Bind : Runtime.Method_Cache;

   procedure Set_Block_Signals (Self : Godot.Object.Object; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Block_Signals_Bind, "Object", "set_block_signals", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Block_Signals;

   Is_Blocking_Signals_Bind : Runtime.Method_Cache;

   function Is_Blocking_Signals (Self : Godot.Object.Object) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Blocking_Signals_Bind, "Object", "is_blocking_signals", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Blocking_Signals;

   Notify_Property_List_Changed_Bind : Runtime.Method_Cache;

   procedure Notify_Property_List_Changed (Self : Godot.Object.Object) is
   begin
      Runtime.Call (Notify_Property_List_Changed_Bind, "Object", "notify_property_list_changed", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Notify_Property_List_Changed;

   Set_Message_Translation_Bind : Runtime.Method_Cache;

   procedure Set_Message_Translation (Self : Godot.Object.Object; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Message_Translation_Bind, "Object", "set_message_translation", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Message_Translation;

   Can_Translate_Messages_Bind : Runtime.Method_Cache;

   function Can_Translate_Messages (Self : Godot.Object.Object) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Translate_Messages_Bind, "Object", "can_translate_messages", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Translate_Messages;

   Tr_Bind : Runtime.Method_Cache;

   function Tr
     (Self    : Godot.Object.Object;
      Message : Godot.StringName;
      Context : Godot.StringName := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Tr_Bind, "Object", "tr", 1195764410, Runtime.Not_Null (Godot.Handle (Self)),
         [Message.Value.Native'Address, Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Tr;

   Tr_N_Bind : Runtime.Method_Cache;

   function Tr_N
     (Self           : Godot.Object.Object;
      Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.GString is
      N_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (N);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Tr_N_Bind, "Object", "tr_n", 162698058, Runtime.Not_Null (Godot.Handle (Self)),
         [Message.Value.Native'Address, Plural_Message.Value.Native'Address, N_Argument'Address,
         Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Tr_N;

   Get_Translation_Domain_Bind : Runtime.Method_Cache;

   function Get_Translation_Domain (Self : Godot.Object.Object) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Translation_Domain_Bind, "Object", "get_translation_domain", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Translation_Domain;

   Set_Translation_Domain_Bind : Runtime.Method_Cache;

   procedure Set_Translation_Domain (Self : Godot.Object.Object; Domain : Godot.StringName) is
   begin
      Runtime.Call (Set_Translation_Domain_Bind, "Object", "set_translation_domain", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain.Value.Native'Address], System.Null_Address);
   end Set_Translation_Domain;

   Is_Queued_For_Deletion_Bind : Runtime.Method_Cache;

   function Is_Queued_For_Deletion (Self : Godot.Object.Object) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Queued_For_Deletion_Bind, "Object", "is_queued_for_deletion", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Queued_For_Deletion;

   Cancel_Free_Bind : Runtime.Method_Cache;

   procedure Cancel_Free (Self : Godot.Object.Object) is
   begin
      Runtime.Call (Cancel_Free_Bind, "Object", "cancel_free", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Cancel_Free;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Object", Godot.Object.Object'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Object;
