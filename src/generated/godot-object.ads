--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Interfaces;

package Godot.Object is

   type Object is new Godot.Wrapper with null record;

   NOTIFICATION_POSTINITIALIZE : constant := 0;
   NOTIFICATION_PREDELETE : constant := 1;
   NOTIFICATION_EXTENSION_RELOADED : constant := 2;

   type ConnectFlags is new Interfaces.Unsigned_64;
   CONNECT_DEFERRED             : constant ConnectFlags := 1;
   CONNECT_PERSIST              : constant ConnectFlags := 2;
   CONNECT_ONE_SHOT             : constant ConnectFlags := 4;
   CONNECT_REFERENCE_COUNTED    : constant ConnectFlags := 8;
   CONNECT_APPEND_SOURCE_OBJECT : constant ConnectFlags := 16;

   --  A new Object, like Object.new () in GDScript.
   function Create return Object'Class;

   --  Destroy the engine object now, like free () in GDScript. Every wrapper of it becomes invalid.
   --  Nodes in a tree are better freed with Queue_Free; RefCounted objects free themselves.
   procedure Free (Self : Godot.Object.Object'Class);

   function Get_Class (Self : Godot.Object.Object) return Godot.GString;

   function Is_Class (Self : Godot.Object.Object; Class : Godot.StringName) return Boolean;

   procedure Set
     (Self     : Godot.Object.Object;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   function Get (Self : Godot.Object.Object; Property : Godot.StringName) return Godot.Variant;

   procedure Set_Indexed
     (Self          : Godot.Object.Object;
      Property_Path : Godot.NodePath;
      Value         : Godot.Variant);

   function Get_Indexed (Self : Godot.Object.Object; Property_Path : Godot.NodePath) return Godot.Variant;

   function Get_Property_List (Self : Godot.Object.Object) return Godot.GArray;

   function Get_Method_List (Self : Godot.Object.Object) return Godot.GArray;

   function Property_Can_Revert (Self : Godot.Object.Object; Property : Godot.StringName) return Boolean;

   function Property_Get_Revert (Self : Godot.Object.Object; Property : Godot.StringName) return Godot.Variant;

   procedure Notification
     (Self     : Godot.Object.Object;
      What     : Integer;
      Reversed : Boolean := False);

   function To_String (Self : Godot.Object.Object) return Godot.GString;

   function Get_Instance_Id (Self : Godot.Object.Object) return Interfaces.Unsigned_64;

   procedure Set_Script (Self : Godot.Object.Object; Script : Godot.Variant);

   function Get_Script (Self : Godot.Object.Object) return Godot.Variant;

   procedure Set_Meta
     (Self  : Godot.Object.Object;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   procedure Remove_Meta (Self : Godot.Object.Object; Name : Godot.StringName);

   function Get_Meta
     (Self    : Godot.Object.Object;
      Name    : Godot.StringName;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   function Has_Meta (Self : Godot.Object.Object; Name : Godot.StringName) return Boolean;

   function Get_Meta_List (Self : Godot.Object.Object) return Godot.GArray;

   procedure Add_User_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.GString;
      Arguments : Godot.GArray := Godot.Empty);

   function Has_User_Signal (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean;

   procedure Remove_User_Signal (Self : Godot.Object.Object; Signal : Godot.StringName);

   function Emit_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error;

   function Call
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   function Call_Deferred
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   procedure Set_Deferred
     (Self     : Godot.Object.Object;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   function Callv
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arg_Array : Godot.GArray) return Godot.Variant;

   function Has_Method (Self : Godot.Object.Object; Method : Godot.StringName) return Boolean;

   function Get_Method_Argument_Count (Self : Godot.Object.Object; Method : Godot.StringName) return Integer;

   function Has_Signal (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean;

   function Get_Signal_List (Self : Godot.Object.Object) return Godot.GArray;

   function Get_Signal_Connection_List (Self : Godot.Object.Object; Signal : Godot.StringName) return Godot.GArray;

   function Get_Incoming_Connections (Self : Godot.Object.Object) return Godot.GArray;

   function Connect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable;
      Flags          : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   procedure Disconnect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable);

   function Is_Connected
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable) return Boolean;

   function Has_Connections (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean;

   procedure Set_Block_Signals (Self : Godot.Object.Object; Enable : Boolean);

   function Is_Blocking_Signals (Self : Godot.Object.Object) return Boolean;

   procedure Notify_Property_List_Changed (Self : Godot.Object.Object);

   procedure Set_Message_Translation (Self : Godot.Object.Object; Enable : Boolean);

   function Can_Translate_Messages (Self : Godot.Object.Object) return Boolean;

   function Tr
     (Self    : Godot.Object.Object;
      Message : Godot.StringName;
      Context : Godot.StringName := +"") return Godot.GString;

   function Tr_N
     (Self           : Godot.Object.Object;
      Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := +"") return Godot.GString;

   function Get_Translation_Domain (Self : Godot.Object.Object) return Godot.StringName;

   procedure Set_Translation_Domain (Self : Godot.Object.Object; Domain : Godot.StringName);

   function Is_Queued_For_Deletion (Self : Godot.Object.Object) return Boolean;

   procedure Cancel_Free (Self : Godot.Object.Object);

   --  Make Extended, an Ada type derived from Object, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Object.Object with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Object;
