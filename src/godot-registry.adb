with Ada.Unchecked_Conversion;
with Ada.Unchecked_Deallocation;
with Ada.Containers.Hashed_Maps;
with System.Storage_Elements;
with Godot.Global_Scope;
with Godot.Runtime;
with Godot.Thin;

package body Godot.Registry is

   use type System.Address;
   use type Thin.GDExtensionBool;
   use type Thin.GDExtensionObjectPtr;
   use type Thin.GDExtensionCallErrorType;
   use type Thin.GDExtensionClassMethodFlags;
   use type Interfaces.Unsigned_32;
   use type Interfaces.Unsigned_64;

   --  Registered classes, most recent first. Changed only by Register and Unregister_All, which run as the library
   --  initializes and shuts down, on the main thread.
   Classes : Class_Access;

   function Hash (Key : System.Address) return Ada.Containers.Hash_Type is
     (Ada.Containers.Hash_Type'Mod (System.Storage_Elements."/" (System.Storage_Elements.To_Integer (Key), 8)));

   --  What Godot holds as the instance of an object of a registered class, and passes back to every callback.
   type Instance_Header is record
      Class    : Class_Access;
      Instance : System.Address;  --  The Ada object.
      Object   : System.Address;  --  The engine object.
   end record;
   type Header_Access is access Instance_Header;
   pragma No_Strict_Aliasing (Header_Access);

   function To_Header is new Ada.Unchecked_Conversion (Thin.GDExtensionClassInstancePtr, Header_Access);
   function To_Instance is new Ada.Unchecked_Conversion (Header_Access, Thin.GDExtensionClassInstancePtr);
   procedure Deallocate is new Ada.Unchecked_Deallocation (Instance_Header, Header_Access);

   --  Engine object to header, for every live instance of a registered class.
   package Instance_Maps is new Ada.Containers.Hashed_Maps
     (Key_Type => System.Address, Element_Type => Header_Access, Hash => Hash, Equivalent_Keys => "=");

   --  Godot creates and frees objects on any thread.
   protected Instances is
      procedure Include (Header : Header_Access);
      procedure Delete (Object : System.Address);
      procedure Find (Object : System.Address; Header : out Header_Access);
   private
      Map : Instance_Maps.Map;
   end Instances;

   protected body Instances is

      procedure Include (Header : Header_Access) is
      begin
         Map.Include (Header.Object, Header);
      end Include;

      procedure Delete (Object : System.Address) is
      begin
         Map.Delete (Object);
      end Delete;

      procedure Find (Object : System.Address; Header : out Header_Access) is
         Cursor : constant Instance_Maps.Cursor := Map.Find (Object);
      begin
         Header := (if Instance_Maps.Has_Element (Cursor) then Instance_Maps.Element (Cursor) else null);
      end Find;

   end Instances;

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
         Notify         => null,
         Methods        => null,
         Registered     => False,
         Next           => null,
         others         => <>);
   end New_Class;

   procedure Add_Virtual (Class : Class_Access; Name : Standard.String; Thunk : not null Virtual_Thunk) is
   begin
      Class.Virtuals := new Virtual_Entry'(Name => new Standard.String'(Name), Thunk => Thunk, Next => Class.Virtuals);
   end Add_Virtual;

   procedure Set_Notification (Class : Class_Access; Notify : not null Notify_Procedure) is
   begin
      Class.Notify := Notify;
   end Set_Notification;

   procedure Set_Options
     (Class        : Class_Access;
      Is_Abstract  : Boolean;
      Is_Virtual   : Boolean;
      Icon         : Standard.String;
      Image        : Image_Function;
      Revert       : Revert_Function;
      Validate     : Validate_Procedure;
      Get_Property : Get_Function;
      Set_Property : Set_Function;
      List         : List_Function) is
   begin
      Class.Is_Abstract := Is_Abstract;
      Class.Is_Virtual := Is_Virtual;
      Class.Icon := (if Icon = "" then null else new Standard.String'(Icon));
      Class.Image := Image;
      Class.Revert := Revert;
      Class.Validate := Validate;
      Class.Get_Property := Get_Property;
      Class.Set_Property := Set_Property;
      Class.List := List;
   end Set_Options;

   function Argument (Arguments : System.Address; Index : Positive) return System.Address is
      use System.Storage_Elements;
      Slot : System.Address
        with Import, Address => Arguments + Storage_Offset ((Index - 1) * (System.Address'Size / System.Storage_Unit));
   begin
      return Slot;
   end Argument;

   function Instance_Of (Object : System.Address; Class : Class_Access) return System.Address is
      Header : Header_Access;
   begin
      Instances.Find (Object, Header);
      --  The header stays valid while the caller holds a wrapper of Object, which keeps the object alive.
      return (if Header /= null and then Header.Class = Class then Header.Instance else System.Null_Address);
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
      Header      : Header_Access;
   begin
      Runtime.New_String_Name (Parent_Name'Address, Class.Parent.all);
      Object := Thin.classdb_construct_object3 (Thin.GDExtensionConstStringNamePtr (Parent_Name'Address));
      Runtime.Free_String_Name (Parent_Name'Address);
      if Object = Thin.GDExtensionObjectPtr (System.Null_Address) then
         Runtime.Report_Error ("godot_ada: Godot cannot create a " & Class.Parent.all & " for " & Class.Name.all);
         return Object;
      end if;
      Header := new Instance_Header'(Class, Class.Create (System.Address (Object)), System.Address (Object));
      Instances.Include (Header);
      Runtime.New_String_Name (Class_Name'Address, Class.Name.all);
      Thin.object_set_instance
        (Object, Thin.GDExtensionConstStringNamePtr (Class_Name'Address), To_Instance (Header));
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

   --  After a hot reload: a new Ada instance for an engine object that outlived the old library. Godot restores
   --  its properties afterwards; other fields of the Ada object start from their defaults.
   function Recreate_Instance (Class_Data : System.Address; Object : Thin.GDExtensionObjectPtr)
     return Thin.GDExtensionClassInstancePtr
     with Convention => C;

   function Recreate_Instance (Class_Data : System.Address; Object : Thin.GDExtensionObjectPtr)
     return Thin.GDExtensionClassInstancePtr
   is
      Class      : constant Class_Access := To_Class (Class_Data);
      Class_Name : aliased Interfaces.Unsigned_64 := 0;
      Header     : constant Header_Access :=
        new Instance_Header'(Class, Class.Create (System.Address (Object)), System.Address (Object));
   begin
      Instances.Include (Header);
      Runtime.New_String_Name (Class_Name'Address, Class.Name.all);
      Thin.object_set_instance
        (Object, Thin.GDExtensionConstStringNamePtr (Class_Name'Address), To_Instance (Header));
      Runtime.Free_String_Name (Class_Name'Address);
      return To_Instance (Header);
   exception
      when Error : others =>
         Runtime.Report (Error);
         return Thin.GDExtensionClassInstancePtr (System.Null_Address);
   end Recreate_Instance;

   procedure Free_Instance (Class_Data : System.Address; Instance : Thin.GDExtensionClassInstancePtr)
     with Convention => C;

   procedure Free_Instance (Class_Data : System.Address; Instance : Thin.GDExtensionClassInstancePtr) is
      pragma Unreferenced (Class_Data);
      Header : Header_Access := To_Header (Instance);
   begin
      Instances.Delete (Header.Object);
      Header.Class.Free (Header.Instance);
      Deallocate (Header);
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
        (To_Header (Instance).Instance,
         (if Arguments = null then System.Null_Address else Arguments.all'Address),
         System.Address (Result));
   exception
      when Error : others =>
         Runtime.Report (Error);
   end Call_Virtual_With_Data;

   procedure Notification
     (Instance : Thin.GDExtensionClassInstancePtr; What : Interfaces.Integer_32; Reversed : Thin.GDExtensionBool)
     with Convention => C;

   procedure Notification
     (Instance : Thin.GDExtensionClassInstancePtr; What : Interfaces.Integer_32; Reversed : Thin.GDExtensionBool)
   is
      pragma Unreferenced (Reversed);
      Header : constant Header_Access := To_Header (Instance);
   begin
      Header.Class.Notify (Header.Instance, Integer (What));
   exception
      when Error : others =>
         Runtime.Report (Error);
   end Notification;

   function Name_Of (Name : Thin.GDExtensionConstStringNamePtr) return Standard.String is
     (Runtime.Name_To_UTF_8 (System.Address (Name)));

   procedure To_String
     (Instance : Thin.GDExtensionClassInstancePtr;
      Valid    : access Thin.GDExtensionBool;
      Text     : Thin.GDExtensionStringPtr)
     with Convention => C;

   procedure To_String
     (Instance : Thin.GDExtensionClassInstancePtr;
      Valid    : access Thin.GDExtensionBool;
      Text     : Thin.GDExtensionStringPtr)
   is
      Header : constant Header_Access := To_Header (Instance);
   begin
      Store (System.Address (Text), GString'(+Header.Class.Image (Header.Instance)));
      Valid.all := 1;
   exception
      when Error : others =>
         Runtime.Report (Error);
         Valid.all := 0;
   end To_String;

   function Can_Revert (Instance : Thin.GDExtensionClassInstancePtr; Name : Thin.GDExtensionConstStringNamePtr)
     return Thin.GDExtensionBool
     with Convention => C;

   function Can_Revert (Instance : Thin.GDExtensionClassInstancePtr; Name : Thin.GDExtensionConstStringNamePtr)
     return Thin.GDExtensionBool
   is
      Header : constant Header_Access := To_Header (Instance);
      Value  : Variant;
   begin
      return (if Header.Class.Revert (Header.Instance, Name_Of (Name), Value) then 1 else 0);
   exception
      when Error : others =>
         Runtime.Report (Error);
         return 0;
   end Can_Revert;

   function Get_Revert
     (Instance : Thin.GDExtensionClassInstancePtr;
      Name     : Thin.GDExtensionConstStringNamePtr;
      Result   : Thin.GDExtensionVariantPtr) return Thin.GDExtensionBool
     with Convention => C;

   function Get_Revert
     (Instance : Thin.GDExtensionClassInstancePtr;
      Name     : Thin.GDExtensionConstStringNamePtr;
      Result   : Thin.GDExtensionVariantPtr) return Thin.GDExtensionBool
   is
      Header : constant Header_Access := To_Header (Instance);
      Value  : Variant;
   begin
      if Header.Class.Revert (Header.Instance, Name_Of (Name), Value) then
         Store (System.Address (Result), Value);
         return 1;
      end if;
      return 0;
   exception
      when Error : others =>
         Runtime.Report (Error);
         return 0;
   end Get_Revert;

   function Validate (Instance : Thin.GDExtensionClassInstancePtr; Property : access Thin.GDExtensionPropertyInfo)
     return Thin.GDExtensionBool
     with Convention => C;

   function Validate (Instance : Thin.GDExtensionClassInstancePtr; Property : access Thin.GDExtensionPropertyInfo)
     return Thin.GDExtensionBool
   is
      Header : constant Header_Access := To_Header (Instance);
      Usage  : Interfaces.Unsigned_64 := Interfaces.Unsigned_64 (Property.usage);
   begin
      Header.Class.Validate (Header.Instance, Name_Of (Thin.GDExtensionConstStringNamePtr (Property.name)), Usage);
      Property.usage := Interfaces.Unsigned_32 (Usage and 16#FFFF_FFFF#);
      return 1;
   exception
      when Error : others =>
         Runtime.Report (Error);
         return 0;
   end Validate;

   function Get_Property
     (Instance : Thin.GDExtensionClassInstancePtr;
      Name     : Thin.GDExtensionConstStringNamePtr;
      Result   : Thin.GDExtensionVariantPtr) return Thin.GDExtensionBool
     with Convention => C;

   function Get_Property
     (Instance : Thin.GDExtensionClassInstancePtr;
      Name     : Thin.GDExtensionConstStringNamePtr;
      Result   : Thin.GDExtensionVariantPtr) return Thin.GDExtensionBool
   is
      Header : constant Header_Access := To_Header (Instance);
      Value  : Variant;
   begin
      if Header.Class.Get_Property (Header.Instance, Name_Of (Name), Value) then
         Store (System.Address (Result), Value);
         return 1;
      end if;
      return 0;
   exception
      when Error : others =>
         Runtime.Report (Error);
         return 0;
   end Get_Property;

   function Set_Property
     (Instance : Thin.GDExtensionClassInstancePtr;
      Name     : Thin.GDExtensionConstStringNamePtr;
      Value    : Thin.GDExtensionConstVariantPtr) return Thin.GDExtensionBool
     with Convention => C;

   function Set_Property
     (Instance : Thin.GDExtensionClassInstancePtr;
      Name     : Thin.GDExtensionConstStringNamePtr;
      Value    : Thin.GDExtensionConstVariantPtr) return Thin.GDExtensionBool
   is
      Header : constant Header_Access := To_Header (Instance);
   begin
      return (if Header.Class.Set_Property (Header.Instance, Name_Of (Name), Variant_At (System.Address (Value)))
              then 1 else 0);
   exception
      when Error : others =>
         Runtime.Report (Error);
         return 0;
   end Set_Property;

   --  A list given to Godot by Get_Property_List, kept until Godot hands it back to Free_Property_List: the Ada
   --  values its entries point into, and the entries.
   type Info_List is array (Positive range <>) of aliased Thin.GDExtensionPropertyInfo;
   type Property_Block (Count : Natural) is record
      Items    : Properties.Property_List (1 .. Count);
      No_Class : StringName;
      Infos    : Info_List (1 .. Count);
   end record;
   type Block_Access is access Property_Block;
   procedure Free is new Ada.Unchecked_Deallocation (Property_Block, Block_Access);

   package Block_Maps is new Ada.Containers.Hashed_Maps
     (Key_Type => System.Address, Element_Type => Block_Access, Hash => Hash, Equivalent_Keys => "=");

   --  Godot may list properties on any thread.
   protected Blocks is
      procedure Include (Block : Block_Access);
      procedure Take (List : System.Address; Block : out Block_Access);
   private
      Map : Block_Maps.Map;
   end Blocks;

   protected body Blocks is

      procedure Include (Block : Block_Access) is
      begin
         Map.Include (Block.Infos (1)'Address, Block);
      end Include;

      procedure Take (List : System.Address; Block : out Block_Access) is
         Cursor : Block_Maps.Cursor := Map.Find (List);
      begin
         Block := (if Block_Maps.Has_Element (Cursor) then Block_Maps.Element (Cursor) else null);
         if Block /= null then
            Map.Delete (Cursor);
         end if;
      end Take;

   end Blocks;

   function Get_Property_List (Instance : Thin.GDExtensionClassInstancePtr; Count : access Interfaces.Unsigned_32)
     return access constant Thin.GDExtensionPropertyInfo
     with Convention => C;

   function Get_Property_List (Instance : Thin.GDExtensionClassInstancePtr; Count : access Interfaces.Unsigned_32)
     return access constant Thin.GDExtensionPropertyInfo
   is
      Header : constant Header_Access := To_Header (Instance);
      Items  : constant Properties.Property_List := Header.Class.List (Header.Instance);
      Block  : Block_Access;
   begin
      Count.all := 0;
      if Items'Length = 0 then
         return null;
      end if;
      Block := new Property_Block'(Count => Items'Length, Items => Items, Infos => <>, No_Class => <>);
      for Index in Block.Items'Range loop
         declare
            Item : Properties.Property renames Block.Items (Index);
         begin
            Block.Infos (Index) :=
              (C_type      => Thin.GDExtensionVariantType (Variant_Type'Enum_Rep (Item.Kind)),
               name        => Thin.GDExtensionStringNamePtr (Item.Name.Value.Native'Address),
               class_name  => Thin.GDExtensionStringNamePtr (Block.No_Class.Value.Native'Address),
               hint        => Interfaces.Unsigned_32 (Global_Scope.PropertyHint'Enum_Rep (Item.Hint)),
               hint_string => Thin.GDExtensionStringPtr (Item.Hint_String.Value.Native'Address),
               usage       => Interfaces.Unsigned_32 (Interfaces.Unsigned_64 (Item.Usage) and 16#FFFF_FFFF#)
                 + (if Item.Kind = TYPE_NIL then 131_072 else 0));  --  PROPERTY_USAGE_NIL_IS_VARIANT
         end;
      end loop;
      Blocks.Include (Block);
      Count.all := Interfaces.Unsigned_32 (Items'Length);
      return Block.Infos (1)'Access;
   exception
      when Error : others =>
         Runtime.Report (Error);
         Count.all := 0;
         return null;
   end Get_Property_List;

   procedure Free_Property_List
     (Instance : Thin.GDExtensionClassInstancePtr;
      List     : access constant Thin.GDExtensionPropertyInfo;
      Count    : Interfaces.Unsigned_32)
     with Convention => C;

   procedure Free_Property_List
     (Instance : Thin.GDExtensionClassInstancePtr;
      List     : access constant Thin.GDExtensionPropertyInfo;
      Count    : Interfaces.Unsigned_32)
   is
      pragma Unreferenced (Instance, Count);
      Block : Block_Access;
   begin
      if List /= null then
         Blocks.Take (List.all'Address, Block);
         Free (Block);
      end if;
   exception
      when Error : others =>
         Runtime.Report (Error);
   end Free_Property_List;

   --------------------
   -- Registration --
   --------------------

   procedure Register (Class : Class_Access) is
      Icon_Path   : constant GString := +(if Class.Icon = null then "" else Class.Icon.all);
      Class_Name  : aliased Interfaces.Unsigned_64 := 0;
      Parent_Name : aliased Interfaces.Unsigned_64 := 0;
      Information : aliased constant Thin.GDExtensionClassCreationInfo6 :=
        (is_virtual                  => (if Class.Is_Virtual then 1 else 0),
         is_abstract                 => (if Class.Is_Abstract then 1 else 0),
         is_exposed                  => 1,
         is_runtime                  => (if Class.Runs_In_Editor then 0 else 1),
         icon_path                   => Thin.GDExtensionConstStringPtr (Icon_Path.Value.Native'Address),
         set_func                    => (if Class.Set_Property = null then null else Set_Property'Access),
         get_func                    => (if Class.Get_Property = null then null else Get_Property'Access),
         get_property_list_func      => (if Class.List = null then null else Get_Property_List'Access),
         free_property_list_func     => (if Class.List = null then null else Free_Property_List'Access),
         property_can_revert_func    => (if Class.Revert = null then null else Can_Revert'Access),
         property_get_revert_func    => (if Class.Revert = null then null else Get_Revert'Access),
         validate_property_func      => (if Class.Validate = null then null else Validate'Access),
         notification_func           => (if Class.Notify = null then null else Notification'Access),
         to_string_func              => (if Class.Image = null then null else To_String'Access),
         reference_func              => null,
         unreference_func            => null,
         create_instance_func        => Create_Instance'Access,
         free_instance_func          => Free_Instance'Access,
         recreate_instance_func      => Recreate_Instance'Access,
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

   PROPERTY_USAGE_DEFAULT : constant := 6;

   procedure Add_Signal (Class : Class_Access; Name : Standard.String; Arguments : Signals.Argument_List) is
      Class_Name  : aliased Interfaces.Unsigned_64 := 0;
      Signal_Name : aliased Interfaces.Unsigned_64 := 0;
      No_Class    : aliased Interfaces.Unsigned_64 := 0;  --  An empty StringName.
      No_Hint     : aliased Interfaces.Unsigned_64 := 0;  --  An empty String.
      Information : aliased array (1 .. Integer'Max (Arguments'Length, 1)) of aliased Thin.GDExtensionPropertyInfo;
   begin
      if Class = null or else not Class.Registered then
         raise Program_Error with "add signal " & Name & ": register the class first";
      end if;
      for Index in Arguments'Range loop
         Information (Index - Arguments'First + 1) :=
           (C_type      => Thin.GDExtensionVariantType (Variant_Type'Enum_Rep (Arguments (Index).Kind)),
            name        => Thin.GDExtensionStringNamePtr (Arguments (Index).Name.Value.Native'Address),
            class_name  => Thin.GDExtensionStringNamePtr (No_Class'Address),
            hint        => 0,
            hint_string => Thin.GDExtensionStringPtr (No_Hint'Address),
            usage       => PROPERTY_USAGE_DEFAULT);
      end loop;
      Runtime.New_String_Name (Class_Name'Address, Class.Name.all);
      Runtime.New_String_Name (Signal_Name'Address, Name);
      Thin.classdb_register_extension_class_signal
        (Runtime.Library, Thin.GDExtensionConstStringNamePtr (Class_Name'Address),
         Thin.GDExtensionConstStringNamePtr (Signal_Name'Address), Information (1)'Access,
         Thin.GDExtensionInt (Arguments'Length));
      Runtime.Free_String_Name (Class_Name'Address);
      Runtime.Free_String_Name (Signal_Name'Address);
   end Add_Signal;

   -------------
   -- Methods --
   -------------

   PROPERTY_USAGE_NIL_IS_VARIANT : constant := 131_072;

   type Kind_List is array (Positive range <>) of Variant_Type;

   type Pointer_List is array (Positive range <>) of aliased Thin.GDExtensionVariantPtr;

   --  What Godot holds as the userdata of a method, until Unregister_All frees it with its class.
   type Method_Entry (Count, Optional : Natural) is record
      Name     : Text;
      Binding  : Binding_Access;
      Kinds    : Kind_List (1 .. Count);
      Returns  : Boolean;
      Result   : Variant_Type;
      Static   : Boolean;
      Defaults : Variant_Array (1 .. Optional);  --  Of the last Optional arguments.
      Pointers : Pointer_List (1 .. Optional);   --  To Defaults, for Godot.
      Next     : Method_Access;                  --  The class's other methods.
   end record;

   function To_Method is new Ada.Unchecked_Conversion (System.Address, Method_Access);

   function Thin_Type (Kind : Variant_Type) return Thin.GDExtensionVariantType is
     (Thin.GDExtensionVariantType (Variant_Type'Enum_Rep (Kind)));

   --  Make Value of type Kind, converting it if Godot can (an int for a float). False if it cannot.
   function Coerce (Value : in out Variant; Kind : Variant_Type) return Boolean is
      Actual : constant Variant_Type := Get_Type (Value);
   begin
      if Kind = TYPE_NIL or else Actual = Kind then
         return True;
      elsif Thin.variant_can_convert_strict (Thin_Type (Actual), Thin_Type (Kind)) = 0 then
         return False;
      end if;
      declare
         Source    : aliased constant Thin.GDExtensionConstVariantPtr :=
           Thin.GDExtensionConstVariantPtr (Value.Value.Native'Address);
         Error     : aliased Thin.GDExtensionCallError := (Thin.GDEXTENSION_CALL_OK, 0, 0);
         Converted : Variant;  --  Nil: holds nothing, so the engine may construct over it.
      begin
         Thin.variant_construct
           (Thin_Type (Kind), Thin.GDExtensionUninitializedVariantPtr (Converted.Value.Native'Address),
            Source'Access, 1, Error'Access);
         if Error.error /= Thin.GDEXTENSION_CALL_OK then
            return False;
         end if;
         Value := Converted;
         return True;
      end;
   end Coerce;

   --  The Ada object a method runs on: none for a static method.
   function Object_Of (Method : Method_Access; Instance : Thin.GDExtensionClassInstancePtr) return System.Address is
     (if Method.Static then System.Null_Address else To_Header (Instance).Instance);

   procedure Check_Result (Method : Method_Access; Value : in out Variant) is
   begin
      if not Coerce (Value, Method.Result) then
         raise Godot_Error with Method.Name.all & " returned a " & Get_Type (Value)'Image & ", not a "
           & Method.Result'Image;
      end if;
   end Check_Result;

   procedure Call_Method
     (Data      : System.Address;
      Instance  : Thin.GDExtensionClassInstancePtr;
      Arguments : access constant Thin.GDExtensionConstVariantPtr;
      Count     : Thin.GDExtensionInt;
      Result    : Thin.GDExtensionVariantPtr;
      Error     : access Thin.GDExtensionCallError)
     with Convention => C;

   procedure Call_Method
     (Data      : System.Address;
      Instance  : Thin.GDExtensionClassInstancePtr;
      Arguments : access constant Thin.GDExtensionConstVariantPtr;
      Count     : Thin.GDExtensionInt;
      Result    : Thin.GDExtensionVariantPtr;
      Error     : access Thin.GDExtensionCallError)
   is
      Method : constant Method_Access := To_Method (Data);
   begin
      Error.all := (Thin.GDEXTENSION_CALL_OK, 0, 0);
      if Natural (Count) < Method.Count - Method.Optional then
         Error.all :=
           (Thin.GDEXTENSION_CALL_ERROR_TOO_FEW_ARGUMENTS, 0, Interfaces.Integer_32 (Method.Count - Method.Optional));
         return;
      elsif Natural (Count) > Method.Count then
         Error.all := (Thin.GDEXTENSION_CALL_ERROR_TOO_MANY_ARGUMENTS, 0, Interfaces.Integer_32 (Method.Count));
         return;
      end if;
      declare
         Values : Variant_Array (1 .. Method.Count);
         Value  : Variant;
      begin
         for Index in Values'Range loop
            Values (Index) :=
              (if Index <= Natural (Count) then Variant_At (Argument (Arguments.all'Address, Index))
               else Method.Defaults (Index - (Method.Count - Method.Optional)));
            if not Coerce (Values (Index), Method.Kinds (Index)) then
               Error.all :=
                 (Thin.GDEXTENSION_CALL_ERROR_INVALID_ARGUMENT, Interfaces.Integer_32 (Index - 1),
                  Interfaces.Integer_32 (Variant_Type'Enum_Rep (Method.Kinds (Index))));
               return;
            end if;
         end loop;
         Method.Binding.Invoke (Object_Of (Method, Instance), Values, Value);
         if Method.Returns then
            Check_Result (Method, Value);
            Store (System.Address (Result), Value);
         end if;
      end;
   exception
      when Failure : others =>
         Runtime.Report (Failure);
   end Call_Method;

   --  Converters between Variants and the values of each type, for ptrcall.
   Conversions : array (Variant_Type) of Runtime.Variant_Conversion_Cache;

   --  The ptrcall form, used by Godot (validated GDScript calls among others) when every type is known: Arguments
   --  point to values of the declared types, Result to an initialized value of the result type. Only methods with no
   --  Variant argument or result get one.
   procedure Call_Method_Pointers
     (Data      : System.Address;
      Instance  : Thin.GDExtensionClassInstancePtr;
      Arguments : access constant Thin.GDExtensionConstTypePtr;
      Result    : Thin.GDExtensionTypePtr)
     with Convention => C;

   procedure Call_Method_Pointers
     (Data      : System.Address;
      Instance  : Thin.GDExtensionClassInstancePtr;
      Arguments : access constant Thin.GDExtensionConstTypePtr;
      Result    : Thin.GDExtensionTypePtr)
   is
      use type Thin.GDExtensionPtrDestructor;
      Method : constant Method_Access := To_Method (Data);
      Values : Variant_Array (1 .. Method.Count);
      Value  : Variant;
   begin
      for Index in Values'Range loop
         Runtime.To_Variant
           (Conversions (Method.Kinds (Index)), Thin_Type (Method.Kinds (Index)),
            Argument (Arguments.all'Address, Index), Values (Index).Value.Native'Address);
      end loop;
      Method.Binding.Invoke (Object_Of (Method, Instance), Values, Value);
      if Method.Returns then
         Check_Result (Method, Value);
         declare
            Destroy : constant Thin.GDExtensionPtrDestructor :=
              Thin.variant_get_ptr_destructor (Thin_Type (Method.Result));
         begin
            if Destroy /= null then
               Destroy (Result);
            end if;
         end;
         Runtime.From_Variant
           (Conversions (Method.Result), Thin_Type (Method.Result), Value.Value.Native'Address,
            System.Address (Result));
         --  Value's reference goes with it; the receiving Variant or Ref expects one of its own.
         if Method.Result = TYPE_OBJECT then
            declare
               Object : System.Address with Import, Address => System.Address (Result);
            begin
               if Object /= System.Null_Address and then To_Object (Value).Counted then
                  Runtime.Reference (Object);
               end if;
            end;
         end if;
      end if;
   exception
      when Failure : others =>
         Runtime.Report (Failure);
   end Call_Method_Pointers;

   function Property_Info (Name : StringName; Kind : Variant_Type; Class_Name : StringName; Hint_String : GString)
     return Thin.GDExtensionPropertyInfo
   is
     (C_type      => Thin_Type (Kind),
      name        => Thin.GDExtensionStringNamePtr (Name.Value.Native'Address),
      class_name  => Thin.GDExtensionStringNamePtr (Class_Name.Value.Native'Address),
      hint        => 0,
      hint_string => Thin.GDExtensionStringPtr (Hint_String.Value.Native'Address),
      usage       => PROPERTY_USAGE_DEFAULT + (if Kind = TYPE_NIL then PROPERTY_USAGE_NIL_IS_VARIANT else 0));

   --  Class, once checked to be registered: the first declaration of what adds to a class, so it runs first.
   function Registered (Class : Class_Access; What : Standard.String) return not null Class_Access is
   begin
      if Class = null or else not Class.Registered then
         raise Program_Error with What & ": register the class first";
      end if;
      return Class;
   end Registered;

   procedure Add_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Binding   : not null Binding_Access;
      Arguments : Signals.Argument_List;
      Returns   : Boolean;
      Result    : Variant_Type;
      Defaults  : Variant_Array := NO_VARIANTS;
      Static    : Boolean := False)
   is
      Checked     : constant Class_Access := Registered (Class, "add method " & Name);
      Count       : constant Natural := Arguments'Length;
      Method      : constant Method_Access :=
        new Method_Entry'(Count    => Count,
                          Optional => Defaults'Length,
                          Name     => new Standard.String'(Checked.Name.all & "." & Name),
                          Binding  => Binding,
                          Kinds    => [for Index in 1 .. Count => Arguments (Arguments'First + Index - 1).Kind],
                          Returns  => Returns,
                          Result   => Result,
                          Static   => Static,
                          Defaults => Defaults,
                          Pointers => [others => Thin.GDExtensionVariantPtr (System.Null_Address)],
                          Next     => Checked.Methods);
      --  A Variant argument or result has no ptrcall form here (Godot passes a Variant's payload, not the Variant),
      --  so such a method is declared vararg, which Godot always calls with Variants.
      Any_Variant : constant Boolean :=
        (Returns and then Result = TYPE_NIL) or else (for some Item of Arguments => Item.Kind = TYPE_NIL);
      Method_Name : constant StringName := +Name;
      Class_Name  : constant StringName := +Checked.Name.all;
      No_Class    : constant StringName := Empty;
      No_Hint     : constant GString := Empty;
      Infos       : aliased array (1 .. Integer'Max (Count, 1)) of aliased Thin.GDExtensionPropertyInfo;
      Metadata    : aliased array (1 .. Integer'Max (Count, 1))
        of aliased Thin.GDExtensionClassMethodArgumentMetadata :=
          [others => Thin.GDEXTENSION_METHOD_ARGUMENT_METADATA_NONE];
      Return_Info : aliased Thin.GDExtensionPropertyInfo := Property_Info (Empty, Result, No_Class, No_Hint);
   begin
      if Defaults'Length > Count then
         raise Program_Error with "add method " & Name & ": more defaults than arguments";
      end if;
      for Index in Method.Defaults'Range loop
         Method.Pointers (Index) := Thin.GDExtensionVariantPtr (Method.Defaults (Index).Value.Native'Address);
      end loop;
      for Index in 1 .. Count loop
         Infos (Index) := Property_Info
           (Arguments (Arguments'First + Index - 1).Name, Method.Kinds (Index), No_Class, No_Hint);
      end loop;
      declare
         Information : aliased constant Thin.GDExtensionClassMethodInfo :=
           (name                   => Thin.GDExtensionStringNamePtr (Method_Name.Value.Native'Address),
            method_userdata        => Method.all'Address,
            call_func              => Call_Method'Access,
            ptrcall_func           => (if Any_Variant then null else Call_Method_Pointers'Access),
            method_flags           => Interfaces.Unsigned_32
              (Thin.GDEXTENSION_METHOD_FLAG_NORMAL + (if Any_Variant then Thin.GDEXTENSION_METHOD_FLAG_VARARG else 0)
               + (if Static then Thin.GDEXTENSION_METHOD_FLAG_STATIC else 0)),
            has_return_value       => (if Returns then 1 else 0),
            return_value_info      => Return_Info'Unchecked_Access,
            return_value_metadata  => Thin.GDEXTENSION_METHOD_ARGUMENT_METADATA_NONE,
            argument_count         => Interfaces.Unsigned_32 (Count),
            arguments_info         => (if Count = 0 then null else Infos (1)'Unchecked_Access),
            arguments_metadata     => (if Count = 0 then null else Metadata (1)'Unchecked_Access),
            default_argument_count => Interfaces.Unsigned_32 (Defaults'Length),
            default_arguments      => (if Defaults'Length = 0 then null else Method.Pointers (1)'Access));
      begin
         Thin.classdb_register_extension_class_method
           (Runtime.Library, Thin.GDExtensionConstStringNamePtr (Class_Name.Value.Native'Address),
            Information'Access);
      end;
      Checked.Methods := Method;
   end Add_Method;

   type Static_Procedure is new Method_Binding with record
      Call : Callables.Procedure_Access;
   end record;

   overriding procedure Invoke
     (Self : Static_Procedure; Instance : System.Address; Arguments : Variant_Array; Result : in out Variant);

   overriding procedure Invoke
     (Self : Static_Procedure; Instance : System.Address; Arguments : Variant_Array; Result : in out Variant)
   is
      pragma Unreferenced (Instance, Result);
   begin
      Self.Call (Arguments);
   end Invoke;

   type Static_Function is new Method_Binding with record
      Call : Callables.Function_Access;
   end record;

   overriding procedure Invoke
     (Self : Static_Function; Instance : System.Address; Arguments : Variant_Array; Result : in out Variant);

   overriding procedure Invoke
     (Self : Static_Function; Instance : System.Address; Arguments : Variant_Array; Result : in out Variant)
   is
      pragma Unreferenced (Instance);
   begin
      Self.Call (Arguments, Result);
   end Invoke;

   procedure Add_Static_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Call      : not null Callables.Procedure_Access;
      Arguments : Signals.Argument_List;
      Defaults  : Variant_Array) is
   begin
      Add_Method
        (Class, Name, new Static_Procedure'(Call => Call), Arguments, False, TYPE_NIL, Defaults, Static => True);
   end Add_Static_Method;

   procedure Add_Static_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Call      : not null Callables.Function_Access;
      Arguments : Signals.Argument_List;
      Result    : Variant_Type;
      Defaults  : Variant_Array) is
   begin
      Add_Method
        (Class, Name, new Static_Function'(Call => Call), Arguments, True, Result, Defaults, Static => True);
   end Add_Static_Method;

   procedure Add_Property
     (Class       : Class_Access;
      Name        : Standard.String;
      Kind        : Variant_Type;
      Hint        : Interfaces.Unsigned_32;
      Hint_String : Standard.String;
      Usage       : Interfaces.Unsigned_32;
      Setter      : Standard.String;
      Getter      : Standard.String;
      Index       : Long_Long_Integer := -1)
   is
      Checked       : constant Class_Access := Registered (Class, "add property " & Name);
      Class_Name    : constant StringName := +Checked.Name.all;
      Property_Name : constant StringName := +Name;
      Setter_Name   : constant StringName := +Setter;
      Getter_Name   : constant StringName := +Getter;
      No_Class      : constant StringName := Empty;
      Hint_Text     : constant GString := +Hint_String;
      Information   : aliased Thin.GDExtensionPropertyInfo :=
        Property_Info (Property_Name, Kind, No_Class, Hint_Text);
   begin
      Information.hint := Hint;
      Information.usage := Usage + (if Kind = TYPE_NIL then PROPERTY_USAGE_NIL_IS_VARIANT else 0);
      if Index = -1 then
         Thin.classdb_register_extension_class_property
           (Runtime.Library, Thin.GDExtensionConstStringNamePtr (Class_Name.Value.Native'Address),
            Information'Access, Thin.GDExtensionConstStringNamePtr (Setter_Name.Value.Native'Address),
            Thin.GDExtensionConstStringNamePtr (Getter_Name.Value.Native'Address));
      else
         Thin.classdb_register_extension_class_property_indexed
           (Runtime.Library, Thin.GDExtensionConstStringNamePtr (Class_Name.Value.Native'Address),
            Information'Access, Thin.GDExtensionConstStringNamePtr (Setter_Name.Value.Native'Address),
            Thin.GDExtensionConstStringNamePtr (Getter_Name.Value.Native'Address), Thin.GDExtensionInt (Index));
      end if;
   end Add_Property;

   function Name_Pointer (Name : StringName) return Thin.GDExtensionConstStringNamePtr is
     (Thin.GDExtensionConstStringNamePtr (Name.Value.Native'Address));

   procedure Add_Constant
     (Class : Class_Access; Enum_Name, Name : Standard.String; Value : Interfaces.Integer_64; Bitfield : Boolean)
   is
      Checked       : constant Class_Access := Registered (Class, "add constant " & Name);
      Class_Name    : constant StringName := +Checked.Name.all;
      Enum          : constant StringName := +Enum_Name;
      Constant_Name : constant StringName := +Name;
   begin
      Thin.classdb_register_extension_class_integer_constant
        (Runtime.Library, Name_Pointer (Class_Name), Name_Pointer (Enum), Name_Pointer (Constant_Name),
         Thin.GDExtensionInt (Value), (if Bitfield then 1 else 0));
   end Add_Constant;

   procedure Add_Group (Class : Class_Access; Name, Prefix : Standard.String; Subgroup : Boolean) is
      Checked     : constant Class_Access := Registered (Class, "add group " & Name);
      Class_Name  : constant StringName := +Checked.Name.all;
      Group_Name  : constant GString := +Name;
      Group_Start : constant GString := +Prefix;
      Group       : constant Thin.GDExtensionConstStringPtr :=
        Thin.GDExtensionConstStringPtr (Group_Name.Value.Native'Address);
      Start       : constant Thin.GDExtensionConstStringPtr :=
        Thin.GDExtensionConstStringPtr (Group_Start.Value.Native'Address);
   begin
      if Subgroup then
         Thin.classdb_register_extension_class_property_subgroup
           (Runtime.Library, Name_Pointer (Class_Name), Group, Start);
      else
         Thin.classdb_register_extension_class_property_group
           (Runtime.Library, Name_Pointer (Class_Name), Group, Start);
      end if;
   end Add_Group;

   procedure Add_Script_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Arguments : Signals.Argument_List;
      Returns   : Boolean;
      Result    : Variant_Type)
   is
      Checked     : constant Class_Access := Registered (Class, "add script method " & Name);
      Count       : constant Natural := Arguments'Length;
      Class_Name  : constant StringName := +Checked.Name.all;
      Method_Name : constant StringName := +Name;
      No_Class    : constant StringName := Empty;
      No_Hint     : constant GString := Empty;
      Infos       : aliased array (1 .. Integer'Max (Count, 1)) of aliased Thin.GDExtensionPropertyInfo;
      Metadata    : aliased array (1 .. Integer'Max (Count, 1))
        of aliased Thin.GDExtensionClassMethodArgumentMetadata :=
          [others => Thin.GDEXTENSION_METHOD_ARGUMENT_METADATA_NONE];
      Return_Info : Thin.GDExtensionPropertyInfo := Property_Info (Empty, Result, No_Class, No_Hint);
   begin
      if not Returns then
         Return_Info.C_type := Thin_Type (TYPE_NIL);
         Return_Info.usage := PROPERTY_USAGE_DEFAULT;  --  Nil without NIL_IS_VARIANT: no result.
      end if;
      for Index in 1 .. Count loop
         Infos (Index) := Property_Info
           (Arguments (Arguments'First + Index - 1).Name, Arguments (Arguments'First + Index - 1).Kind, No_Class,
            No_Hint);
      end loop;
      declare
         Information : aliased constant Thin.GDExtensionClassVirtualMethodInfo :=
           (name                  => Thin.GDExtensionStringNamePtr (Method_Name.Value.Native'Address),
            method_flags          =>
              Interfaces.Unsigned_32 (Thin.GDEXTENSION_METHOD_FLAG_NORMAL + Thin.GDEXTENSION_METHOD_FLAG_VIRTUAL),
            return_value          => Return_Info,
            return_value_metadata => Thin.GDEXTENSION_METHOD_ARGUMENT_METADATA_NONE,
            argument_count        => Interfaces.Unsigned_32 (Count),
            arguments             => (if Count = 0 then null else Infos (1)'Unchecked_Access),
            arguments_metadata    => (if Count = 0 then null else Metadata (1)'Unchecked_Access));
      begin
         Thin.classdb_register_extension_class_virtual_method
           (Runtime.Library, Name_Pointer (Class_Name), Information'Access);
      end;
   end Add_Script_Method;

   function Has_Script_Method (Object : System.Address; Name : Standard.String) return Boolean is
      Method_Name : constant StringName := +Name;
   begin
      return Thin.object_has_script_method
        (Thin.GDExtensionConstObjectPtr (Object), Name_Pointer (Method_Name)) /= 0;
   end Has_Script_Method;

   function Call_Script_Method
     (Object : System.Address; Name : Standard.String; Arguments : Variant_Array) return Variant
   is
      Method_Name : constant StringName := +Name;
      Pointers    : constant array (1 .. Integer'Max (Arguments'Length, 1))
        of aliased Thin.GDExtensionConstVariantPtr :=
        [for Index in 1 .. Integer'Max (Arguments'Length, 1) =>
           (if Index > Arguments'Length then Thin.GDExtensionConstVariantPtr (System.Null_Address)
            else Thin.GDExtensionConstVariantPtr (Arguments (Arguments'First + Index - 1).Value.Native'Address))];
      Error       : aliased Thin.GDExtensionCallError := (Thin.GDEXTENSION_CALL_OK, 0, 0);
   begin
      return Result : Variant do  --  Nil: holds nothing, so the engine may construct over it.
         Thin.object_call_script_method
           (Thin.GDExtensionObjectPtr (Object), Name_Pointer (Method_Name),
            (if Arguments'Length = 0 then null else Pointers (1)'Access),
            Thin.GDExtensionInt (Arguments'Length),
            Thin.GDExtensionUninitializedVariantPtr (Result.Value.Native'Address), Error'Access);
         if Error.error /= Thin.GDEXTENSION_CALL_OK then
            raise Godot_Error with "calling the script's " & Name & " failed: " & Error.error'Image
              & " (argument" & Error.argument'Image & ")";
         end if;
      end return;
   end Call_Script_Method;

   procedure Add_Editor_Plugin (Class : Class_Access) is
      Checked    : constant Class_Access := Registered (Class, "add editor plugin");
      Class_Name : constant StringName := +Checked.Name.all;
   begin
      Thin.editor_add_plugin (Name_Pointer (Class_Name));
      Checked.Editor_Plugin := True;
   end Add_Editor_Plugin;

   procedure Remove_Editor_Plugins is
      Class : Class_Access := Classes;
   begin
      while Class /= null loop
         if Class.Editor_Plugin then
            declare
               Class_Name : constant StringName := +Class.Name.all;
            begin
               Thin.editor_remove_plugin (Name_Pointer (Class_Name));
               Class.Editor_Plugin := False;
            end;
         end if;
         Class := Class.Next;
      end loop;
   end Remove_Editor_Plugins;

   type Text_Access is access all Standard.String;
   function To_Text_Access is new Ada.Unchecked_Conversion (Text, Text_Access);
   procedure Free is new Ada.Unchecked_Deallocation (Standard.String, Text_Access);
   procedure Free is new Ada.Unchecked_Deallocation (Method_Binding'Class, Binding_Access);
   procedure Free is new Ada.Unchecked_Deallocation (Method_Entry, Method_Access);
   procedure Free is new Ada.Unchecked_Deallocation (Virtual_Entry, Virtual_Access);
   procedure Free is new Ada.Unchecked_Deallocation (Class_Info, Class_Access);

   procedure Free (Item : Text) is
      Pointer : Text_Access := To_Text_Access (Item);
   begin
      Free (Pointer);
   end Free;

   --  Everything Class owns, and Class itself: Godot no longer calls it once it is unregistered.
   procedure Free_Class (Class : in out Class_Access) is
      Method  : Method_Access := Class.Methods;
      Virtual : Virtual_Access := Class.Virtuals;
   begin
      while Method /= null loop
         declare
            Next : constant Method_Access := Method.Next;
         begin
            Free (Method.Name);
            Free (Method.Binding);
            Free (Method);
            Method := Next;
         end;
      end loop;
      while Virtual /= null loop
         declare
            Next : constant Virtual_Access := Virtual.Next;
         begin
            Free (Virtual.Name);
            Free (Virtual);
            Virtual := Next;
         end;
      end loop;
      Free (Class.Name);
      Free (Class.Parent);
      if Class.Icon /= null then
         Free (Class.Icon);
      end if;
      Free (Class);
   end Free_Class;

   procedure Unregister_All is
      Class_Name : aliased Interfaces.Unsigned_64 := 0;
      Done       : Class_Access;
   begin
      while Classes /= null loop
         Runtime.New_String_Name (Class_Name'Address, Classes.Name.all);
         Thin.classdb_unregister_extension_class
           (Runtime.Library, Thin.GDExtensionConstStringNamePtr (Class_Name'Address));
         Runtime.Free_String_Name (Class_Name'Address);
         Done := Classes;
         Classes := Classes.Next;
         Free_Class (Done);
      end loop;
   end Unregister_All;

end Godot.Registry;
