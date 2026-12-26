--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Container;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Popup;
limited with Godot.TabBar;
limited with Godot.Texture2D;

package Godot.TabContainer is

   type TabContainer is new Godot.Container.Container with null record;

   type TabPosition is
     (POSITION_TOP,
      POSITION_BOTTOM,
      POSITION_MAX);
   for TabPosition use
     (POSITION_TOP => 0,
      POSITION_BOTTOM => 1,
      POSITION_MAX => 2);
   for TabPosition'Size use 64;

   --  A new TabContainer, like TabContainer.new () in GDScript.
   function Create return TabContainer'Class;

   function Get_Tab_Count (Self : Godot.TabContainer.TabContainer) return Integer;

   procedure Set_Current_Tab (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer);

   function Get_Current_Tab (Self : Godot.TabContainer.TabContainer) return Integer;

   function Get_Previous_Tab (Self : Godot.TabContainer.TabContainer) return Integer;

   function Select_Previous_Available (Self : Godot.TabContainer.TabContainer) return Boolean;

   function Select_Next_Available (Self : Godot.TabContainer.TabContainer) return Boolean;

   function Get_Current_Tab_Control (Self : Godot.TabContainer.TabContainer) return Godot.Control.Control'Class;

   function Get_Tab_Bar (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.TabBar'Class;

   function Get_Tab_Control
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Control.Control'Class;

   procedure Set_Tab_Alignment (Self : Godot.TabContainer.TabContainer; Alignment : Godot.TabBar.AlignmentMode);

   function Get_Tab_Alignment (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.AlignmentMode;

   procedure Set_Tab_Sizing (Self : Godot.TabContainer.TabContainer; Tab_Sizing : Godot.TabBar.SizingMode);

   function Get_Tab_Sizing (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.SizingMode;

   procedure Set_Tabs_Position
     (Self          : Godot.TabContainer.TabContainer;
      Tabs_Position : Godot.TabContainer.TabPosition);

   function Get_Tabs_Position (Self : Godot.TabContainer.TabContainer) return Godot.TabContainer.TabPosition;

   procedure Set_Clip_Tabs (Self : Godot.TabContainer.TabContainer; Clip_Tabs : Boolean);

   function Get_Clip_Tabs (Self : Godot.TabContainer.TabContainer) return Boolean;

   procedure Set_Tabs_Visible (Self : Godot.TabContainer.TabContainer; Visible : Boolean);

   function Are_Tabs_Visible (Self : Godot.TabContainer.TabContainer) return Boolean;

   procedure Set_All_Tabs_In_Front (Self : Godot.TabContainer.TabContainer; Is_Front : Boolean);

   function Is_All_Tabs_In_Front (Self : Godot.TabContainer.TabContainer) return Boolean;

   procedure Set_Tab_Title
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Title   : Godot.GString);

   function Get_Tab_Title (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.GString;

   procedure Set_Tab_Tooltip
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Tooltip : Godot.GString);

   function Get_Tab_Tooltip (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.GString;

   procedure Set_Tab_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Icon    : Godot.Texture2D.Texture2D'Class);

   function Get_Tab_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Tab_Icon_Max_Width
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Width   : Integer);

   function Get_Tab_Icon_Max_Width (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Integer;

   procedure Set_Tab_Disabled
     (Self     : Godot.TabContainer.TabContainer;
      Tab_Idx  : Integer;
      Disabled : Boolean);

   function Is_Tab_Disabled (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Boolean;

   procedure Set_Tab_Hidden
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Hidden  : Boolean);

   function Is_Tab_Hidden (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Boolean;

   procedure Set_Tab_Metadata
     (Self     : Godot.TabContainer.TabContainer;
      Tab_Idx  : Integer;
      Metadata : Godot.Variant);

   function Get_Tab_Metadata (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.Variant;

   procedure Set_Tab_Button_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Icon    : Godot.Texture2D.Texture2D'Class);

   function Get_Tab_Button_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   function Get_Tab_Idx_At_Point (Self : Godot.TabContainer.TabContainer; Point : Godot.Vector2) return Integer;

   function Get_Tab_Idx_From_Control
     (Self          : Godot.TabContainer.TabContainer;
      Control_Value : Godot.Control.Control'Class) return Integer;

   procedure Set_Popup (Self : Godot.TabContainer.TabContainer; Popup : Godot.Node.Node'Class);

   function Get_Popup (Self : Godot.TabContainer.TabContainer) return Godot.Popup.Popup'Class;

   procedure Set_Switch_On_Drag_Hover (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   function Get_Switch_On_Drag_Hover (Self : Godot.TabContainer.TabContainer) return Boolean;

   procedure Set_Drag_To_Rearrange_Enabled (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   function Get_Drag_To_Rearrange_Enabled (Self : Godot.TabContainer.TabContainer) return Boolean;

   procedure Set_Tabs_Rearrange_Group (Self : Godot.TabContainer.TabContainer; Group_Id : Integer);

   function Get_Tabs_Rearrange_Group (Self : Godot.TabContainer.TabContainer) return Integer;

   procedure Set_Use_Hidden_Tabs_For_Min_Size (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   function Get_Use_Hidden_Tabs_For_Min_Size (Self : Godot.TabContainer.TabContainer) return Boolean;

   procedure Set_Tab_Focus_Mode (Self : Godot.TabContainer.TabContainer; Focus_Mode : Godot.Control.FocusMode);

   function Get_Tab_Focus_Mode (Self : Godot.TabContainer.TabContainer) return Godot.Control.FocusMode;

   procedure Set_Deselect_Enabled (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   function Get_Deselect_Enabled (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  Make Extended, an Ada type derived from TabContainer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TabContainer.TabContainer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Allowed_Size_Flags_Horizontal :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      Get_Allowed_Size_Flags_Vertical :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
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

      package Shared is new Godot.Classes (Extended, Name, "TabContainer", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TabContainer;
