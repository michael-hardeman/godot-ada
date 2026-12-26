--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GRange;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;

package Godot.EditorSpinSlider is

   type EditorSpinSlider is new Godot.GRange.GRange with null record;

   type ControlState is
     (CONTROL_STATE_DEFAULT,
      CONTROL_STATE_PREFER_SLIDER,
      CONTROL_STATE_HIDE);
   for ControlState use
     (CONTROL_STATE_DEFAULT => 0,
      CONTROL_STATE_PREFER_SLIDER => 1,
      CONTROL_STATE_HIDE => 2);
   for ControlState'Size use 64;

   --  A new EditorSpinSlider, like EditorSpinSlider.new () in GDScript.
   function Create return EditorSpinSlider'Class;

   procedure Set_Label (Self : Godot.EditorSpinSlider.EditorSpinSlider; Label : Godot.GString);

   function Get_Label (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Godot.GString;

   procedure Set_Suffix (Self : Godot.EditorSpinSlider.EditorSpinSlider; Suffix : Godot.GString);

   function Get_Suffix (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Godot.GString;

   procedure Set_Read_Only (Self : Godot.EditorSpinSlider.EditorSpinSlider; Read_Only : Boolean);

   function Is_Read_Only (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Boolean;

   procedure Set_Flat (Self : Godot.EditorSpinSlider.EditorSpinSlider; Flat : Boolean);

   function Is_Flat (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Boolean;

   procedure Set_Control_State
     (Self  : Godot.EditorSpinSlider.EditorSpinSlider;
      State : Godot.EditorSpinSlider.ControlState);

   function Get_Control_State
     (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Godot.EditorSpinSlider.ControlState;

   procedure Set_Hide_Slider (Self : Godot.EditorSpinSlider.EditorSpinSlider; Hide_Slider : Boolean);

   function Is_Hiding_Slider (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Boolean;

   procedure Set_Editing_Integer (Self : Godot.EditorSpinSlider.EditorSpinSlider; Editing_Integer : Boolean);

   function Is_Editing_Integer (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Boolean;

   procedure Set_Deferred_Drag_Mode_Enabled
     (Self    : Godot.EditorSpinSlider.EditorSpinSlider;
      Enabled : Boolean := True);

   function Is_Deferred_Drag_Mode_Enabled (Self : Godot.EditorSpinSlider.EditorSpinSlider) return Boolean;

   --  Make Extended, an Ada type derived from EditorSpinSlider, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSpinSlider.EditorSpinSlider with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Value_Changed :
        access procedure
          (Self      : in out Extended;
           New_Value : Long_Float) := null;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorSpinSlider;
