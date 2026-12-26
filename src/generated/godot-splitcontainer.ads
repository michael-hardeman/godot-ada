--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Container;
with Godot.Control;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;

package Godot.SplitContainer is

   type SplitContainer is new Godot.Container.Container with null record;

   type DraggerVisibility is
     (DRAGGER_VISIBLE,
      DRAGGER_HIDDEN,
      DRAGGER_HIDDEN_COLLAPSED);
   for DraggerVisibility use
     (DRAGGER_VISIBLE => 0,
      DRAGGER_HIDDEN => 1,
      DRAGGER_HIDDEN_COLLAPSED => 2);
   for DraggerVisibility'Size use 64;

   --  A new SplitContainer, like SplitContainer.new () in GDScript.
   function Create return SplitContainer'Class;

   procedure Set_Split_Offsets (Self : Godot.SplitContainer.SplitContainer; Offsets : Godot.PackedInt32Array);

   function Get_Split_Offsets (Self : Godot.SplitContainer.SplitContainer) return Godot.PackedInt32Array;

   procedure Clamp_Split_Offset (Self : Godot.SplitContainer.SplitContainer; Priority_Index : Integer := 0);

   procedure Set_Collapsed (Self : Godot.SplitContainer.SplitContainer; Collapsed : Boolean);

   function Is_Collapsed (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   procedure Set_Dragger_Visibility
     (Self : Godot.SplitContainer.SplitContainer;
      Mode : Godot.SplitContainer.DraggerVisibility);

   function Get_Dragger_Visibility
     (Self : Godot.SplitContainer.SplitContainer) return Godot.SplitContainer.DraggerVisibility;

   procedure Set_Vertical (Self : Godot.SplitContainer.SplitContainer; Vertical : Boolean);

   function Is_Vertical (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   procedure Set_Dragging_Enabled (Self : Godot.SplitContainer.SplitContainer; Dragging_Enabled : Boolean);

   function Is_Dragging_Enabled (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   procedure Set_Drag_Area_Margin_Begin (Self : Godot.SplitContainer.SplitContainer; Margin : Integer);

   function Get_Drag_Area_Margin_Begin (Self : Godot.SplitContainer.SplitContainer) return Integer;

   procedure Set_Drag_Area_Margin_End (Self : Godot.SplitContainer.SplitContainer; Margin : Integer);

   function Get_Drag_Area_Margin_End (Self : Godot.SplitContainer.SplitContainer) return Integer;

   procedure Set_Drag_Area_Offset (Self : Godot.SplitContainer.SplitContainer; Offset : Integer);

   function Get_Drag_Area_Offset (Self : Godot.SplitContainer.SplitContainer) return Integer;

   procedure Set_Drag_Area_Highlight_In_Editor
     (Self                          : Godot.SplitContainer.SplitContainer;
      Drag_Area_Highlight_In_Editor : Boolean);

   function Is_Drag_Area_Highlight_In_Editor_Enabled (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   function Get_Drag_Area_Controls (Self : Godot.SplitContainer.SplitContainer) return Godot.GArray;

   procedure Set_Touch_Dragger_Enabled (Self : Godot.SplitContainer.SplitContainer; Enabled : Boolean);

   function Is_Touch_Dragger_Enabled (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   procedure Set_Drag_Nested_Intersections (Self : Godot.SplitContainer.SplitContainer; Enabled : Boolean);

   function Is_Dragging_Nested_Intersections (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   function Get_Drag_Area_Control (Self : Godot.SplitContainer.SplitContainer) return Godot.Control.Control'Class;

   procedure Set_Split_Offset (Self : Godot.SplitContainer.SplitContainer; Offset : Integer);

   function Get_Split_Offset (Self : Godot.SplitContainer.SplitContainer) return Integer;

   --  Make Extended, an Ada type derived from SplitContainer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SplitContainer.SplitContainer with private;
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

end Godot.SplitContainer;
