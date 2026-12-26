--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.UPNPDevice;

package Godot.UPNP is

   type UPNP is new Godot.RefCounted.RefCounted with null record;

   type UPNPResult is
     (UPNP_RESULT_SUCCESS,
      UPNP_RESULT_NOT_AUTHORIZED,
      UPNP_RESULT_PORT_MAPPING_NOT_FOUND,
      UPNP_RESULT_INCONSISTENT_PARAMETERS,
      UPNP_RESULT_NO_SUCH_ENTRY_IN_ARRAY,
      UPNP_RESULT_ACTION_FAILED,
      UPNP_RESULT_SRC_IP_WILDCARD_NOT_PERMITTED,
      UPNP_RESULT_EXT_PORT_WILDCARD_NOT_PERMITTED,
      UPNP_RESULT_INT_PORT_WILDCARD_NOT_PERMITTED,
      UPNP_RESULT_REMOTE_HOST_MUST_BE_WILDCARD,
      UPNP_RESULT_EXT_PORT_MUST_BE_WILDCARD,
      UPNP_RESULT_NO_PORT_MAPS_AVAILABLE,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MECHANISM,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING,
      UPNP_RESULT_SAME_PORT_VALUES_REQUIRED,
      UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED,
      UPNP_RESULT_INVALID_GATEWAY,
      UPNP_RESULT_INVALID_PORT,
      UPNP_RESULT_INVALID_PROTOCOL,
      UPNP_RESULT_INVALID_DURATION,
      UPNP_RESULT_INVALID_ARGS,
      UPNP_RESULT_INVALID_RESPONSE,
      UPNP_RESULT_INVALID_PARAM,
      UPNP_RESULT_HTTP_ERROR,
      UPNP_RESULT_SOCKET_ERROR,
      UPNP_RESULT_MEM_ALLOC_ERROR,
      UPNP_RESULT_NO_GATEWAY,
      UPNP_RESULT_NO_DEVICES,
      UPNP_RESULT_UNKNOWN_ERROR);
   for UPNPResult use
     (UPNP_RESULT_SUCCESS => 0,
      UPNP_RESULT_NOT_AUTHORIZED => 1,
      UPNP_RESULT_PORT_MAPPING_NOT_FOUND => 2,
      UPNP_RESULT_INCONSISTENT_PARAMETERS => 3,
      UPNP_RESULT_NO_SUCH_ENTRY_IN_ARRAY => 4,
      UPNP_RESULT_ACTION_FAILED => 5,
      UPNP_RESULT_SRC_IP_WILDCARD_NOT_PERMITTED => 6,
      UPNP_RESULT_EXT_PORT_WILDCARD_NOT_PERMITTED => 7,
      UPNP_RESULT_INT_PORT_WILDCARD_NOT_PERMITTED => 8,
      UPNP_RESULT_REMOTE_HOST_MUST_BE_WILDCARD => 9,
      UPNP_RESULT_EXT_PORT_MUST_BE_WILDCARD => 10,
      UPNP_RESULT_NO_PORT_MAPS_AVAILABLE => 11,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MECHANISM => 12,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING => 13,
      UPNP_RESULT_SAME_PORT_VALUES_REQUIRED => 14,
      UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED => 15,
      UPNP_RESULT_INVALID_GATEWAY => 16,
      UPNP_RESULT_INVALID_PORT => 17,
      UPNP_RESULT_INVALID_PROTOCOL => 18,
      UPNP_RESULT_INVALID_DURATION => 19,
      UPNP_RESULT_INVALID_ARGS => 20,
      UPNP_RESULT_INVALID_RESPONSE => 21,
      UPNP_RESULT_INVALID_PARAM => 22,
      UPNP_RESULT_HTTP_ERROR => 23,
      UPNP_RESULT_SOCKET_ERROR => 24,
      UPNP_RESULT_MEM_ALLOC_ERROR => 25,
      UPNP_RESULT_NO_GATEWAY => 26,
      UPNP_RESULT_NO_DEVICES => 27,
      UPNP_RESULT_UNKNOWN_ERROR => 28);
   for UPNPResult'Size use 64;

   --  A new UPNP, like UPNP.new () in GDScript.
   function Create return UPNP'Class;

   function Get_Device_Count (Self : Godot.UPNP.UPNP) return Integer;

   function Get_Device (Self : Godot.UPNP.UPNP; Index : Integer) return Godot.UPNPDevice.UPNPDevice'Class;

   procedure Add_Device (Self : Godot.UPNP.UPNP; Device : Godot.UPNPDevice.UPNPDevice'Class);

   procedure Set_Device
     (Self   : Godot.UPNP.UPNP;
      Index  : Integer;
      Device : Godot.UPNPDevice.UPNPDevice'Class);

   procedure Remove_Device (Self : Godot.UPNP.UPNP; Index : Integer);

   procedure Clear_Devices (Self : Godot.UPNP.UPNP);

   function Get_Gateway (Self : Godot.UPNP.UPNP) return Godot.UPNPDevice.UPNPDevice'Class;

   function Discover
     (Self          : Godot.UPNP.UPNP;
      Timeout       : Integer := 2000;
      Ttl           : Integer := 2;
      Device_Filter : Godot.GString := "InternetGatewayDevice") return Integer;

   function Query_External_Address (Self : Godot.UPNP.UPNP) return Godot.GString;

   function Add_Port_Mapping
     (Self          : Godot.UPNP.UPNP;
      Port          : Integer;
      Port_Internal : Integer := 0;
      Desc          : Godot.GString := "";
      Proto         : Godot.GString := "UDP";
      Duration      : Integer := 0) return Integer;

   function Delete_Port_Mapping
     (Self  : Godot.UPNP.UPNP;
      Port  : Integer;
      Proto : Godot.GString := "UDP") return Integer;

   procedure Set_Discover_Multicast_If (Self : Godot.UPNP.UPNP; M_If : Godot.GString);

   function Get_Discover_Multicast_If (Self : Godot.UPNP.UPNP) return Godot.GString;

   procedure Set_Discover_Local_Port (Self : Godot.UPNP.UPNP; Port : Integer);

   function Get_Discover_Local_Port (Self : Godot.UPNP.UPNP) return Integer;

   procedure Set_Discover_Ipv_6 (Self : Godot.UPNP.UPNP; Ipv_6 : Boolean);

   function Is_Discover_Ipv_6 (Self : Godot.UPNP.UPNP) return Boolean;

   --  Make Extended, an Ada type derived from UPNP, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UPNP.UPNP with private;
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
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.UPNP;
