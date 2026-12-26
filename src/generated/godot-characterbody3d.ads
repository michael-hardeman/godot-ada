--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsBody3D;
with Interfaces;
limited with Godot.Camera3D;
limited with Godot.InputEvent;
limited with Godot.KinematicCollision3D;

package Godot.CharacterBody3D is

   type CharacterBody3D is new Godot.PhysicsBody3D.PhysicsBody3D with null record;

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

   --  A new CharacterBody3D, like CharacterBody3D.new () in GDScript.
   function Create return CharacterBody3D'Class;

   function Move_And_Slide (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   procedure Apply_Floor_Snap (Self : Godot.CharacterBody3D.CharacterBody3D);

   procedure Set_Velocity (Self : Godot.CharacterBody3D.CharacterBody3D; Velocity : Godot.Vector3);

   function Get_Velocity (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   procedure Set_Safe_Margin (Self : Godot.CharacterBody3D.CharacterBody3D; Margin : Float);

   function Get_Safe_Margin (Self : Godot.CharacterBody3D.CharacterBody3D) return Float;

   function Is_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   procedure Set_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D; Enabled : Boolean);

   procedure Set_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D; Enabled : Boolean);

   function Is_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   procedure Set_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D; Enabled : Boolean);

   function Is_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   procedure Set_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D; Enabled : Boolean);

   function Is_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   procedure Set_Platform_Floor_Layers
     (Self          : Godot.CharacterBody3D.CharacterBody3D;
      Exclude_Layer : Interfaces.Unsigned_32);

   function Get_Platform_Floor_Layers (Self : Godot.CharacterBody3D.CharacterBody3D) return Interfaces.Unsigned_32;

   procedure Set_Platform_Wall_Layers
     (Self          : Godot.CharacterBody3D.CharacterBody3D;
      Exclude_Layer : Interfaces.Unsigned_32);

   function Get_Platform_Wall_Layers (Self : Godot.CharacterBody3D.CharacterBody3D) return Interfaces.Unsigned_32;

   function Get_Max_Slides (Self : Godot.CharacterBody3D.CharacterBody3D) return Integer;

   procedure Set_Max_Slides (Self : Godot.CharacterBody3D.CharacterBody3D; Max_Slides : Integer);

   function Get_Floor_Max_Angle (Self : Godot.CharacterBody3D.CharacterBody3D) return Float;

   procedure Set_Floor_Max_Angle (Self : Godot.CharacterBody3D.CharacterBody3D; Radians : Float);

   function Get_Floor_Snap_Length (Self : Godot.CharacterBody3D.CharacterBody3D) return Float;

   procedure Set_Floor_Snap_Length (Self : Godot.CharacterBody3D.CharacterBody3D; Floor_Snap_Length : Float);

   function Get_Wall_Min_Slide_Angle (Self : Godot.CharacterBody3D.CharacterBody3D) return Float;

   procedure Set_Wall_Min_Slide_Angle (Self : Godot.CharacterBody3D.CharacterBody3D; Radians : Float);

   function Get_Up_Direction (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   procedure Set_Up_Direction (Self : Godot.CharacterBody3D.CharacterBody3D; Up_Direction : Godot.Vector3);

   procedure Set_Motion_Mode (Self : Godot.CharacterBody3D.CharacterBody3D; Mode : Godot.CharacterBody3D.MotionMode);

   function Get_Motion_Mode (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.CharacterBody3D.MotionMode;

   procedure Set_Platform_On_Leave
     (Self                    : Godot.CharacterBody3D.CharacterBody3D;
      On_Leave_Apply_Velocity : Godot.CharacterBody3D.PlatformOnLeave);

   function Get_Platform_On_Leave
     (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.CharacterBody3D.PlatformOnLeave;

   function Is_On_Floor (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   function Is_On_Floor_Only (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   function Is_On_Ceiling (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   function Is_On_Ceiling_Only (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   function Is_On_Wall (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   function Is_On_Wall_Only (Self : Godot.CharacterBody3D.CharacterBody3D) return Boolean;

   function Get_Floor_Normal (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   function Get_Wall_Normal (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   function Get_Last_Motion (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   function Get_Position_Delta (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   function Get_Real_Velocity (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   function Get_Floor_Angle
     (Self         : Godot.CharacterBody3D.CharacterBody3D;
      Up_Direction : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0)) return Float;

   function Get_Platform_Velocity (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   function Get_Platform_Angular_Velocity (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.Vector3;

   function Get_Slide_Collision_Count (Self : Godot.CharacterBody3D.CharacterBody3D) return Integer;

   function Get_Slide_Collision
     (Self      : Godot.CharacterBody3D.CharacterBody3D;
      Slide_Idx : Integer) return Godot.KinematicCollision3D.KinematicCollision3D'Class;

   function Get_Last_Slide_Collision
     (Self : Godot.CharacterBody3D.CharacterBody3D) return Godot.KinematicCollision3D.KinematicCollision3D'Class;

   --  Make Extended, an Ada type derived from CharacterBody3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CharacterBody3D.CharacterBody3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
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

end Godot.CharacterBody3D;
