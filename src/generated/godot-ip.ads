--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.IP is

   --  Internet protocol (IP) support functions such as DNS resolution.
   --
   --  IP contains support functions for the Internet Protocol (IP). TCP/IP support is in different classes (see
   --  StreamPeerTCP and TCPServer). IP provides DNS hostname resolution support, both blocking and threaded.
   type IP is new Godot.Object.Object with null record;

   --  Maximum number of concurrent DNS resolver queries allowed, RESOLVER_INVALID_ID is returned if exceeded.
   RESOLVER_MAX_QUERIES : constant := 256;
   --  Invalid ID constant. Returned if RESOLVER_MAX_QUERIES is exceeded.
   RESOLVER_INVALID_ID : constant := -1;

   type ResolverStatus is
      --  DNS hostname resolver status: No status.
     (RESOLVER_STATUS_NONE,
      --  DNS hostname resolver status: Waiting.
      RESOLVER_STATUS_WAITING,
      --  DNS hostname resolver status: Done.
      RESOLVER_STATUS_DONE,
      --  DNS hostname resolver status: Error.
      RESOLVER_STATUS_ERROR);
   for ResolverStatus use
     (RESOLVER_STATUS_NONE => 0,
      RESOLVER_STATUS_WAITING => 1,
      RESOLVER_STATUS_DONE => 2,
      RESOLVER_STATUS_ERROR => 3);
   for ResolverStatus'Size use 64;

   type Type_Kind is
      --  Address type: None.
     (TYPE_NONE,
      --  Address type: Internet protocol version 4 (IPv4).
      TYPE_IPV4,
      --  Address type: Internet protocol version 6 (IPv6).
      TYPE_IPV6,
      --  Address type: Any.
      TYPE_ANY);
   for Type_Kind use
     (TYPE_NONE => 0,
      TYPE_IPV4 => 1,
      TYPE_IPV6 => 2,
      TYPE_ANY => 3);
   for Type_Kind'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return IP;

   --  Returns a given hostname's IPv4 or IPv6 address when resolved (blocking-type method). The address type
   --  returned depends on the Type constant given as Ip_Type.
   function Resolve_Hostname
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString;

   --  Resolves a given hostname in a blocking way. Addresses are returned as an Array of IPv4 or IPv6 addresses
   --  depending on Ip_Type.
   function Resolve_Hostname_Addresses
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.PackedStringArray;

   --  Creates a queue item to resolve a hostname to an IPv4 or IPv6 address depending on the Type constant given
   --  as Ip_Type. Returns the queue ID if successful, or RESOLVER_INVALID_ID on error.
   function Resolve_Hostname_Queue_Item
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Integer;

   --  Returns a queued hostname's status as a ResolverStatus constant, given its queue Id.
   function Get_Resolve_Item_Status (Self : Godot.IP.IP; Id : Integer) return Godot.IP.ResolverStatus;

   --  Returns a queued hostname's IP address, given its queue Id. Returns an empty string on error or if
   --  resolution hasn't happened yet (see Get_Resolve_Item_Status).
   function Get_Resolve_Item_Address (Self : Godot.IP.IP; Id : Integer) return Godot.GString;

   --  Returns resolved addresses, or an empty array if an error happened or resolution didn't happen yet (see
   --  Get_Resolve_Item_Status).
   function Get_Resolve_Item_Addresses (Self : Godot.IP.IP; Id : Integer) return Godot.GArray;

   --  Removes a given item Id from the queue. This should be used to free a queue after it has completed to
   --  enable more queries to happen.
   procedure Erase_Resolve_Item (Self : Godot.IP.IP; Id : Integer);

   --  Returns all the user's current IPv4 and IPv6 addresses as an array.
   function Get_Local_Addresses (Self : Godot.IP.IP) return Godot.PackedStringArray;

   --  Returns all network adapters as an array.
   --  Each adapter is a dictionary of the form:
   --
   --    {
   --        "index": "1", # Interface index.
   --        "name": "eth0", # Interface name.
   --        "friendly": "Ethernet One", # A friendly name (might be empty).
   --        "addresses": ["192.168.1.101"], # An array of IP addresses associated to this interface.
   --    }
   --  Godot types: the result is Array[Dictionary].
   function Get_Local_Interfaces (Self : Godot.IP.IP) return Godot.GArray;

   --  Removes all of a Hostname's cached references. If no Hostname is given, all cached IP addresses are
   --  removed.
   procedure Clear_Cache (Self : Godot.IP.IP; Hostname : Godot.GString := "");

   --  The methods above, called on the Singleton.
   function Resolve_Hostname
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString;
   function Resolve_Hostname_Addresses
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.PackedStringArray;
   function Resolve_Hostname_Queue_Item
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Integer;
   function Get_Resolve_Item_Status (Id : Integer) return Godot.IP.ResolverStatus;
   function Get_Resolve_Item_Address (Id : Integer) return Godot.GString;
   function Get_Resolve_Item_Addresses (Id : Integer) return Godot.GArray;
   procedure Erase_Resolve_Item (Id : Integer);
   function Get_Local_Addresses return Godot.PackedStringArray;
   function Get_Local_Interfaces return Godot.GArray;
   procedure Clear_Cache (Hostname : Godot.GString := "");

   --  Make Extended, an Ada type derived from IP, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.IP.IP with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "IP", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.IP;
