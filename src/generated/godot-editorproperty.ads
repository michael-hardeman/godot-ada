--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Container;
with Godot.Control;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;

package Godot.EditorProperty is

   type EditorProperty is new Godot.Container.Container with null record;

   --  A new EditorProperty, like EditorProperty.new () in GDScript.
   function Create return EditorProperty'Class;

   procedure Set_Label (Self : Godot.EditorProperty.EditorProperty; Text : Godot.GString);

   function Get_Label (Self : Godot.EditorProperty.EditorProperty) return Godot.GString;

   procedure Set_Read_Only (Self : Godot.EditorProperty.EditorProperty; Read_Only : Boolean);

   function Is_Read_Only (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Draw_Label (Self : Godot.EditorProperty.EditorProperty; Draw_Label : Boolean);

   function Is_Draw_Label (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Draw_Background (Self : Godot.EditorProperty.EditorProperty; Draw_Background : Boolean);

   function Is_Draw_Background (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Checkable (Self : Godot.EditorProperty.EditorProperty; Checkable : Boolean);

   function Is_Checkable (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Checked (Self : Godot.EditorProperty.EditorProperty; Checked : Boolean);

   function Is_Checked (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Draw_Warning (Self : Godot.EditorProperty.EditorProperty; Draw_Warning : Boolean);

   function Is_Draw_Warning (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Keying (Self : Godot.EditorProperty.EditorProperty; Keying : Boolean);

   function Is_Keying (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Deletable (Self : Godot.EditorProperty.EditorProperty; Deletable : Boolean);

   function Is_Deletable (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   function Get_Edited_Property (Self : Godot.EditorProperty.EditorProperty) return Godot.StringName;

   function Get_Edited_Object (Self : Godot.EditorProperty.EditorProperty) return Godot.Object.Object'Class;

   procedure Update_Property (Self : Godot.EditorProperty.EditorProperty);

   procedure Add_Focusable (Self : Godot.EditorProperty.EditorProperty; Control_Value : Godot.Control.Control'Class);

   procedure Set_Bottom_Editor (Self : Godot.EditorProperty.EditorProperty; Editor : Godot.Control.Control'Class);

   procedure Set_Selectable (Self : Godot.EditorProperty.EditorProperty; Selectable : Boolean);

   function Is_Selectable (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Use_Folding (Self : Godot.EditorProperty.EditorProperty; Use_Folding : Boolean);

   function Is_Using_Folding (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Set_Name_Split_Ratio (Self : Godot.EditorProperty.EditorProperty; Ratio : Float);

   function Get_Name_Split_Ratio (Self : Godot.EditorProperty.EditorProperty) return Float;

   procedure Deselect (Self : Godot.EditorProperty.EditorProperty);

   function Is_Selected (Self : Godot.EditorProperty.EditorProperty) return Boolean;

   procedure Select_Value (Self : Godot.EditorProperty.EditorProperty; Focusable : Integer := -1);

   procedure Set_Object_And_Property
     (Self         : Godot.EditorProperty.EditorProperty;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName);

   procedure Set_Label_Reference
     (Self          : Godot.EditorProperty.EditorProperty;
      Control_Value : Godot.Control.Control'Class);

   procedure Emit_Changed
     (Self     : Godot.EditorProperty.EditorProperty;
      Property : Godot.StringName;
      Value    : Godot.Variant;
      Field    : Godot.StringName := +"";
      Changing : Boolean := False);

   --  Make Extended, an Ada type derived from EditorProperty, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorProperty.EditorProperty with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Update_Property :
        access procedure
          (Self : in out Extended) := null;
      Set_Read_Only :
        access procedure
          (Self      : in out Extended;
           Read_Only : Boolean) := null;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorProperty;
