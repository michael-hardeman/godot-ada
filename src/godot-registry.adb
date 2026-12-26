with Ada.Unchecked_Conversion;
with Ada.Containers.Hashed_Maps;
with Interfaces;
with System.Storage_Elements;
with Godot.Runtime;
with Godot.Thin;

package body Godot.Registry is

   use type System.Address;
   use type Thin.GDExtensionBool;
   use type Thin.GDExtensionObjectPtr;

   --  Registered classes, most recent first.
   Classes : Class_Access;

   function Hash (Key : System.Address) return Ada.Containers.Hash_Type is
     (Ada.Containers.Hash_Type'Mod (System.Storage_Elements."/" (System.Storage_Elements.To_Integer (Key), 8)));

   type Instance_Entry is record
      Instance : System.Address;
      Class    : Class_Access;
   end record;

   --  Engine object to Ada instance, for every live instance of a registered class.
   package Instance_Maps is new Ada.Containers.Hashed_Maps
     (Key_Type => System.Address, Element_Type => Instance_Entry, Hash => Hash, Equivalent_Keys => "=");

   Instances : Instance_Maps.Map;

   function New_Class
     (Name, Parent    : Standard.String;
      Create          : not null Create_Function;
      Free            : not null Free_Procedure;
      Runs_In_Editor  : Boolean) return Class_Access is
   begin
      return new Class_Info'
        (Name           => new Standard.String'(Name),
         Parent         => new Standard.String'(Parent),
         Create         => Create,
         Free           => Free,
         Runs_In_Editor => Runs_In_Editor,
         Virtuals       => null,
         Registered     => False,
         Next           => null);
   end New_Class;

   procedure Add_Virtual (Class : Class_Access; Name : Standard.String; Thunk : not null Virtual_Thunk) is
   begin
      Class.Virtuals := new Virtual_Entry'(Name => new Standard.String'(Name), Thunk => Thunk, Next => Class.Virtuals);
   end Add_Virtual;

   function Argument (Arguments : System.Address; Index : Positive) return System.Address is
      use System.Storage_Elements;
      Slot : System.Address
        with Import, Address => Arguments + Storage_Offset ((Index - 1) * (System.Address'Size / System.Storage_Unit));
   begin
      return Slot;
   end Argument;

   function Instance_Of (Object : System.Address; Class : Class_Access) return System.Address is
      Cursor : constant Instance_Maps.Cursor := Instances.Find (Object);
   begin
      if Instance_Maps.Has_Element (Cursor) and then Instance_Maps.Element (Cursor).Class = Class then
         return Instance_Maps.Element (Cursor).Instance;
      end if;
      return System.Null_Address;
   end Instance_Of;

   --------------------------
   -- Callbacks of Godot --
   --------------------------

   function To_Class is new Ada.Unchecked_Conversion (System.Address, Class_Access);
   function To_Entry is new Ada.Unchecked_Conversion (System.Address, Virtual_Access);
   function To_Address is new Ada.Unchecked_Conversion (Virtual_Access, System.Address);

   function Create_Instance (Class_Data : System.Address; Notify : Thin.GDExtensionBool)
     return Thin.GDExtensionObjectPtr
     with Convention => C;

   function Create_Instance (Class_Data : System.Address; Notify : Thin.GDExtensionBool)
     return Thin.GDExtensionObjectPtr
   is
      Class       : constant Class_Access := To_Class (Class_Data);
      Parent_Name : aliased Interfaces.Unsigned_64 := 0;
      Class_Name  : aliased Interfaces.Unsigned_64 := 0;
      Object      : Thin.GDExtensionObjectPtr;
      Instance    : System.Address;
   begin
      Runtime.New_String_Name (Parent_Name'Address, Class.Parent.all);
      Object := Thin.classdb_construct_object3 (Thin.GDExtensionConstStringNamePtr (Parent_Name'Address));
      Runtime.Free_String_Name (Parent_Name'Address);
      if Object = Thin.GDExtensionObjectPtr (System.Null_Address) then
         Runtime.Report_Error ("godot_ada: Godot cannot create a " & Class.Parent.all & " for " & Class.Name.all);
         return Object;
      end if;
      Instance := Class.Create (System.Address (Object));
      Instances.Include (System.Address (Object), (Instance, Class));
      Runtime.New_String_Name (Class_Name'Address, Class.Name.all);
      Thin.object_set_instance
        (Object, Thin.GDExtensionConstStringNamePtr (Class_Name'Address), Thin.GDExtensionClassInstancePtr (Instance));
      Runtime.Free_String_Name (Class_Name'Address);
      if Notify /= 0 then
         Runtime.Post_Initialize (System.Address (Object));
      end if;
      return Object;
   exception
      when Error : others =>
         Runtime.Report (Error);
         return Thin.GDExtensionObjectPtr (System.Null_Address);
   end Create_Instance;

   procedure Free_Instance (Class_Data : System.Address; Instance : Thin.GDExtensionClassInstancePtr)
     with Convention => C;

   procedure Free_Instance (Class_Data : System.Address; Instance : Thin.GDExtensionClassInstancePtr) is
      Cursor : Instance_Maps.Cursor := Instances.First;
   begin
      while Instance_Maps.Has_Element (Cursor) loop
         if Instance_Maps.Element (Cursor).Instance = System.Address (Instance) then
            Instances.Delete (Cursor);
            exit;
         end if;
         Instance_Maps.Next (Cursor);
      end loop;
      To_Class (Class_Data).Free (System.Address (Instance));
   exception
      when Error : others =>
         Runtime.Report (Error);
   end Free_Instance;

   function Get_Virtual_Call_Data
     (Class_Data : System.Address; Name : Thin.GDExtensionConstStringNamePtr; Hash : Interfaces.Unsigned_32)
     return System.Address
     with Convention => C;

   function Get_Virtual_Call_Data
     (Class_Data : System.Address; Name : Thin.GDExtensionConstStringNamePtr; Hash : Interfaces.Unsigned_32)
     return System.Address
   is
      pragma Unreferenced (Hash);
      Text    : constant Standard.String := Runtime.Name_To_UTF_8 (System.Address (Name));
      Current : Virtual_Access := To_Class (Class_Data).Virtuals;
   begin
      while Current /= null loop
         if Current.Name.all = Text then
            return To_Address (Current);
         end if;
         Current := Current.Next;
      end loop;
      return System.Null_Address;
   exception
      when Error : others =>
         Runtime.Report (Error);
         return System.Null_Address;
   end Get_Virtual_Call_Data;

   procedure Call_Virtual_With_Data
     (Instance  : Thin.GDExtensionClassInstancePtr;
      Name      : Thin.GDExtensionConstStringNamePtr;
      Call_Data : System.Address;
      Arguments : access constant Thin.GDExtensionConstTypePtr;
      Result    : Thin.GDExtensionTypePtr)
     with Convention => C;

   procedure Call_Virtual_With_Data
     (Instance  : Thin.GDExtensionClassInstancePtr;
      Name      : Thin.GDExtensionConstStringNamePtr;
      Call_Data : System.Address;
      Arguments : access constant Thin.GDExtensionConstTypePtr;
      Result    : Thin.GDExtensionTypePtr)
   is
      pragma Unreferenced (Name);
   begin
      To_Entry (Call_Data).Thunk
        (System.Address (Instance),
         (if Arguments = null then System.Null_Address else Arguments.all'Address),
         System.Address (Result));
   exception
      when Error : others =>
         Runtime.Report (Error);
   end Call_Virtual_With_Data;

   --------------------
   -- Registration --
   --------------------

   procedure Register (Class : Class_Access) is
      Class_Name  : aliased Interfaces.Unsigned_64 := 0;
      Parent_Name : aliased Interfaces.Unsigned_64 := 0;
      Information : aliased constant Thin.GDExtensionClassCreationInfo6 :=
        (is_virtual                  => 0,
         is_abstract                 => 0,
         is_exposed                  => 1,
         is_runtime                  => (if Class.Runs_In_Editor then 0 else 1),
         icon_path                   => Thin.GDExtensionConstStringPtr (System.Null_Address),
         set_func                    => null,
         get_func                    => null,
         get_property_list_func      => null,
         free_property_list_func     => null,
         property_can_revert_func    => null,
         property_get_revert_func    => null,
         validate_property_func      => null,
         notification_func           => null,
         to_string_func              => null,
         reference_func              => null,
         unreference_func            => null,
         create_instance_func        => Create_Instance'Access,
         free_instance_func          => Free_Instance'Access,
         recreate_instance_func      => null,
         get_virtual_func            => null,
         get_virtual_call_data_func  => Get_Virtual_Call_Data'Access,
         call_virtual_with_data_func => Call_Virtual_With_Data'Access,
         class_userdata              => Class.all'Address);
   begin
      if Class.Registered then
         raise Program_Error with "class " & Class.Name.all & " is registered already";
      end if;
      Runtime.New_String_Name (Class_Name'Address, Class.Name.all);
      Runtime.New_String_Name (Parent_Name'Address, Class.Parent.all);
      Thin.classdb_register_extension_class6
        (Runtime.Library, Thin.GDExtensionConstStringNamePtr (Class_Name'Address),
         Thin.GDExtensionConstStringNamePtr (Parent_Name'Address), Information'Access);
      Runtime.Free_String_Name (Class_Name'Address);
      Runtime.Free_String_Name (Parent_Name'Address);
      Class.Registered := True;
      Class.Next := Classes;
      Classes := Class;
   end Register;

   procedure Unregister_All is
      Class_Name : aliased Interfaces.Unsigned_64 := 0;
   begin
      while Classes /= null loop
         Runtime.New_String_Name (Class_Name'Address, Classes.Name.all);
         Thin.classdb_unregister_extension_class
           (Runtime.Library, Thin.GDExtensionConstStringNamePtr (Class_Name'Address));
         Runtime.Free_String_Name (Class_Name'Address);
         Classes.Registered := False;
         Classes := Classes.Next;
      end loop;
   end Unregister_All;

end Godot.Registry;
