--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BaseButton;
with Godot.Node;
with Godot.Object;
limited with Godot.BitMap;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.TextureButton is

   type TextureButton is new Godot.BaseButton.BaseButton with null record;

   type StretchMode is
     (STRETCH_SCALE,
      STRETCH_TILE,
      STRETCH_KEEP,
      STRETCH_KEEP_CENTERED,
      STRETCH_KEEP_ASPECT,
      STRETCH_KEEP_ASPECT_CENTERED,
      STRETCH_KEEP_ASPECT_COVERED);
   for StretchMode use
     (STRETCH_SCALE => 0,
      STRETCH_TILE => 1,
      STRETCH_KEEP => 2,
      STRETCH_KEEP_CENTERED => 3,
      STRETCH_KEEP_ASPECT => 4,
      STRETCH_KEEP_ASPECT_CENTERED => 5,
      STRETCH_KEEP_ASPECT_COVERED => 6);
   for StretchMode'Size use 64;

   --  A new TextureButton, like TextureButton.new () in GDScript.
   function Create return TextureButton'Class;

   procedure Set_Texture_Normal (Self : Godot.TextureButton.TextureButton; Texture : Godot.Texture2D.Texture2D'Class);

   procedure Set_Texture_Pressed
     (Self    : Godot.TextureButton.TextureButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   procedure Set_Texture_Hover (Self : Godot.TextureButton.TextureButton; Texture : Godot.Texture2D.Texture2D'Class);

   procedure Set_Texture_Disabled
     (Self    : Godot.TextureButton.TextureButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   procedure Set_Texture_Focused
     (Self    : Godot.TextureButton.TextureButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   procedure Set_Click_Mask (Self : Godot.TextureButton.TextureButton; Mask : Godot.BitMap.BitMap'Class);

   procedure Set_Ignore_Texture_Size (Self : Godot.TextureButton.TextureButton; Ignore : Boolean);

   procedure Set_Stretch_Mode (Self : Godot.TextureButton.TextureButton; Mode : Godot.TextureButton.StretchMode);

   procedure Set_Flip_H (Self : Godot.TextureButton.TextureButton; Enable : Boolean);

   function Is_Flipped_H (Self : Godot.TextureButton.TextureButton) return Boolean;

   procedure Set_Flip_V (Self : Godot.TextureButton.TextureButton; Enable : Boolean);

   function Is_Flipped_V (Self : Godot.TextureButton.TextureButton) return Boolean;

   function Get_Texture_Normal (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   function Get_Texture_Pressed (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   function Get_Texture_Hover (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   function Get_Texture_Disabled (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   function Get_Texture_Focused (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   function Get_Click_Mask (Self : Godot.TextureButton.TextureButton) return Godot.BitMap.BitMap'Class;

   function Get_Ignore_Texture_Size (Self : Godot.TextureButton.TextureButton) return Boolean;

   function Get_Stretch_Mode (Self : Godot.TextureButton.TextureButton) return Godot.TextureButton.StretchMode;

   --  Make Extended, an Ada type derived from TextureButton, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextureButton.TextureButton with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Pressed :
        access procedure
          (Self : in out Extended) := null;
      Toggled :
        access procedure
          (Self       : in out Extended;
           Toggled_On : Boolean) := null;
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

end Godot.TextureButton;
