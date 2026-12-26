--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
limited with Godot.Resource;
limited with Godot.ResourceFormatLoader;

package Godot.ResourceLoader is

   type ResourceLoader is new Godot.Object.Object with null record;

   type ThreadLoadStatus is
     (THREAD_LOAD_INVALID_RESOURCE,
      THREAD_LOAD_IN_PROGRESS,
      THREAD_LOAD_FAILED,
      THREAD_LOAD_LOADED);
   for ThreadLoadStatus use
     (THREAD_LOAD_INVALID_RESOURCE => 0,
      THREAD_LOAD_IN_PROGRESS => 1,
      THREAD_LOAD_FAILED => 2,
      THREAD_LOAD_LOADED => 3);
   for ThreadLoadStatus'Size use 64;

   type CacheMode is
     (CACHE_MODE_IGNORE,
      CACHE_MODE_REUSE,
      CACHE_MODE_REPLACE,
      CACHE_MODE_IGNORE_DEEP,
      CACHE_MODE_REPLACE_DEEP);
   for CacheMode use
     (CACHE_MODE_IGNORE => 0,
      CACHE_MODE_REUSE => 1,
      CACHE_MODE_REPLACE => 2,
      CACHE_MODE_IGNORE_DEEP => 3,
      CACHE_MODE_REPLACE_DEEP => 4);
   for CacheMode'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return ResourceLoader;

   --  A new ResourceLoader, like ResourceLoader.new () in GDScript.
   function Create return ResourceLoader'Class;

   function Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error;

   --  Load_Threaded_Request, raising Godot_Error unless the result is OK.
   procedure Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE);

   function Load_Threaded_Get_Status
     (Self     : Godot.ResourceLoader.ResourceLoader;
      Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus;

   function Load_Threaded_Get
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class;

   function Load
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Path       : Godot.GString;
      Type_Hint  : Godot.GString := "";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class;

   function Get_Recognized_Extensions_For_Type
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Type_Value : Godot.GString) return Godot.PackedStringArray;

   procedure Add_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class;
      At_Front      : Boolean := False);

   procedure Remove_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class);

   procedure Set_Abort_On_Missing_Resources (Self : Godot.ResourceLoader.ResourceLoader; Abort_Value : Boolean);

   function Get_Dependencies
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.PackedStringArray;

   function Has_Cached (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Boolean;

   function Get_Cached_Ref
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class;

   function Exists
     (Self      : Godot.ResourceLoader.ResourceLoader;
      Path      : Godot.GString;
      Type_Hint : Godot.GString := "") return Boolean;

   function Get_Resource_Uid
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Long_Long_Integer;

   function Get_Resource_Type (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Godot.GString;

   function List_Directory
     (Self           : Godot.ResourceLoader.ResourceLoader;
      Directory_Path : Godot.GString) return Godot.PackedStringArray;

   --  The methods above, called on the Singleton.
   function Load_Threaded_Request
     (Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error;
   procedure Load_Threaded_Request
     (Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE);
   function Load_Threaded_Get_Status
     (Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus;
   function Load_Threaded_Get (Path : Godot.GString) return Godot.Resource.Resource'Class;
   function Load
     (Path       : Godot.GString;
      Type_Hint  : Godot.GString := "";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class;
   function Get_Recognized_Extensions_For_Type (Type_Value : Godot.GString) return Godot.PackedStringArray;
   procedure Add_Resource_Format_Loader
     (Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class;
      At_Front      : Boolean := False);
   procedure Remove_Resource_Format_Loader (Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class);
   procedure Set_Abort_On_Missing_Resources (Abort_Value : Boolean);
   function Get_Dependencies (Path : Godot.GString) return Godot.PackedStringArray;
   function Has_Cached (Path : Godot.GString) return Boolean;
   function Get_Cached_Ref (Path : Godot.GString) return Godot.Resource.Resource'Class;
   function Exists (Path : Godot.GString; Type_Hint : Godot.GString := "") return Boolean;
   function Get_Resource_Uid (Path : Godot.GString) return Long_Long_Integer;
   function Get_Resource_Type (Path : Godot.GString) return Godot.GString;
   function List_Directory (Directory_Path : Godot.GString) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from ResourceLoader, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceLoader.ResourceLoader with private;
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

end Godot.ResourceLoader;
