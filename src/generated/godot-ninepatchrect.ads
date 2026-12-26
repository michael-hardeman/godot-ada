--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.NinePatchRect is

   type NinePatchRect is new Godot.Control.Control with null record;

   type AxisStretchMode is
     (AXIS_STRETCH_MODE_STRETCH,
      AXIS_STRETCH_MODE_TILE,
      AXIS_STRETCH_MODE_TILE_FIT);
   for AxisStretchMode use
     (AXIS_STRETCH_MODE_STRETCH => 0,
      AXIS_STRETCH_MODE_TILE => 1,
      AXIS_STRETCH_MODE_TILE_FIT => 2);
   for AxisStretchMode'Size use 64;

   --  A new NinePatchRect, like NinePatchRect.new () in GDScript.
   function Create return NinePatchRect'Class;

   procedure Set_Texture (Self : Godot.NinePatchRect.NinePatchRect; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture (Self : Godot.NinePatchRect.NinePatchRect) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Patch_Margin
     (Self   : Godot.NinePatchRect.NinePatchRect;
      Margin : Godot.Global_Scope.Side;
      Value  : Integer);

   function Get_Patch_Margin
     (Self   : Godot.NinePatchRect.NinePatchRect;
      Margin : Godot.Global_Scope.Side) return Integer;

   procedure Set_Region_Rect (Self : Godot.NinePatchRect.NinePatchRect; Rect : Godot.Rect2);

   function Get_Region_Rect (Self : Godot.NinePatchRect.NinePatchRect) return Godot.Rect2;

   procedure Set_Draw_Center (Self : Godot.NinePatchRect.NinePatchRect; Draw_Center : Boolean);

   function Is_Draw_Center_Enabled (Self : Godot.NinePatchRect.NinePatchRect) return Boolean;

   procedure Set_H_Axis_Stretch_Mode
     (Self : Godot.NinePatchRect.NinePatchRect;
      Mode : Godot.NinePatchRect.AxisStretchMode);

   function Get_H_Axis_Stretch_Mode
     (Self : Godot.NinePatchRect.NinePatchRect) return Godot.NinePatchRect.AxisStretchMode;

   procedure Set_V_Axis_Stretch_Mode
     (Self : Godot.NinePatchRect.NinePatchRect;
      Mode : Godot.NinePatchRect.AxisStretchMode);

   function Get_V_Axis_Stretch_Mode
     (Self : Godot.NinePatchRect.NinePatchRect) return Godot.NinePatchRect.AxisStretchMode;

   --  Make Extended, an Ada type derived from NinePatchRect, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NinePatchRect.NinePatchRect with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.NinePatchRect;
