--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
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

   --  Godot types: the result is Array[Dictionary].
   function Get_Property_List (Self : Godot.Object.Object) return Godot.GArray;

   --  Godot types: the result is Array[Dictionary].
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

   --  Godot types: the result is Array[StringName].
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

   --  Emit_Signal, raising Godot_Error unless the result is OK.
   procedure Emit_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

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

   --  Godot types: the result is Array[Dictionary].
   function Get_Signal_List (Self : Godot.Object.Object) return Godot.GArray;

   --  Godot types: the result is Array[Dictionary].
   function Get_Signal_Connection_List (Self : Godot.Object.Object; Signal : Godot.StringName) return Godot.GArray;

   --  Godot types: the result is Array[Dictionary].
   function Get_Incoming_Connections (Self : Godot.Object.Object) return Godot.GArray;

   function Connect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable;
      Flags          : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   --  Connect, raising Godot_Error unless the result is OK.
   procedure Connect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable;
      Flags          : Interfaces.Unsigned_32 := 0);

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
      Context : Godot.StringName := "") return Godot.GString;

   function Tr_N
     (Self           : Godot.Object.Object;
      Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.GString;

   function Get_Translation_Domain (Self : Godot.Object.Object) return Godot.StringName;

   procedure Set_Translation_Domain (Self : Godot.Object.Object; Domain : Godot.StringName);

   function Is_Queued_For_Deletion (Self : Godot.Object.Object) return Boolean;

   procedure Cancel_Free (Self : Godot.Object.Object);

   --  Make Extended, an Ada type derived from Object, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Object.Object with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Object;
