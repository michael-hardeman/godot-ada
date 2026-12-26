--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MarginContainer;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.ConfigFile;
limited with Godot.InputEvent;
limited with Godot.Shortcut;
limited with Godot.Texture2D;

package Godot.EditorDock is

   type EditorDock is new Godot.MarginContainer.MarginContainer with null record;

   type DockLayout is new Interfaces.Unsigned_64;
   DOCK_LAYOUT_VERTICAL    : constant DockLayout := 1;
   DOCK_LAYOUT_HORIZONTAL  : constant DockLayout := 2;
   DOCK_LAYOUT_FLOATING    : constant DockLayout := 4;
   DOCK_LAYOUT_ALL         : constant DockLayout := 7;
   DOCK_LAYOUT_MAIN_SCREEN : constant DockLayout := 8;

   type DockSlot is
     (DOCK_SLOT_NONE,
      DOCK_SLOT_LEFT_UL,
      DOCK_SLOT_LEFT_BL,
      DOCK_SLOT_LEFT_UR,
      DOCK_SLOT_LEFT_BR,
      DOCK_SLOT_RIGHT_UL,
      DOCK_SLOT_RIGHT_BL,
      DOCK_SLOT_RIGHT_UR,
      DOCK_SLOT_RIGHT_BR,
      DOCK_SLOT_BOTTOM,
      DOCK_SLOT_BOTTOM_L,
      DOCK_SLOT_BOTTOM_R,
      DOCK_SLOT_MAIN_SCREEN,
      DOCK_SLOT_MAX);
   for DockSlot use
     (DOCK_SLOT_NONE => -1,
      DOCK_SLOT_LEFT_UL => 0,
      DOCK_SLOT_LEFT_BL => 1,
      DOCK_SLOT_LEFT_UR => 2,
      DOCK_SLOT_LEFT_BR => 3,
      DOCK_SLOT_RIGHT_UL => 4,
      DOCK_SLOT_RIGHT_BL => 5,
      DOCK_SLOT_RIGHT_UR => 6,
      DOCK_SLOT_RIGHT_BR => 7,
      DOCK_SLOT_BOTTOM => 8,
      DOCK_SLOT_BOTTOM_L => 9,
      DOCK_SLOT_BOTTOM_R => 10,
      DOCK_SLOT_MAIN_SCREEN => 11,
      DOCK_SLOT_MAX => 12);
   for DockSlot'Size use 64;

   --  A new EditorDock, like EditorDock.new () in GDScript.
   function Create return EditorDock'Class;

   procedure Open (Self : Godot.EditorDock.EditorDock);

   procedure Make_Visible (Self : Godot.EditorDock.EditorDock);

   procedure Close (Self : Godot.EditorDock.EditorDock);

   procedure Set_Title (Self : Godot.EditorDock.EditorDock; Title : Godot.GString);

   function Get_Title (Self : Godot.EditorDock.EditorDock) return Godot.GString;

   procedure Set_Layout_Key (Self : Godot.EditorDock.EditorDock; Layout_Key : Godot.GString);

   function Get_Layout_Key (Self : Godot.EditorDock.EditorDock) return Godot.GString;

   procedure Set_Global (Self : Godot.EditorDock.EditorDock; Global : Boolean);

   function Is_Global (Self : Godot.EditorDock.EditorDock) return Boolean;

   procedure Set_Transient (Self : Godot.EditorDock.EditorDock; Transient : Boolean);

   function Is_Transient (Self : Godot.EditorDock.EditorDock) return Boolean;

   procedure Set_Closable (Self : Godot.EditorDock.EditorDock; Closable : Boolean);

   function Is_Closable (Self : Godot.EditorDock.EditorDock) return Boolean;

   procedure Set_Allow_Switch_Screen (Self : Godot.EditorDock.EditorDock; Allow : Boolean);

   function Is_Allow_Switch_Screen (Self : Godot.EditorDock.EditorDock) return Boolean;

   procedure Set_Icon_Name (Self : Godot.EditorDock.EditorDock; Icon_Name : Godot.StringName);

   function Get_Icon_Name (Self : Godot.EditorDock.EditorDock) return Godot.StringName;

   procedure Set_Dock_Icon (Self : Godot.EditorDock.EditorDock; Icon : Godot.Texture2D.Texture2D'Class);

   function Get_Dock_Icon (Self : Godot.EditorDock.EditorDock) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Force_Show_Icon (Self : Godot.EditorDock.EditorDock; Force : Boolean);

   function Get_Force_Show_Icon (Self : Godot.EditorDock.EditorDock) return Boolean;

   procedure Set_Title_Color (Self : Godot.EditorDock.EditorDock; Color_Value : Godot.Color);

   function Get_Title_Color (Self : Godot.EditorDock.EditorDock) return Godot.Color;

   procedure Set_Dock_Shortcut (Self : Godot.EditorDock.EditorDock; Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   function Get_Dock_Shortcut (Self : Godot.EditorDock.EditorDock) return Godot.Shortcut.Shortcut'Class;

   procedure Set_Default_Slot (Self : Godot.EditorDock.EditorDock; Slot : Godot.EditorDock.DockSlot);

   function Get_Default_Slot (Self : Godot.EditorDock.EditorDock) return Godot.EditorDock.DockSlot;

   procedure Set_Available_Layouts (Self : Godot.EditorDock.EditorDock; Layouts : Godot.EditorDock.DockLayout);

   function Get_Available_Layouts (Self : Godot.EditorDock.EditorDock) return Godot.EditorDock.DockLayout;

   --  Make Extended, an Ada type derived from EditorDock, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorDock.EditorDock with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Update_Layout_And_Slot :
        access procedure
          (Self   : in out Extended;
           Layout : Integer;
           Slot   : Integer) := null;
      Save_Layout_To_Config :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString) := null;
      Load_Layout_From_Config :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString) := null;
      Update_Layout :
        access procedure
          (Self   : in out Extended;
           Layout : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "EditorDock", Runs_In_Editor, Notification);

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

end Godot.EditorDock;
