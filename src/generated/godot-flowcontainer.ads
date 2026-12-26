--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Container;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;

package Godot.FlowContainer is

   type FlowContainer is new Godot.Container.Container with null record;

   type AlignmentMode is
     (ALIGNMENT_BEGIN,
      ALIGNMENT_CENTER,
      ALIGNMENT_END);
   for AlignmentMode use
     (ALIGNMENT_BEGIN => 0,
      ALIGNMENT_CENTER => 1,
      ALIGNMENT_END => 2);
   for AlignmentMode'Size use 64;

   type LastWrapAlignmentMode is
     (LAST_WRAP_ALIGNMENT_INHERIT,
      LAST_WRAP_ALIGNMENT_BEGIN,
      LAST_WRAP_ALIGNMENT_CENTER,
      LAST_WRAP_ALIGNMENT_END);
   for LastWrapAlignmentMode use
     (LAST_WRAP_ALIGNMENT_INHERIT => 0,
      LAST_WRAP_ALIGNMENT_BEGIN => 1,
      LAST_WRAP_ALIGNMENT_CENTER => 2,
      LAST_WRAP_ALIGNMENT_END => 3);
   for LastWrapAlignmentMode'Size use 64;

   --  A new FlowContainer, like FlowContainer.new () in GDScript.
   function Create return FlowContainer'Class;

   function Get_Line_Count (Self : Godot.FlowContainer.FlowContainer) return Integer;

   procedure Set_Alignment (Self : Godot.FlowContainer.FlowContainer; Alignment : Godot.FlowContainer.AlignmentMode);

   function Get_Alignment (Self : Godot.FlowContainer.FlowContainer) return Godot.FlowContainer.AlignmentMode;

   procedure Set_Last_Wrap_Alignment
     (Self                : Godot.FlowContainer.FlowContainer;
      Last_Wrap_Alignment : Godot.FlowContainer.LastWrapAlignmentMode);

   function Get_Last_Wrap_Alignment
     (Self : Godot.FlowContainer.FlowContainer) return Godot.FlowContainer.LastWrapAlignmentMode;

   procedure Set_Vertical (Self : Godot.FlowContainer.FlowContainer; Vertical : Boolean);

   function Is_Vertical (Self : Godot.FlowContainer.FlowContainer) return Boolean;

   procedure Set_Reverse_Fill (Self : Godot.FlowContainer.FlowContainer; Reverse_Fill : Boolean);

   function Is_Reverse_Fill (Self : Godot.FlowContainer.FlowContainer) return Boolean;

   --  Make Extended, an Ada type derived from FlowContainer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FlowContainer.FlowContainer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.FlowContainer;
