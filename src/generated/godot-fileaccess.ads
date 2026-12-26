--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.FileAccess is

   type FileAccess is new Godot.RefCounted.RefCounted with null record;

   type ModeFlags is
     (READ,
      WRITE,
      READ_WRITE,
      WRITE_READ);
   for ModeFlags use
     (READ => 1,
      WRITE => 2,
      READ_WRITE => 3,
      WRITE_READ => 7);
   for ModeFlags'Size use 64;

   type CompressionMode is
     (COMPRESSION_FASTLZ,
      COMPRESSION_DEFLATE,
      COMPRESSION_ZSTD,
      COMPRESSION_GZIP,
      COMPRESSION_BROTLI);
   for CompressionMode use
     (COMPRESSION_FASTLZ => 0,
      COMPRESSION_DEFLATE => 1,
      COMPRESSION_ZSTD => 2,
      COMPRESSION_GZIP => 3,
      COMPRESSION_BROTLI => 4);
   for CompressionMode'Size use 64;

   type UnixPermissionFlags is new Interfaces.Unsigned_64;
   UNIX_EXECUTE_OTHER     : constant UnixPermissionFlags := 1;
   UNIX_WRITE_OTHER       : constant UnixPermissionFlags := 2;
   UNIX_READ_OTHER        : constant UnixPermissionFlags := 4;
   UNIX_EXECUTE_GROUP     : constant UnixPermissionFlags := 8;
   UNIX_WRITE_GROUP       : constant UnixPermissionFlags := 16;
   UNIX_READ_GROUP        : constant UnixPermissionFlags := 32;
   UNIX_EXECUTE_OWNER     : constant UnixPermissionFlags := 64;
   UNIX_WRITE_OWNER       : constant UnixPermissionFlags := 128;
   UNIX_READ_OWNER        : constant UnixPermissionFlags := 256;
   UNIX_RESTRICTED_DELETE : constant UnixPermissionFlags := 512;
   UNIX_SET_GROUP_ID      : constant UnixPermissionFlags := 1024;
   UNIX_SET_USER_ID       : constant UnixPermissionFlags := 2048;

   function Open (Path : Godot.GString; Flags : Godot.FileAccess.ModeFlags) return Godot.FileAccess.FileAccess'Class;

   function Open_Encrypted
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) return Godot.FileAccess.FileAccess'Class;

   function Open_Encrypted_With_Pass
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Pass       : Godot.GString) return Godot.FileAccess.FileAccess'Class;

   function Open_Compressed
     (Path             : Godot.GString;
      Mode_Flags       : Godot.FileAccess.ModeFlags;
      Compression_Mode : Godot.FileAccess.CompressionMode := Godot.FileAccess.COMPRESSION_FASTLZ)
     return Godot.FileAccess.FileAccess'Class;

   function Get_Open_Error return Godot.Global_Scope.Error;

   --  Get_Open_Error, raising Godot_Error unless the result is OK.
   procedure Get_Open_Error;

   function Create_Temp
     (Mode_Flags : Godot.FileAccess.ModeFlags;
      Prefix     : Godot.GString := "";
      Extension  : Godot.GString := "";
      Keep       : Boolean := False) return Godot.FileAccess.FileAccess'Class;

   function Get_File_As_Bytes (Path : Godot.GString) return Godot.PackedByteArray;

   function Get_File_As_String (Path : Godot.GString) return Godot.GString;

   function Resize (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.Global_Scope.Error;

   --  Resize, raising Godot_Error unless the result is OK.
   procedure Resize (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer);

   procedure Flush (Self : Godot.FileAccess.FileAccess);

   function Get_Path (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Get_Path_Absolute (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Is_Open (Self : Godot.FileAccess.FileAccess) return Boolean;

   procedure Seek (Self : Godot.FileAccess.FileAccess; Position : Interfaces.Unsigned_64);

   procedure Seek_End (Self : Godot.FileAccess.FileAccess; Position : Long_Long_Integer := 0);

   function Get_Position (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   function Get_Length (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   function Eof_Reached (Self : Godot.FileAccess.FileAccess) return Boolean;

   function Get_8 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_8;

   function Get_16 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_16;

   function Get_32 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_32;

   function Get_64 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   function Get_Half (Self : Godot.FileAccess.FileAccess) return Float;

   function Get_Float (Self : Godot.FileAccess.FileAccess) return Float;

   function Get_Double (Self : Godot.FileAccess.FileAccess) return Long_Float;

   function Get_Real (Self : Godot.FileAccess.FileAccess) return Float;

   function Get_Buffer (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.PackedByteArray;

   function Get_Line (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Get_Csv_Line
     (Self  : Godot.FileAccess.FileAccess;
      Delim : Godot.GString := ",") return Godot.PackedStringArray;

   function Get_As_Text (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Get_Md_5 (Path : Godot.GString) return Godot.GString;

   function Get_Sha_256 (Path : Godot.GString) return Godot.GString;

   function Is_Big_Endian (Self : Godot.FileAccess.FileAccess) return Boolean;

   procedure Set_Big_Endian (Self : Godot.FileAccess.FileAccess; Big_Endian : Boolean);

   function Get_Error (Self : Godot.FileAccess.FileAccess) return Godot.Global_Scope.Error;

   --  Get_Error, raising Godot_Error unless the result is OK.
   procedure Get_Error (Self : Godot.FileAccess.FileAccess);

   function Get_Var (Self : Godot.FileAccess.FileAccess; Allow_Objects : Boolean := False) return Godot.Variant;

   function Store_8 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_8) return Boolean;

   function Store_16 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_16) return Boolean;

   function Store_32 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_32) return Boolean;

   function Store_64 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_64) return Boolean;

   function Store_Half (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   function Store_Float (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   function Store_Double (Self : Godot.FileAccess.FileAccess; Value : Long_Float) return Boolean;

   function Store_Real (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   function Store_Buffer (Self : Godot.FileAccess.FileAccess; Buffer : Godot.PackedByteArray) return Boolean;

   function Store_Line (Self : Godot.FileAccess.FileAccess; Line : Godot.GString) return Boolean;

   function Store_Csv_Line
     (Self   : Godot.FileAccess.FileAccess;
      Values : Godot.PackedStringArray;
      Delim  : Godot.GString := ",") return Boolean;

   function Store_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean;

   function Store_Var
     (Self         : Godot.FileAccess.FileAccess;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False) return Boolean;

   function Store_Pascal_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean;

   function Get_Pascal_String (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   procedure Close (Self : Godot.FileAccess.FileAccess);

   function File_Exists (Path : Godot.GString) return Boolean;

   function Get_Modified_Time (File : Godot.GString) return Interfaces.Unsigned_64;

   function Get_Access_Time (File : Godot.GString) return Interfaces.Unsigned_64;

   function Get_Size (File : Godot.GString) return Long_Long_Integer;

   function Get_Unix_Permissions (File : Godot.GString) return Godot.FileAccess.UnixPermissionFlags;

   function Set_Unix_Permissions
     (File        : Godot.GString;
      Permissions : Godot.FileAccess.UnixPermissionFlags) return Godot.Global_Scope.Error;

   --  Set_Unix_Permissions, raising Godot_Error unless the result is OK.
   procedure Set_Unix_Permissions (File : Godot.GString; Permissions : Godot.FileAccess.UnixPermissionFlags);

   function Get_Hidden_Attribute (File : Godot.GString) return Boolean;

   function Set_Hidden_Attribute (File : Godot.GString; Hidden : Boolean) return Godot.Global_Scope.Error;

   --  Set_Hidden_Attribute, raising Godot_Error unless the result is OK.
   procedure Set_Hidden_Attribute (File : Godot.GString; Hidden : Boolean);

   function Set_Read_Only_Attribute (File : Godot.GString; Ro : Boolean) return Godot.Global_Scope.Error;

   --  Set_Read_Only_Attribute, raising Godot_Error unless the result is OK.
   procedure Set_Read_Only_Attribute (File : Godot.GString; Ro : Boolean);

   function Get_Read_Only_Attribute (File : Godot.GString) return Boolean;

   function Get_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.PackedByteArray;

   function Get_Extended_Attribute_String (File : Godot.GString; Attribute_Name : Godot.GString) return Godot.GString;

   function Set_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Set_Extended_Attribute, raising Godot_Error unless the result is OK.
   procedure Set_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.PackedByteArray);

   function Set_Extended_Attribute_String
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Extended_Attribute_String, raising Godot_Error unless the result is OK.
   procedure Set_Extended_Attribute_String
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.GString);

   function Remove_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.Global_Scope.Error;

   --  Remove_Extended_Attribute, raising Godot_Error unless the result is OK.
   procedure Remove_Extended_Attribute (File : Godot.GString; Attribute_Name : Godot.GString);

   function Get_Extended_Attributes_List (File : Godot.GString) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from FileAccess, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FileAccess.FileAccess with private;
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

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FileAccess;
