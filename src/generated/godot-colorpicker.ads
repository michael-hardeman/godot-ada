--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
with Godot.VBoxContainer;
limited with Godot.InputEvent;

package Godot.ColorPicker is

   type ColorPicker is new Godot.VBoxContainer.VBoxContainer with null record;

   type ColorModeType is
     (MODE_RGB,
      MODE_HSV,
      MODE_RAW,
      MODE_OKHSL);
   for ColorModeType use
     (MODE_RGB => 0,
      MODE_HSV => 1,
      MODE_RAW => 2,
      MODE_OKHSL => 3);
   for ColorModeType'Size use 64;
   MODE_LINEAR : constant ColorModeType := MODE_RAW;

   type PickerShapeType is
     (SHAPE_HSV_RECTANGLE,
      SHAPE_HSV_WHEEL,
      SHAPE_VHS_CIRCLE,
      SHAPE_OKHSL_CIRCLE,
      SHAPE_NONE,
      SHAPE_OK_HS_RECTANGLE,
      SHAPE_OK_HL_RECTANGLE);
   for PickerShapeType use
     (SHAPE_HSV_RECTANGLE => 0,
      SHAPE_HSV_WHEEL => 1,
      SHAPE_VHS_CIRCLE => 2,
      SHAPE_OKHSL_CIRCLE => 3,
      SHAPE_NONE => 4,
      SHAPE_OK_HS_RECTANGLE => 5,
      SHAPE_OK_HL_RECTANGLE => 6);
   for PickerShapeType'Size use 64;

   --  A new ColorPicker, like ColorPicker.new () in GDScript.
   function Create return ColorPicker'Class;

   procedure Set_Pick_Color (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   function Get_Pick_Color (Self : Godot.ColorPicker.ColorPicker) return Godot.Color;

   procedure Set_Deferred_Mode (Self : Godot.ColorPicker.ColorPicker; Mode : Boolean);

   function Is_Deferred_Mode (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Color_Mode (Self : Godot.ColorPicker.ColorPicker; Color_Mode : Godot.ColorPicker.ColorModeType);

   function Get_Color_Mode (Self : Godot.ColorPicker.ColorPicker) return Godot.ColorPicker.ColorModeType;

   procedure Set_Edit_Alpha (Self : Godot.ColorPicker.ColorPicker; Show : Boolean);

   function Is_Editing_Alpha (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Edit_Intensity (Self : Godot.ColorPicker.ColorPicker; Show : Boolean);

   function Is_Editing_Intensity (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Can_Add_Swatches (Self : Godot.ColorPicker.ColorPicker; Enabled : Boolean);

   function Are_Swatches_Enabled (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Presets_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   function Are_Presets_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Modes_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   function Are_Modes_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Sampler_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   function Is_Sampler_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Sliders_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   function Are_Sliders_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Set_Hex_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   function Is_Hex_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   procedure Add_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   procedure Erase_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   function Get_Presets (Self : Godot.ColorPicker.ColorPicker) return Godot.PackedColorArray;

   procedure Add_Recent_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   procedure Erase_Recent_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   function Get_Recent_Presets (Self : Godot.ColorPicker.ColorPicker) return Godot.PackedColorArray;

   procedure Set_Picker_Shape (Self : Godot.ColorPicker.ColorPicker; Shape : Godot.ColorPicker.PickerShapeType);

   function Get_Picker_Shape (Self : Godot.ColorPicker.ColorPicker) return Godot.ColorPicker.PickerShapeType;

   --  Make Extended, an Ada type derived from ColorPicker, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ColorPicker.ColorPicker with private;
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

      package Shared is new Godot.Classes (Extended, Name, "ColorPicker", Runs_In_Editor, Notification);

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

end Godot.ColorPicker;
