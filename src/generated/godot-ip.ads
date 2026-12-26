--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.IP is

   type IP is new Godot.Object.Object with null record;

   RESOLVER_MAX_QUERIES : constant := 256;
   RESOLVER_INVALID_ID : constant := -1;

   type ResolverStatus is
     (RESOLVER_STATUS_NONE,
      RESOLVER_STATUS_WAITING,
      RESOLVER_STATUS_DONE,
      RESOLVER_STATUS_ERROR);
   for ResolverStatus use
     (RESOLVER_STATUS_NONE => 0,
      RESOLVER_STATUS_WAITING => 1,
      RESOLVER_STATUS_DONE => 2,
      RESOLVER_STATUS_ERROR => 3);
   for ResolverStatus'Size use 64;

   type Type_Kind is
     (TYPE_NONE,
      TYPE_IPV4,
      TYPE_IPV6,
      TYPE_ANY);
   for Type_Kind use
     (TYPE_NONE => 0,
      TYPE_IPV4 => 1,
      TYPE_IPV6 => 2,
      TYPE_ANY => 3);
   for Type_Kind'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return IP;

   function Resolve_Hostname
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString;

   function Resolve_Hostname_Addresses
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.PackedStringArray;

   function Resolve_Hostname_Queue_Item
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Integer;

   function Get_Resolve_Item_Status (Self : Godot.IP.IP; Id : Integer) return Godot.IP.ResolverStatus;

   function Get_Resolve_Item_Address (Self : Godot.IP.IP; Id : Integer) return Godot.GString;

   function Get_Resolve_Item_Addresses (Self : Godot.IP.IP; Id : Integer) return Godot.GArray;

   procedure Erase_Resolve_Item (Self : Godot.IP.IP; Id : Integer);

   function Get_Local_Addresses (Self : Godot.IP.IP) return Godot.PackedStringArray;

   function Get_Local_Interfaces (Self : Godot.IP.IP) return Godot.GArray;

   procedure Clear_Cache (Self : Godot.IP.IP; Hostname : Godot.GString := +"");

   --  Make Extended, an Ada type derived from IP, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.IP.IP with private;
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

end Godot.IP;
