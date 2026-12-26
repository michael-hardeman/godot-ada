--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Node;
with Godot.Node2D;
limited with Godot.InputEvent;

package Godot.Camera2D is

   type Camera2D is new Godot.Node2D.Node2D with null record;

   type AnchorMode is
     (ANCHOR_MODE_FIXED_TOP_LEFT,
      ANCHOR_MODE_DRAG_CENTER);
   for AnchorMode use
     (ANCHOR_MODE_FIXED_TOP_LEFT => 0,
      ANCHOR_MODE_DRAG_CENTER => 1);
   for AnchorMode'Size use 64;

   type Camera2DProcessCallback is
     (CAMERA2D_PROCESS_PHYSICS,
      CAMERA2D_PROCESS_IDLE);
   for Camera2DProcessCallback use
     (CAMERA2D_PROCESS_PHYSICS => 0,
      CAMERA2D_PROCESS_IDLE => 1);
   for Camera2DProcessCallback'Size use 64;

   --  A new Camera2D, like Camera2D.new () in GDScript.
   function Create return Camera2D'Class;

   procedure Set_Offset (Self : Godot.Camera2D.Camera2D; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   procedure Set_Anchor_Mode (Self : Godot.Camera2D.Camera2D; Anchor_Mode : Godot.Camera2D.AnchorMode);

   function Get_Anchor_Mode (Self : Godot.Camera2D.Camera2D) return Godot.Camera2D.AnchorMode;

   procedure Set_Ignore_Rotation (Self : Godot.Camera2D.Camera2D; Ignore : Boolean);

   function Is_Ignoring_Rotation (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Process_Callback (Self : Godot.Camera2D.Camera2D; Mode : Godot.Camera2D.Camera2DProcessCallback);

   function Get_Process_Callback (Self : Godot.Camera2D.Camera2D) return Godot.Camera2D.Camera2DProcessCallback;

   procedure Set_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Make_Current (Self : Godot.Camera2D.Camera2D);

   function Is_Current (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Limit_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Enabled : Boolean);

   function Is_Limit_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Limit
     (Self   : Godot.Camera2D.Camera2D;
      Margin : Godot.Global_Scope.Side;
      Limit  : Integer);

   function Get_Limit (Self : Godot.Camera2D.Camera2D; Margin : Godot.Global_Scope.Side) return Integer;

   procedure Set_Limit_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Smoothing_Enabled : Boolean);

   function Is_Limit_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Drag_Vertical_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   function Is_Drag_Vertical_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Drag_Horizontal_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   function Is_Drag_Horizontal_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Drag_Vertical_Offset (Self : Godot.Camera2D.Camera2D; Offset : Float);

   function Get_Drag_Vertical_Offset (Self : Godot.Camera2D.Camera2D) return Float;

   procedure Set_Drag_Horizontal_Offset (Self : Godot.Camera2D.Camera2D; Offset : Float);

   function Get_Drag_Horizontal_Offset (Self : Godot.Camera2D.Camera2D) return Float;

   procedure Set_Drag_Margin
     (Self        : Godot.Camera2D.Camera2D;
      Margin      : Godot.Global_Scope.Side;
      Drag_Margin : Float);

   function Get_Drag_Margin (Self : Godot.Camera2D.Camera2D; Margin : Godot.Global_Scope.Side) return Float;

   function Get_Target_Position (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   function Get_Screen_Center_Position (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   function Get_Screen_Rotation (Self : Godot.Camera2D.Camera2D) return Float;

   procedure Set_Zoom (Self : Godot.Camera2D.Camera2D; Zoom : Godot.Vector2);

   function Get_Zoom (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   procedure Set_Custom_Viewport (Self : Godot.Camera2D.Camera2D; Viewport : Godot.Node.Node'Class);

   function Get_Custom_Viewport (Self : Godot.Camera2D.Camera2D) return Godot.Node.Node'Class;

   procedure Set_Position_Smoothing_Speed (Self : Godot.Camera2D.Camera2D; Position_Smoothing_Speed : Float);

   function Get_Position_Smoothing_Speed (Self : Godot.Camera2D.Camera2D) return Float;

   procedure Set_Position_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   function Is_Position_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Rotation_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   function Is_Rotation_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Rotation_Smoothing_Speed (Self : Godot.Camera2D.Camera2D; Speed : Float);

   function Get_Rotation_Smoothing_Speed (Self : Godot.Camera2D.Camera2D) return Float;

   procedure Force_Update_Scroll (Self : Godot.Camera2D.Camera2D);

   procedure Reset_Smoothing (Self : Godot.Camera2D.Camera2D);

   procedure Align (Self : Godot.Camera2D.Camera2D);

   procedure Set_Screen_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Screen_Drawing_Enabled : Boolean);

   function Is_Screen_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Limit_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Drawing_Enabled : Boolean);

   function Is_Limit_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   procedure Set_Margin_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Margin_Drawing_Enabled : Boolean);

   function Is_Margin_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  Make Extended, an Ada type derived from Camera2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Camera2D.Camera2D with private;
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

end Godot.Camera2D;
