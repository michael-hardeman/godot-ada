--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.BitMap;
limited with Godot.InputEvent;
limited with Godot.Shape2D;
limited with Godot.Texture2D;

package Godot.TouchScreenButton is

   type TouchScreenButton is new Godot.Node2D.Node2D with null record;

   type VisibilityMode is
     (VISIBILITY_ALWAYS,
      VISIBILITY_TOUCHSCREEN_ONLY);
   for VisibilityMode use
     (VISIBILITY_ALWAYS => 0,
      VISIBILITY_TOUCHSCREEN_ONLY => 1);
   for VisibilityMode'Size use 64;

   --  A new TouchScreenButton, like TouchScreenButton.new () in GDScript.
   function Create return TouchScreenButton'Class;

   procedure Set_Texture_Normal
     (Self    : Godot.TouchScreenButton.TouchScreenButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture_Normal
     (Self : Godot.TouchScreenButton.TouchScreenButton) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Texture_Pressed
     (Self    : Godot.TouchScreenButton.TouchScreenButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture_Pressed
     (Self : Godot.TouchScreenButton.TouchScreenButton) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Bitmask (Self : Godot.TouchScreenButton.TouchScreenButton; Bitmask : Godot.BitMap.BitMap'Class);

   function Get_Bitmask (Self : Godot.TouchScreenButton.TouchScreenButton) return Godot.BitMap.BitMap'Class;

   procedure Set_Shape (Self : Godot.TouchScreenButton.TouchScreenButton; Shape : Godot.Shape2D.Shape2D'Class);

   function Get_Shape (Self : Godot.TouchScreenButton.TouchScreenButton) return Godot.Shape2D.Shape2D'Class;

   procedure Set_Shape_Centered (Self : Godot.TouchScreenButton.TouchScreenButton; Bool : Boolean);

   function Is_Shape_Centered (Self : Godot.TouchScreenButton.TouchScreenButton) return Boolean;

   procedure Set_Shape_Visible (Self : Godot.TouchScreenButton.TouchScreenButton; Bool : Boolean);

   function Is_Shape_Visible (Self : Godot.TouchScreenButton.TouchScreenButton) return Boolean;

   procedure Set_Action (Self : Godot.TouchScreenButton.TouchScreenButton; Action : Godot.GString);

   function Get_Action (Self : Godot.TouchScreenButton.TouchScreenButton) return Godot.GString;

   procedure Set_Visibility_Mode
     (Self : Godot.TouchScreenButton.TouchScreenButton;
      Mode : Godot.TouchScreenButton.VisibilityMode);

   function Get_Visibility_Mode
     (Self : Godot.TouchScreenButton.TouchScreenButton) return Godot.TouchScreenButton.VisibilityMode;

   procedure Set_Passby_Press (Self : Godot.TouchScreenButton.TouchScreenButton; Enabled : Boolean);

   function Is_Passby_Press_Enabled (Self : Godot.TouchScreenButton.TouchScreenButton) return Boolean;

   function Is_Pressed (Self : Godot.TouchScreenButton.TouchScreenButton) return Boolean;

   --  Make Extended, an Ada type derived from TouchScreenButton, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TouchScreenButton.TouchScreenButton with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.TouchScreenButton;
