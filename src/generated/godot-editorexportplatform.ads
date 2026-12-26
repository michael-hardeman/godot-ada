--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.EditorExportPreset;

package Godot.EditorExportPlatform is

   type EditorExportPlatform is new Godot.RefCounted.RefCounted with null record;

   type ExportMessageType is
     (EXPORT_MESSAGE_NONE,
      EXPORT_MESSAGE_INFO,
      EXPORT_MESSAGE_WARNING,
      EXPORT_MESSAGE_ERROR);
   for ExportMessageType use
     (EXPORT_MESSAGE_NONE => 0,
      EXPORT_MESSAGE_INFO => 1,
      EXPORT_MESSAGE_WARNING => 2,
      EXPORT_MESSAGE_ERROR => 3);
   for ExportMessageType'Size use 64;

   type DebugFlags is new Interfaces.Unsigned_64;
   DEBUG_FLAG_DUMB_CLIENT            : constant DebugFlags := 1;
   DEBUG_FLAG_REMOTE_DEBUG           : constant DebugFlags := 2;
   DEBUG_FLAG_REMOTE_DEBUG_LOCALHOST : constant DebugFlags := 4;
   DEBUG_FLAG_VIEW_COLLISIONS        : constant DebugFlags := 8;
   DEBUG_FLAG_VIEW_NAVIGATION        : constant DebugFlags := 16;

   function Get_Os_Name (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.GString;

   function Create_Preset
     (Self : Godot.EditorExportPlatform.EditorExportPlatform)
     return Godot.EditorExportPreset.EditorExportPreset'Class;

   function Find_Export_Template
     (Self               : Godot.EditorExportPlatform.EditorExportPlatform;
      Template_File_Name : Godot.GString) return Godot.Dictionary;

   function Get_Current_Presets (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.GArray;

   function Save_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Embed  : Boolean := False) return Godot.Dictionary;

   function Save_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary;

   function Save_Pack_Patch
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary;

   function Save_Zip_Patch
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary;

   function Gen_Export_Flags
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Flags : Godot.EditorExportPlatform.DebugFlags) return Godot.PackedStringArray;

   function Export_Project_Files
     (Self      : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset    : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug     : Boolean;
      Save_Cb   : Godot.Callable;
      Shared_Cb : Godot.Callable := Godot.Empty) return Godot.Global_Scope.Error;

   --  Export_Project_Files, raising Godot_Error unless the result is OK.
   procedure Export_Project_Files
     (Self      : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset    : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug     : Boolean;
      Save_Cb   : Godot.Callable;
      Shared_Cb : Godot.Callable := Godot.Empty);

   function Export_Project
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0);
      Notify : Boolean := True) return Godot.Global_Scope.Error;

   --  Export_Project, raising Godot_Error unless the result is OK.
   procedure Export_Project
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0);
      Notify : Boolean := True);

   function Export_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Pack, raising Godot_Error unless the result is OK.
   procedure Export_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   function Export_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Zip, raising Godot_Error unless the result is OK.
   procedure Export_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   function Export_Pack_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Pack_Patch, raising Godot_Error unless the result is OK.
   procedure Export_Pack_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   function Export_Zip_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Zip_Patch, raising Godot_Error unless the result is OK.
   procedure Export_Zip_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   procedure Clear_Messages (Self : Godot.EditorExportPlatform.EditorExportPlatform);

   procedure Add_Message
     (Self       : Godot.EditorExportPlatform.EditorExportPlatform;
      Type_Value : Godot.EditorExportPlatform.ExportMessageType;
      Category   : Godot.GString;
      Message    : Godot.GString);

   function Get_Message_Count (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Integer;

   function Get_Message_Type
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.EditorExportPlatform.ExportMessageType;

   function Get_Message_Category
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.GString;

   function Get_Message_Text
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.GString;

   function Get_Worst_Message_Type
     (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.EditorExportPlatform.ExportMessageType;

   function Ssh_Run_On_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Arg  : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Output   : Godot.GArray := Godot.Empty;
      Port_Fwd : Integer := -1) return Godot.Global_Scope.Error;

   --  Ssh_Run_On_Remote, raising Godot_Error unless the result is OK.
   procedure Ssh_Run_On_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Arg  : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Output   : Godot.GArray := Godot.Empty;
      Port_Fwd : Integer := -1);

   function Ssh_Run_On_Remote_No_Wait
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Args : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Port_Fwd : Integer := -1) return Long_Long_Integer;

   function Ssh_Push_To_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Scp_Args : Godot.PackedStringArray;
      Src_File : Godot.GString;
      Dst_File : Godot.GString) return Godot.Global_Scope.Error;

   --  Ssh_Push_To_Remote, raising Godot_Error unless the result is OK.
   procedure Ssh_Push_To_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Scp_Args : Godot.PackedStringArray;
      Src_File : Godot.GString;
      Dst_File : Godot.GString);

   function Get_Internal_Export_Files
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean) return Godot.Dictionary;

   function Get_Forced_Export_Files
     (Preset : Godot.EditorExportPreset.EditorExportPreset'Class) return Godot.PackedStringArray;

   --  Get_Forced_Export_Files with Preset at its default.
   function Get_Forced_Export_Files return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from EditorExportPlatform, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPlatform.EditorExportPlatform with private;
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

end Godot.EditorExportPlatform;
