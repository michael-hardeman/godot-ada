--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.UPNPDevice is

   type UPNPDevice is new Godot.RefCounted.RefCounted with null record;

   type IGDStatus is
     (IGD_STATUS_OK,
      IGD_STATUS_HTTP_ERROR,
      IGD_STATUS_HTTP_EMPTY,
      IGD_STATUS_NO_URLS,
      IGD_STATUS_NO_IGD,
      IGD_STATUS_DISCONNECTED,
      IGD_STATUS_UNKNOWN_DEVICE,
      IGD_STATUS_INVALID_CONTROL,
      IGD_STATUS_MALLOC_ERROR,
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

   function Is_Valid_Gateway (Self : Godot.UPNPDevice.UPNPDevice) return Boolean;

   function Query_External_Address (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   function Add_Port_Mapping
     (Self          : Godot.UPNPDevice.UPNPDevice;
      Port          : Integer;
      Port_Internal : Integer := 0;
      Desc          : Godot.GString := +"";
      Proto         : Godot.GString := +"UDP";
      Duration      : Integer := 0) return Integer;

   function Delete_Port_Mapping
     (Self  : Godot.UPNPDevice.UPNPDevice;
      Port  : Integer;
      Proto : Godot.GString := +"UDP") return Integer;

   procedure Set_Description_Url (Self : Godot.UPNPDevice.UPNPDevice; Url : Godot.GString);

   function Get_Description_Url (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   procedure Set_Service_Type (Self : Godot.UPNPDevice.UPNPDevice; Type_Value : Godot.GString);

   function Get_Service_Type (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   procedure Set_Igd_Control_Url (Self : Godot.UPNPDevice.UPNPDevice; Url : Godot.GString);

   function Get_Igd_Control_Url (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   procedure Set_Igd_Service_Type (Self : Godot.UPNPDevice.UPNPDevice; Type_Value : Godot.GString);

   function Get_Igd_Service_Type (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   procedure Set_Igd_Our_Addr (Self : Godot.UPNPDevice.UPNPDevice; Addr : Godot.GString);

   function Get_Igd_Our_Addr (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString;

   procedure Set_Igd_Status (Self : Godot.UPNPDevice.UPNPDevice; Status : Godot.UPNPDevice.IGDStatus);

   function Get_Igd_Status (Self : Godot.UPNPDevice.UPNPDevice) return Godot.UPNPDevice.IGDStatus;

   --  Make Extended, an Ada type derived from UPNPDevice, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UPNPDevice.UPNPDevice with private;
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

end Godot.UPNPDevice;
