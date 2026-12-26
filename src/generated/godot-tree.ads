--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.TreeItem;

package Godot.Tree is

   type Tree is new Godot.Control.Control with null record;

   type SelectMode is
     (SELECT_SINGLE,
      SELECT_ROW,
      SELECT_MULTI);
   for SelectMode use
     (SELECT_SINGLE => 0,
      SELECT_ROW => 1,
      SELECT_MULTI => 2);
   for SelectMode'Size use 64;

   type DropModeFlags is
     (DROP_MODE_DISABLED,
      DROP_MODE_ON_ITEM,
      DROP_MODE_INBETWEEN);
   for DropModeFlags use
     (DROP_MODE_DISABLED => 0,
      DROP_MODE_ON_ITEM => 1,
      DROP_MODE_INBETWEEN => 2);
   for DropModeFlags'Size use 64;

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

   --  A new Tree, like Tree.new () in GDScript.
   function Create return Tree'Class;

   procedure Clear (Self : Godot.Tree.Tree);

   function Create_Item
     (Self   : Godot.Tree.Tree;
      Parent : Godot.TreeItem.TreeItem'Class;
      Index  : Integer := -1) return Godot.TreeItem.TreeItem'Class;

   --  Create_Item with Parent at its default.
   function Create_Item (Self : Godot.Tree.Tree; Index : Integer := -1) return Godot.TreeItem.TreeItem'Class;

   function Get_Root (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class;

   procedure Set_Column_Custom_Minimum_Width
     (Self      : Godot.Tree.Tree;
      Column    : Integer;
      Min_Width : Integer);

   procedure Set_Column_Expand
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Expand : Boolean);

   procedure Set_Column_Expand_Ratio
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Ratio  : Integer);

   procedure Set_Column_Clip_Content
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Enable : Boolean);

   function Is_Column_Expanding (Self : Godot.Tree.Tree; Column : Integer) return Boolean;

   function Is_Column_Clipping_Content (Self : Godot.Tree.Tree; Column : Integer) return Boolean;

   function Get_Column_Expand_Ratio (Self : Godot.Tree.Tree; Column : Integer) return Integer;

   function Get_Column_Width (Self : Godot.Tree.Tree; Column : Integer) return Integer;

   function Get_Custom_Drawing_Canvas_Item (Self : Godot.Tree.Tree) return Godot.RID;

   procedure Set_Hide_Root (Self : Godot.Tree.Tree; Enable : Boolean);

   function Is_Root_Hidden (Self : Godot.Tree.Tree) return Boolean;

   function Get_Next_Selected
     (Self : Godot.Tree.Tree;
      From : Godot.TreeItem.TreeItem'Class) return Godot.TreeItem.TreeItem'Class;

   function Get_Selected (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class;

   procedure Set_Selected
     (Self   : Godot.Tree.Tree;
      Item   : Godot.TreeItem.TreeItem'Class;
      Column : Integer);

   function Get_Selected_Column (Self : Godot.Tree.Tree) return Integer;

   function Get_Pressed_Button (Self : Godot.Tree.Tree) return Integer;

   procedure Set_Select_Mode (Self : Godot.Tree.Tree; Mode : Godot.Tree.SelectMode);

   function Get_Select_Mode (Self : Godot.Tree.Tree) return Godot.Tree.SelectMode;

   procedure Deselect_All (Self : Godot.Tree.Tree);

   procedure Set_Columns (Self : Godot.Tree.Tree; Amount : Integer);

   function Get_Columns (Self : Godot.Tree.Tree) return Integer;

   function Get_Edited (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class;

   function Get_Edited_Column (Self : Godot.Tree.Tree) return Integer;

   function Edit_Selected (Self : Godot.Tree.Tree; Force_Edit : Boolean := False) return Boolean;

   function Get_Custom_Popup_Rect (Self : Godot.Tree.Tree) return Godot.Rect2;

   function Get_Item_Area_Rect
     (Self         : Godot.Tree.Tree;
      Item         : Godot.TreeItem.TreeItem'Class;
      Column       : Integer := -1;
      Button_Index : Integer := -1) return Godot.Rect2;

   function Get_Item_At_Position
     (Self     : Godot.Tree.Tree;
      Position : Godot.Vector2) return Godot.TreeItem.TreeItem'Class;

   function Get_Column_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer;

   function Get_Drop_Section_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer;

   function Get_Button_Id_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer;

   procedure Ensure_Cursor_Is_Visible (Self : Godot.Tree.Tree);

   procedure Set_Column_Titles_Visible (Self : Godot.Tree.Tree; Visible : Boolean);

   function Are_Column_Titles_Visible (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Column_Title
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Title  : Godot.GString);

   function Get_Column_Title (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString;

   procedure Set_Column_Title_Tooltip_Text
     (Self         : Godot.Tree.Tree;
      Column       : Integer;
      Tooltip_Text : Godot.GString);

   function Get_Column_Title_Tooltip_Text (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString;

   procedure Set_Column_Title_Alignment
     (Self            : Godot.Tree.Tree;
      Column          : Integer;
      Title_Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Column_Title_Alignment
     (Self   : Godot.Tree.Tree;
      Column : Integer) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Column_Title_Direction
     (Self      : Godot.Tree.Tree;
      Column    : Integer;
      Direction : Godot.Control.TextDirection);

   function Get_Column_Title_Direction (Self : Godot.Tree.Tree; Column : Integer) return Godot.Control.TextDirection;

   procedure Set_Column_Title_Language
     (Self     : Godot.Tree.Tree;
      Column   : Integer;
      Language : Godot.GString);

   function Get_Column_Title_Language (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString;

   function Get_Scroll (Self : Godot.Tree.Tree) return Godot.Vector2;

   procedure Scroll_To_Item
     (Self           : Godot.Tree.Tree;
      Item           : Godot.TreeItem.TreeItem'Class;
      Center_On_Item : Boolean := False);

   procedure Set_H_Scroll_Enabled (Self : Godot.Tree.Tree; H_Scroll : Boolean);

   function Is_H_Scroll_Enabled (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_V_Scroll_Enabled (Self : Godot.Tree.Tree; H_Scroll : Boolean);

   function Is_V_Scroll_Enabled (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Scroll_Hint_Mode (Self : Godot.Tree.Tree; Scroll_Hint_Mode : Godot.Tree.ScrollHintMode);

   function Get_Scroll_Hint_Mode (Self : Godot.Tree.Tree) return Godot.Tree.ScrollHintMode;

   procedure Set_Tile_Scroll_Hint (Self : Godot.Tree.Tree; Tile_Scroll_Hint : Boolean);

   function Is_Scroll_Hint_Tiled (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Hide_Folding (Self : Godot.Tree.Tree; Hide : Boolean);

   function Is_Folding_Hidden (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Enable_Recursive_Folding (Self : Godot.Tree.Tree; Enable : Boolean);

   function Is_Recursive_Folding_Enabled (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Enable_Drag_Unfolding (Self : Godot.Tree.Tree; Enable : Boolean);

   function Is_Drag_Unfolding_Enabled (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Drop_Mode_Flags (Self : Godot.Tree.Tree; Flags : Integer);

   function Get_Drop_Mode_Flags (Self : Godot.Tree.Tree) return Integer;

   procedure Set_Allow_Rmb_Select (Self : Godot.Tree.Tree; Allow : Boolean);

   function Get_Allow_Rmb_Select (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Allow_Reselect (Self : Godot.Tree.Tree; Allow : Boolean);

   function Get_Allow_Reselect (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Allow_Search (Self : Godot.Tree.Tree; Allow : Boolean);

   function Get_Allow_Search (Self : Godot.Tree.Tree) return Boolean;

   procedure Set_Auto_Tooltip (Self : Godot.Tree.Tree; Enable : Boolean);

   function Is_Auto_Tooltip_Enabled (Self : Godot.Tree.Tree) return Boolean;

   --  Make Extended, an Ada type derived from Tree, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Tree.Tree with private;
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

end Godot.Tree;
