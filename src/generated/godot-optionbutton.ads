--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Button;
with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;
limited with Godot.Texture2D;

package Godot.OptionButton is

   type OptionButton is new Godot.Button.Button with null record;

   --  A new OptionButton, like OptionButton.new () in GDScript.
   function Create return OptionButton'Class;

   procedure Add_Item
     (Self  : Godot.OptionButton.OptionButton;
      Label : Godot.GString;
      Id    : Integer := -1);

   procedure Add_Icon_Item
     (Self    : Godot.OptionButton.OptionButton;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1);

   procedure Set_Item_Text
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Text : Godot.GString);

   procedure Set_Item_Icon
     (Self    : Godot.OptionButton.OptionButton;
      Idx     : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   procedure Set_Item_Disabled
     (Self     : Godot.OptionButton.OptionButton;
      Idx      : Integer;
      Disabled : Boolean);

   procedure Set_Item_Id
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Id   : Integer);

   procedure Set_Item_Metadata
     (Self     : Godot.OptionButton.OptionButton;
      Idx      : Integer;
      Metadata : Godot.Variant);

   procedure Set_Item_Tooltip
     (Self    : Godot.OptionButton.OptionButton;
      Idx     : Integer;
      Tooltip : Godot.GString);

   procedure Set_Item_Auto_Translate_Mode
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Mode : Godot.Node.AutoTranslateMode);

   procedure Set_Search_Bar_Enabled (Self : Godot.OptionButton.OptionButton; Enabled : Boolean);

   procedure Set_Search_Bar_Min_Item_Count (Self : Godot.OptionButton.OptionButton; Count : Integer);

   function Get_Search_Bar_Min_Item_Count (Self : Godot.OptionButton.OptionButton) return Integer;

   procedure Set_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.OptionButton.OptionButton; Enabled : Boolean);

   function Is_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Set_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.OptionButton.OptionButton; Max_Misses : Integer);

   function Get_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.OptionButton.OptionButton) return Integer;

   function Get_Item_Text (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.GString;

   function Get_Item_Icon
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer) return Godot.Texture2D.Texture2D'Class;

   function Get_Item_Id (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Integer;

   function Get_Item_Index (Self : Godot.OptionButton.OptionButton; Id : Integer) return Integer;

   function Get_Item_Metadata (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.Variant;

   function Get_Item_Tooltip (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.GString;

   function Get_Item_Auto_Translate_Mode
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer) return Godot.Node.AutoTranslateMode;

   function Is_Item_Disabled (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Boolean;

   function Is_Item_Separator (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Boolean;

   function Is_Search_Bar_Enabled (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Add_Separator (Self : Godot.OptionButton.OptionButton; Text : Godot.GString := "");

   procedure Clear (Self : Godot.OptionButton.OptionButton);

   procedure Select_Value (Self : Godot.OptionButton.OptionButton; Idx : Integer);

   function Get_Selected (Self : Godot.OptionButton.OptionButton) return Integer;

   function Get_Selected_Id (Self : Godot.OptionButton.OptionButton) return Integer;

   function Get_Selected_Metadata (Self : Godot.OptionButton.OptionButton) return Godot.Variant;

   procedure Remove_Item (Self : Godot.OptionButton.OptionButton; Idx : Integer);

   function Get_Popup (Self : Godot.OptionButton.OptionButton) return Godot.PopupMenu.PopupMenu'Class;

   procedure Show_Popup (Self : Godot.OptionButton.OptionButton);

   procedure Set_Item_Count (Self : Godot.OptionButton.OptionButton; Count : Integer);

   function Get_Item_Count (Self : Godot.OptionButton.OptionButton) return Integer;

   function Has_Selectable_Items (Self : Godot.OptionButton.OptionButton) return Boolean;

   function Get_Selectable_Item (Self : Godot.OptionButton.OptionButton; From_Last : Boolean := False) return Integer;

   procedure Set_Fit_To_Longest_Item (Self : Godot.OptionButton.OptionButton; Fit : Boolean);

   function Is_Fit_To_Longest_Item (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Set_Allow_Reselect (Self : Godot.OptionButton.OptionButton; Allow : Boolean);

   function Get_Allow_Reselect (Self : Godot.OptionButton.OptionButton) return Boolean;

   procedure Set_Disable_Shortcuts (Self : Godot.OptionButton.OptionButton; Disabled : Boolean);

   --  Make Extended, an Ada type derived from OptionButton, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OptionButton.OptionButton with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Pressed :
        access procedure
          (Self : in out Extended) := null;
      Toggled :
        access procedure
          (Self       : in out Extended;
           Toggled_On : Boolean) := null;
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.OptionButton;
