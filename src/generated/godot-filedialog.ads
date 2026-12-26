--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.ConfirmationDialog;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.LineEdit;
limited with Godot.VBoxContainer;

package Godot.FileDialog is

   type FileDialog is new Godot.ConfirmationDialog.ConfirmationDialog with null record;

   type FileMode is
     (FILE_MODE_OPEN_FILE,
      FILE_MODE_OPEN_FILES,
      FILE_MODE_OPEN_DIR,
      FILE_MODE_OPEN_ANY,
      FILE_MODE_SAVE_FILE);
   for FileMode use
     (FILE_MODE_OPEN_FILE => 0,
      FILE_MODE_OPEN_FILES => 1,
      FILE_MODE_OPEN_DIR => 2,
      FILE_MODE_OPEN_ANY => 3,
      FILE_MODE_SAVE_FILE => 4);
   for FileMode'Size use 64;

   type Access_Kind is
     (ACCESS_RESOURCES,
      ACCESS_USERDATA,
      ACCESS_FILESYSTEM);
   for Access_Kind use
     (ACCESS_RESOURCES => 0,
      ACCESS_USERDATA => 1,
      ACCESS_FILESYSTEM => 2);
   for Access_Kind'Size use 64;

   type DisplayMode is
     (DISPLAY_THUMBNAILS,
      DISPLAY_LIST);
   for DisplayMode use
     (DISPLAY_THUMBNAILS => 0,
      DISPLAY_LIST => 1);
   for DisplayMode'Size use 64;

   type Customization is
     (CUSTOMIZATION_HIDDEN_FILES,
      CUSTOMIZATION_CREATE_FOLDER,
      CUSTOMIZATION_FILE_FILTER,
      CUSTOMIZATION_FILE_SORT,
      CUSTOMIZATION_FAVORITES,
      CUSTOMIZATION_RECENT,
      CUSTOMIZATION_LAYOUT,
      CUSTOMIZATION_OVERWRITE_WARNING,
      CUSTOMIZATION_DELETE,
      CUSTOMIZATION_NAVIGATION_BUTTONS,
      CUSTOMIZATION_DRIVE_SELECTOR,
      CUSTOMIZATION_FILTERS);
   for Customization use
     (CUSTOMIZATION_HIDDEN_FILES => 0,
      CUSTOMIZATION_CREATE_FOLDER => 1,
      CUSTOMIZATION_FILE_FILTER => 2,
      CUSTOMIZATION_FILE_SORT => 3,
      CUSTOMIZATION_FAVORITES => 4,
      CUSTOMIZATION_RECENT => 5,
      CUSTOMIZATION_LAYOUT => 6,
      CUSTOMIZATION_OVERWRITE_WARNING => 7,
      CUSTOMIZATION_DELETE => 8,
      CUSTOMIZATION_NAVIGATION_BUTTONS => 9,
      CUSTOMIZATION_DRIVE_SELECTOR => 10,
      CUSTOMIZATION_FILTERS => 11);
   for Customization'Size use 64;

   --  A new FileDialog, like FileDialog.new () in GDScript.
   function Create return FileDialog'Class;

   procedure Clear_Filters (Self : Godot.FileDialog.FileDialog);

   procedure Add_Filter
     (Self        : Godot.FileDialog.FileDialog;
      Filter      : Godot.GString;
      Description : Godot.GString := "";
      Mime_Type   : Godot.GString := "");

   procedure Set_Filters (Self : Godot.FileDialog.FileDialog; Filters : Godot.PackedStringArray);

   function Get_Filters (Self : Godot.FileDialog.FileDialog) return Godot.PackedStringArray;

   procedure Clear_Filename_Filter (Self : Godot.FileDialog.FileDialog);

   procedure Set_Filename_Filter (Self : Godot.FileDialog.FileDialog; Filter : Godot.GString);

   function Get_Filename_Filter (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   function Get_Option_Name (Self : Godot.FileDialog.FileDialog; Option : Integer) return Godot.GString;

   function Get_Option_Values (Self : Godot.FileDialog.FileDialog; Option : Integer) return Godot.PackedStringArray;

   function Get_Option_Default (Self : Godot.FileDialog.FileDialog; Option : Integer) return Integer;

   procedure Set_Option_Name
     (Self   : Godot.FileDialog.FileDialog;
      Option : Integer;
      Name   : Godot.GString);

   procedure Set_Option_Values
     (Self   : Godot.FileDialog.FileDialog;
      Option : Integer;
      Values : Godot.PackedStringArray);

   procedure Set_Option_Default
     (Self                : Godot.FileDialog.FileDialog;
      Option              : Integer;
      Default_Value_Index : Integer);

   procedure Set_Option_Count (Self : Godot.FileDialog.FileDialog; Count : Integer);

   function Get_Option_Count (Self : Godot.FileDialog.FileDialog) return Integer;

   procedure Add_Option
     (Self                : Godot.FileDialog.FileDialog;
      Name                : Godot.GString;
      Values              : Godot.PackedStringArray;
      Default_Value_Index : Integer);

   function Get_Selected_Options (Self : Godot.FileDialog.FileDialog) return Godot.Dictionary;

   function Get_Current_Dir (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   function Get_Current_File (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   function Get_Current_Path (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   procedure Set_Current_Dir (Self : Godot.FileDialog.FileDialog; Dir : Godot.GString);

   procedure Set_Current_File (Self : Godot.FileDialog.FileDialog; File : Godot.GString);

   procedure Set_Current_Path (Self : Godot.FileDialog.FileDialog; Path : Godot.GString);

   procedure Set_File_Mode (Self : Godot.FileDialog.FileDialog; Mode : Godot.FileDialog.FileMode);

   function Get_File_Mode (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.FileMode;

   procedure Set_Display_Mode (Self : Godot.FileDialog.FileDialog; Mode : Godot.FileDialog.DisplayMode);

   function Get_Display_Mode (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.DisplayMode;

   function Get_Vbox (Self : Godot.FileDialog.FileDialog) return Godot.VBoxContainer.VBoxContainer'Class;

   function Get_Line_Edit (Self : Godot.FileDialog.FileDialog) return Godot.LineEdit.LineEdit'Class;

   procedure Set_Access (Self : Godot.FileDialog.FileDialog; Access_Value : Godot.FileDialog.Access_Kind);

   function Get_Access (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.Access_Kind;

   procedure Set_Root_Subfolder (Self : Godot.FileDialog.FileDialog; Dir : Godot.GString);

   function Get_Root_Subfolder (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   procedure Set_Show_Hidden_Files (Self : Godot.FileDialog.FileDialog; Show : Boolean);

   function Is_Showing_Hidden_Files (Self : Godot.FileDialog.FileDialog) return Boolean;

   procedure Set_Use_Native_Dialog (Self : Godot.FileDialog.FileDialog; Native : Boolean);

   function Get_Use_Native_Dialog (Self : Godot.FileDialog.FileDialog) return Boolean;

   procedure Set_Customization_Flag_Enabled
     (Self    : Godot.FileDialog.FileDialog;
      Flag    : Godot.FileDialog.Customization;
      Enabled : Boolean);

   function Is_Customization_Flag_Enabled
     (Self : Godot.FileDialog.FileDialog;
      Flag : Godot.FileDialog.Customization) return Boolean;

   procedure Deselect_All (Self : Godot.FileDialog.FileDialog);

   procedure Set_Favorite_List (Favorites : Godot.PackedStringArray);

   function Get_Favorite_List return Godot.PackedStringArray;

   procedure Set_Recent_List (Recents : Godot.PackedStringArray);

   function Get_Recent_List return Godot.PackedStringArray;

   procedure Set_Get_Icon_Callback (Callback : Godot.Callable);

   procedure Set_Get_Thumbnail_Callback (Callback : Godot.Callable);

   procedure Popup_File_Dialog (Self : Godot.FileDialog.FileDialog);

   procedure Invalidate (Self : Godot.FileDialog.FileDialog);

   procedure Set_Mode_Overrides_Title (Self : Godot.FileDialog.FileDialog; Override : Boolean);

   function Is_Mode_Overriding_Title (Self : Godot.FileDialog.FileDialog) return Boolean;

   --  Make Extended, an Ada type derived from FileDialog, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FileDialog.FileDialog with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Contents_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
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

end Godot.FileDialog;
