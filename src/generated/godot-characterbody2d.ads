--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsBody2D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.KinematicCollision2D;
limited with Godot.Viewport;

package Godot.CharacterBody2D is

   type CharacterBody2D is new Godot.PhysicsBody2D.PhysicsBody2D with null record;

   type MotionMode is
     (MOTION_MODE_GROUNDED,
      MOTION_MODE_FLOATING);
   for MotionMode use
     (MOTION_MODE_GROUNDED => 0,
      MOTION_MODE_FLOATING => 1);
   for MotionMode'Size use 64;

   type PlatformOnLeave is
     (PLATFORM_ON_LEAVE_ADD_VELOCITY,
      PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY,
      PLATFORM_ON_LEAVE_DO_NOTHING);
   for PlatformOnLeave use
     (PLATFORM_ON_LEAVE_ADD_VELOCITY => 0,
      PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY => 1,
      PLATFORM_ON_LEAVE_DO_NOTHING => 2);
   for PlatformOnLeave'Size use 64;

   --  A new CharacterBody2D, like CharacterBody2D.new () in GDScript.
   function Create return CharacterBody2D'Class;

   function Move_And_Slide (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Apply_Floor_Snap (Self : Godot.CharacterBody2D.CharacterBody2D);

   procedure Set_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D; Velocity : Godot.Vector2);

   function Get_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   procedure Set_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D; Margin : Float);

   function Get_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   function Is_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   procedure Set_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   function Is_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   function Is_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   function Is_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Platform_Floor_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32);

   function Get_Platform_Floor_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32;

   procedure Set_Platform_Wall_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32);

   function Get_Platform_Wall_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32;

   function Get_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer;

   procedure Set_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D; Max_Slides : Integer);

   function Get_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   procedure Set_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float);

   function Get_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   procedure Set_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D; Floor_Snap_Length : Float);

   function Get_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   procedure Set_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float);

   function Get_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   procedure Set_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D; Up_Direction : Godot.Vector2);

   procedure Set_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D; Mode : Godot.CharacterBody2D.MotionMode);

   function Get_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.MotionMode;

   procedure Set_Platform_On_Leave
     (Self                    : Godot.CharacterBody2D.CharacterBody2D;
      On_Leave_Apply_Velocity : Godot.CharacterBody2D.PlatformOnLeave);

   function Get_Platform_On_Leave
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.PlatformOnLeave;

   function Is_On_Floor (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Floor_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Ceiling (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Ceiling_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Wall (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Wall_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Get_Floor_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Wall_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Last_Motion (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Position_Delta (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Real_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Floor_Angle
     (Self         : Godot.CharacterBody2D.CharacterBody2D;
      Up_Direction : Godot.Vector2 := Godot.Vector2'(0.0, -1.0)) return Float;

   function Get_Platform_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Slide_Collision_Count (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer;

   function Get_Slide_Collision
     (Self      : Godot.CharacterBody2D.CharacterBody2D;
      Slide_Idx : Integer) return Godot.KinematicCollision2D.KinematicCollision2D'Class;

   function Get_Last_Slide_Collision
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.KinematicCollision2D.KinematicCollision2D'Class;

   --  Make Extended, an Ada type derived from CharacterBody2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CharacterBody2D.CharacterBody2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Shape_Enter :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Mouse_Shape_Exit :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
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

end Godot.CharacterBody2D;
