--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.HScrollBar;
limited with Godot.InputEvent;
limited with Godot.TextServer;
limited with Godot.Texture2D;
limited with Godot.VScrollBar;

package Godot.ItemList is

   type ItemList is new Godot.Control.Control with null record;

   type IconMode is
     (ICON_MODE_TOP,
      ICON_MODE_LEFT);
   for IconMode use
     (ICON_MODE_TOP => 0,
      ICON_MODE_LEFT => 1);
   for IconMode'Size use 64;

   type SelectMode is
     (SELECT_SINGLE,
      SELECT_MULTI,
      SELECT_TOGGLE);
   for SelectMode use
     (SELECT_SINGLE => 0,
      SELECT_MULTI => 1,
      SELECT_TOGGLE => 2);
   for SelectMode'Size use 64;

   type ScrollHintMode is
     (SCROLL_HINT_MODE_DISABLED,
      SCROLL_HINT_MODE_BOTH,
      SCROLL_HINT_MODE_TOP,
      SCROLL_HINT_MODE_BOTTOM);
   for ScrollHintMode use
     (SCROLL_HINT_MODE_DISABLED => 0,
      SCROLL_HINT_MODE_BOTH => 1,
      SCROLL_HINT_MODE_TOP => 2,
      SCROLL_HINT_MODE_BOTTOM => 3);
   for ScrollHintMode'Size use 64;

   --  A new ItemList, like ItemList.new () in GDScript.
   function Create return ItemList'Class;

   function Add_Item
     (Self       : Godot.ItemList.ItemList;
      Text       : Godot.GString;
      Icon       : Godot.Texture2D.Texture2D'Class;
      Selectable : Boolean := True) return Integer;

   --  Add_Item with Icon at its default.
   function Add_Item
     (Self       : Godot.ItemList.ItemList;
      Text       : Godot.GString;
      Selectable : Boolean := True) return Integer;

   function Add_Icon_Item
     (Self       : Godot.ItemList.ItemList;
      Icon       : Godot.Texture2D.Texture2D'Class;
      Selectable : Boolean := True) return Integer;

   procedure Set_Item_Text
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Text : Godot.GString);

   function Get_Item_Text (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString;

   procedure Set_Item_Icon
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Icon : Godot.Texture2D.Texture2D'Class);

   function Get_Item_Icon (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Item_Text_Direction
     (Self      : Godot.ItemList.ItemList;
      Idx       : Integer;
      Direction : Godot.Control.TextDirection);

   function Get_Item_Text_Direction
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer) return Godot.Control.TextDirection;

   procedure Set_Item_Language
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Language : Godot.GString);

   function Get_Item_Language (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString;

   procedure Set_Item_Auto_Translate_Mode
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Mode : Godot.Node.AutoTranslateMode);

   function Get_Item_Auto_Translate_Mode
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer) return Godot.Node.AutoTranslateMode;

   procedure Set_Item_Icon_Transposed
     (Self       : Godot.ItemList.ItemList;
      Idx        : Integer;
      Transposed : Boolean);

   function Is_Item_Icon_Transposed (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   procedure Set_Item_Icon_Region
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Rect : Godot.Rect2);

   function Get_Item_Icon_Region (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Rect2;

   procedure Set_Item_Icon_Modulate
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Modulate : Godot.Color);

   function Get_Item_Icon_Modulate (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color;

   procedure Set_Item_Selectable
     (Self       : Godot.ItemList.ItemList;
      Idx        : Integer;
      Selectable : Boolean);

   function Is_Item_Selectable (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   procedure Set_Item_Disabled
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Disabled : Boolean);

   function Is_Item_Disabled (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   procedure Set_Item_Metadata
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Metadata : Godot.Variant);

   function Get_Item_Metadata (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Variant;

   procedure Set_Item_Custom_Bg_Color
     (Self            : Godot.ItemList.ItemList;
      Idx             : Integer;
      Custom_Bg_Color : Godot.Color);

   function Get_Item_Custom_Bg_Color (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color;

   procedure Set_Item_Custom_Fg_Color
     (Self            : Godot.ItemList.ItemList;
      Idx             : Integer;
      Custom_Fg_Color : Godot.Color);

   function Get_Item_Custom_Fg_Color (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color;

   function Get_Item_Rect
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Expand : Boolean := True) return Godot.Rect2;

   procedure Set_Item_Tooltip_Enabled
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Enable : Boolean);

   function Is_Item_Tooltip_Enabled (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   procedure Set_Item_Tooltip
     (Self    : Godot.ItemList.ItemList;
      Idx     : Integer;
      Tooltip : Godot.GString);

   function Get_Item_Tooltip (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString;

   procedure Select_Value
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Single : Boolean := True);

   procedure Deselect (Self : Godot.ItemList.ItemList; Idx : Integer);

   procedure Deselect_All (Self : Godot.ItemList.ItemList);

   function Is_Selected (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   function Get_Selected_Items (Self : Godot.ItemList.ItemList) return Godot.PackedInt32Array;

   procedure Move_Item
     (Self     : Godot.ItemList.ItemList;
      From_Idx : Integer;
      To_Idx   : Integer);

   procedure Set_Item_Count (Self : Godot.ItemList.ItemList; Count : Integer);

   function Get_Item_Count (Self : Godot.ItemList.ItemList) return Integer;

   procedure Remove_Item (Self : Godot.ItemList.ItemList; Idx : Integer);

   procedure Clear (Self : Godot.ItemList.ItemList);

   procedure Sort_Items_By_Text (Self : Godot.ItemList.ItemList);

   procedure Set_Fixed_Column_Width (Self : Godot.ItemList.ItemList; Width : Integer);

   function Get_Fixed_Column_Width (Self : Godot.ItemList.ItemList) return Integer;

   procedure Set_Same_Column_Width (Self : Godot.ItemList.ItemList; Enable : Boolean);

   function Is_Same_Column_Width (Self : Godot.ItemList.ItemList) return Boolean;

   procedure Set_Max_Text_Lines (Self : Godot.ItemList.ItemList; Lines : Integer);

   function Get_Max_Text_Lines (Self : Godot.ItemList.ItemList) return Integer;

   procedure Set_Max_Columns (Self : Godot.ItemList.ItemList; Amount : Integer);

   function Get_Max_Columns (Self : Godot.ItemList.ItemList) return Integer;

   procedure Set_Select_Mode (Self : Godot.ItemList.ItemList; Mode : Godot.ItemList.SelectMode);

   function Get_Select_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.SelectMode;

   procedure Set_Icon_Mode (Self : Godot.ItemList.ItemList; Mode : Godot.ItemList.IconMode);

   function Get_Icon_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.IconMode;

   procedure Set_Fixed_Icon_Size (Self : Godot.ItemList.ItemList; Size : Godot.Vector2i);

   function Get_Fixed_Icon_Size (Self : Godot.ItemList.ItemList) return Godot.Vector2i;

   procedure Set_Icon_Scale (Self : Godot.ItemList.ItemList; Scale : Float);

   function Get_Icon_Scale (Self : Godot.ItemList.ItemList) return Float;

   procedure Set_Allow_Rmb_Select (Self : Godot.ItemList.ItemList; Allow : Boolean);

   function Get_Allow_Rmb_Select (Self : Godot.ItemList.ItemList) return Boolean;

   procedure Set_Allow_Reselect (Self : Godot.ItemList.ItemList; Allow : Boolean);

   function Get_Allow_Reselect (Self : Godot.ItemList.ItemList) return Boolean;

   procedure Set_Allow_Search (Self : Godot.ItemList.ItemList; Allow : Boolean);

   function Get_Allow_Search (Self : Godot.ItemList.ItemList) return Boolean;

   procedure Set_Auto_Width (Self : Godot.ItemList.ItemList; Enable : Boolean);

   function Has_Auto_Width (Self : Godot.ItemList.ItemList) return Boolean;

   procedure Set_Auto_Height (Self : Godot.ItemList.ItemList; Enable : Boolean);

   function Has_Auto_Height (Self : Godot.ItemList.ItemList) return Boolean;

   function Is_Anything_Selected (Self : Godot.ItemList.ItemList) return Boolean;

   function Get_Item_At_Position
     (Self     : Godot.ItemList.ItemList;
      Position : Godot.Vector2;
      Exact    : Boolean := False) return Integer;

   procedure Ensure_Current_Is_Visible (Self : Godot.ItemList.ItemList);

   procedure Center_On_Current
     (Self                : Godot.ItemList.ItemList;
      Center_Verically    : Boolean := True;
      Center_Horizontally : Boolean := True);

   function Get_V_Scroll_Bar (Self : Godot.ItemList.ItemList) return Godot.VScrollBar.VScrollBar'Class;

   function Get_H_Scroll_Bar (Self : Godot.ItemList.ItemList) return Godot.HScrollBar.HScrollBar'Class;

   procedure Set_Scroll_Hint_Mode (Self : Godot.ItemList.ItemList; Scroll_Hint_Mode : Godot.ItemList.ScrollHintMode);

   function Get_Scroll_Hint_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.ScrollHintMode;

   procedure Set_Tile_Scroll_Hint (Self : Godot.ItemList.ItemList; Tile_Scroll_Hint : Boolean);

   function Is_Scroll_Hint_Tiled (Self : Godot.ItemList.ItemList) return Boolean;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.ItemList.ItemList;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Text_Overrun_Behavior (Self : Godot.ItemList.ItemList) return Godot.TextServer.OverrunBehavior;

   procedure Set_Wraparound_Items (Self : Godot.ItemList.ItemList; Enable : Boolean);

   function Has_Wraparound_Items (Self : Godot.ItemList.ItemList) return Boolean;

   procedure Force_Update_List_Size (Self : Godot.ItemList.ItemList);

   --  Make Extended, an Ada type derived from ItemList, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ItemList.ItemList with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.ItemList;
