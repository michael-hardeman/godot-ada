--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Container;
with Godot.Control;
with Godot.Node;
with Godot.Object;
limited with Godot.HScrollBar;
limited with Godot.InputEvent;
limited with Godot.VScrollBar;

package Godot.ScrollContainer is

   type ScrollContainer is new Godot.Container.Container with null record;

   type ScrollMode is
     (SCROLL_MODE_DISABLED,
      SCROLL_MODE_AUTO,
      SCROLL_MODE_SHOW_ALWAYS,
      SCROLL_MODE_SHOW_NEVER,
      SCROLL_MODE_RESERVE,
      SCROLL_MODE_MAXIMIZE_FIRST);
   for ScrollMode use
     (SCROLL_MODE_DISABLED => 0,
      SCROLL_MODE_AUTO => 1,
      SCROLL_MODE_SHOW_ALWAYS => 2,
      SCROLL_MODE_SHOW_NEVER => 3,
      SCROLL_MODE_RESERVE => 4,
      SCROLL_MODE_MAXIMIZE_FIRST => 5);
   for ScrollMode'Size use 64;

   type ScrollHintMode is
     (SCROLL_HINT_MODE_DISABLED,
      SCROLL_HINT_MODE_ALL,
      SCROLL_HINT_MODE_TOP_AND_LEFT,
      SCROLL_HINT_MODE_BOTTOM_AND_RIGHT,
      SCROLL_HINT_MODE_TOP_AND_BOTTOM,
      SCROLL_HINT_MODE_LEFT_AND_RIGHT,
      SCROLL_HINT_MODE_TOP,
      SCROLL_HINT_MODE_BOTTOM,
      SCROLL_HINT_MODE_LEFT,
      SCROLL_HINT_MODE_RIGHT);
   for ScrollHintMode use
     (SCROLL_HINT_MODE_DISABLED => 0,
      SCROLL_HINT_MODE_ALL => 1,
      SCROLL_HINT_MODE_TOP_AND_LEFT => 2,
      SCROLL_HINT_MODE_BOTTOM_AND_RIGHT => 3,
      SCROLL_HINT_MODE_TOP_AND_BOTTOM => 4,
      SCROLL_HINT_MODE_LEFT_AND_RIGHT => 5,
      SCROLL_HINT_MODE_TOP => 6,
      SCROLL_HINT_MODE_BOTTOM => 7,
      SCROLL_HINT_MODE_LEFT => 8,
      SCROLL_HINT_MODE_RIGHT => 9);
   for ScrollHintMode'Size use 64;

   --  A new ScrollContainer, like ScrollContainer.new () in GDScript.
   function Create return ScrollContainer'Class;

   procedure Set_H_Scroll (Self : Godot.ScrollContainer.ScrollContainer; Value : Integer);

   function Get_H_Scroll (Self : Godot.ScrollContainer.ScrollContainer) return Integer;

   procedure Set_V_Scroll (Self : Godot.ScrollContainer.ScrollContainer; Value : Integer);

   function Get_V_Scroll (Self : Godot.ScrollContainer.ScrollContainer) return Integer;

   procedure Set_Horizontal_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer; Value : Float);

   function Get_Horizontal_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer) return Float;

   procedure Set_Vertical_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer; Value : Float);

   function Get_Vertical_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer) return Float;

   procedure Set_Horizontal_Scroll_Mode
     (Self   : Godot.ScrollContainer.ScrollContainer;
      Enable : Godot.ScrollContainer.ScrollMode);

   function Get_Horizontal_Scroll_Mode
     (Self : Godot.ScrollContainer.ScrollContainer) return Godot.ScrollContainer.ScrollMode;

   procedure Set_Vertical_Scroll_Mode
     (Self   : Godot.ScrollContainer.ScrollContainer;
      Enable : Godot.ScrollContainer.ScrollMode);

   function Get_Vertical_Scroll_Mode
     (Self : Godot.ScrollContainer.ScrollContainer) return Godot.ScrollContainer.ScrollMode;

   procedure Set_Scroll_Horizontal_By_Default (Self : Godot.ScrollContainer.ScrollContainer; Enable : Boolean);

   function Is_Scroll_Horizontal_By_Default (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   procedure Set_Deadzone (Self : Godot.ScrollContainer.ScrollContainer; Deadzone : Integer);

   function Get_Deadzone (Self : Godot.ScrollContainer.ScrollContainer) return Integer;

   procedure Set_Scroll_Hint_Mode
     (Self             : Godot.ScrollContainer.ScrollContainer;
      Scroll_Hint_Mode : Godot.ScrollContainer.ScrollHintMode);

   function Get_Scroll_Hint_Mode
     (Self : Godot.ScrollContainer.ScrollContainer) return Godot.ScrollContainer.ScrollHintMode;

   procedure Set_Tile_Scroll_Hint (Self : Godot.ScrollContainer.ScrollContainer; Tile_Scroll_Hint : Boolean);

   function Is_Scroll_Hint_Tiled (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   procedure Set_Follow_Focus (Self : Godot.ScrollContainer.ScrollContainer; Enabled : Boolean);

   function Is_Following_Focus (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   function Get_H_Scroll_Bar (Self : Godot.ScrollContainer.ScrollContainer) return Godot.HScrollBar.HScrollBar'Class;

   function Get_V_Scroll_Bar (Self : Godot.ScrollContainer.ScrollContainer) return Godot.VScrollBar.VScrollBar'Class;

   procedure Ensure_Control_Visible
     (Self          : Godot.ScrollContainer.ScrollContainer;
      Control_Value : Godot.Control.Control'Class);

   procedure Set_Draw_Focus_Border (Self : Godot.ScrollContainer.ScrollContainer; Draw : Boolean);

   function Get_Draw_Focus_Border (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   --  Make Extended, an Ada type derived from ScrollContainer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScrollContainer.ScrollContainer with private;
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

end Godot.ScrollContainer;
