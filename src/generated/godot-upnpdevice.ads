--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.UPNPDevice is

   --  Universal Plug and Play (UPnP) device.
   --
   --  Universal Plug and Play (UPnP) device. See UPNP for UPnP discovery and utility functions. Provides
   --  low-level access to UPNP control commands. Allows to manage port mappings (port forwarding) and to query
   --  network information of the device (like local and external IP address and status). Note that methods on
   --  this class are synchronous and block the calling thread.
   type UPNPDevice is new Godot.RefCounted.RefCounted with null record;

   type IGDStatus is
      --  OK.
     (IGD_STATUS_OK,
      --  HTTP error.
      IGD_STATUS_HTTP_ERROR,
      --  Empty HTTP response.
      IGD_STATUS_HTTP_EMPTY,
      --  Returned response contained no URLs.
      IGD_STATUS_NO_URLS,
      --  Not a valid IGD.
      IGD_STATUS_NO_IGD,
      --  Disconnected.
      IGD_STATUS_DISCONNECTED,
      --  Unknown device.
      IGD_STATUS_UNKNOWN_DEVICE,
      --  Invalid control.
      IGD_STATUS_INVALID_CONTROL,
      --  Memory allocation error.
      IGD_STATUS_MALLOC_ERROR,
      --  Unknown error.
      IGD_STATUS_UNKNOWN_ERROR);
   for IGDStatus use
     (IGD_STATUS_OK => 0,
      IGD_STATUS_HTTP_ERROR => 1,
      IGD_STATUS_HTTP_EMPTY => 2,
      IGD_STATUS_NO_URLS => 3,
      IGD_STATUS_NO_IGD => 4,
      IGD_STATUS_DISCONNECTED => 5,
      IGD_STATUS_UNKNOWN_DEVICE => 6,
      IGD_STATUS_INVALID_CONTROL => 7,
      IGD_STATUS_MALLOC_ERROR => 8,
      IGD_STATUS_UNKNOWN_ERROR => 9);
   for IGDStatus'Size use 64;

   --  A new UPNPDevice, like UPNPDevice.new () in GDScript.
   function Create return UPNPDevice'Class;

   --  Returns true if this is a valid IGD (InternetGatewayDevice) which potentially supports port forwarding.
   function Is_Valid_Gateway (Self : Godot.UPNPDevice.UPNPDevice) return Boolean;

   --  Returns the external IP address of this UPNPDevice or an empty string.
   function Query_External_Address (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   --  Adds a port mapping to forward the given external port on this UPNPDevice for the given protocol to the
   --  local machine. See UPNP.Add_Port_Mapping.
   function Add_Port_Mapping
     (Self          : Godot.UPNPDevice.UPNPDevice;
      Port          : Integer;
      Port_Internal : Integer := 0;
      Desc          : Godot.GString := "";
      Proto         : Godot.GString := "UDP";
      Duration      : Integer := 0) return Integer;

   --  Deletes the port mapping identified by the given port and protocol combination on this device. See
   --  UPNP.Delete_Port_Mapping.
   function Delete_Port_Mapping
     (Self  : Godot.UPNPDevice.UPNPDevice;
      Port  : Integer;
      Proto : Godot.GString := "UDP") return Integer;

   --  URL to the device description.
   procedure Set_Description_Url (Self : Godot.UPNPDevice.UPNPDevice; Url : Godot.GString);

   --  URL to the device description.
   function Get_Description_Url (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   --  Service type.
   procedure Set_Service_Type (Self : Godot.UPNPDevice.UPNPDevice; Type_Value : Godot.GString);

   --  Service type.
   function Get_Service_Type (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   --  IDG control URL.
   procedure Set_Igd_Control_Url (Self : Godot.UPNPDevice.UPNPDevice; Url : Godot.GString);

   --  IDG control URL.
   function Get_Igd_Control_Url (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   --  IGD service type.
   procedure Set_Igd_Service_Type (Self : Godot.UPNPDevice.UPNPDevice; Type_Value : Godot.GString);

   --  IGD service type.
   function Get_Igd_Service_Type (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   --  Address of the local machine in the network connecting it to this UPNPDevice.
   procedure Set_Igd_Our_Addr (Self : Godot.UPNPDevice.UPNPDevice; Addr : Godot.GString);

   --  Address of the local machine in the network connecting it to this UPNPDevice.
   function Get_Igd_Our_Addr (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   --  IGD status.
   procedure Set_Igd_Status (Self : Godot.UPNPDevice.UPNPDevice; Status : Godot.UPNPDevice.IGDStatus);

   --  IGD status.
   function Get_Igd_Status (Self : Godot.UPNPDevice.UPNPDevice) return Godot.UPNPDevice.IGDStatus;

   --  Make Extended, an Ada type derived from UPNPDevice, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UPNPDevice.UPNPDevice with private;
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
        (Extended, Name, "UPNPDevice", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.UPNPDevice;
