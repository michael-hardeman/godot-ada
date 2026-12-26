--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CollisionObject2D;
with Godot.Node;
limited with Godot.InputEvent;
limited with Godot.Viewport;

package Godot.Area2D is

   type Area2D is new Godot.CollisionObject2D.CollisionObject2D with null record;

   type SpaceOverride is
     (SPACE_OVERRIDE_DISABLED,
      SPACE_OVERRIDE_COMBINE,
      SPACE_OVERRIDE_COMBINE_REPLACE,
      SPACE_OVERRIDE_REPLACE,
      SPACE_OVERRIDE_REPLACE_COMBINE);
   for SpaceOverride use
     (SPACE_OVERRIDE_DISABLED => 0,
      SPACE_OVERRIDE_COMBINE => 1,
      SPACE_OVERRIDE_COMBINE_REPLACE => 2,
      SPACE_OVERRIDE_REPLACE => 3,
      SPACE_OVERRIDE_REPLACE_COMBINE => 4);
   for SpaceOverride'Size use 64;

   --  A new Area2D, like Area2D.new () in GDScript.
   function Create return Area2D'Class;

   procedure Set_Gravity_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride);

   function Get_Gravity_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride;

   procedure Set_Gravity_Is_Point (Self : Godot.Area2D.Area2D; Enable : Boolean);

   function Is_Gravity_A_Point (Self : Godot.Area2D.Area2D) return Boolean;

   procedure Set_Gravity_Point_Unit_Distance (Self : Godot.Area2D.Area2D; Distance_Scale : Float);

   function Get_Gravity_Point_Unit_Distance (Self : Godot.Area2D.Area2D) return Float;

   procedure Set_Gravity_Point_Center (Self : Godot.Area2D.Area2D; Center : Godot.Vector2);

   function Get_Gravity_Point_Center (Self : Godot.Area2D.Area2D) return Godot.Vector2;

   procedure Set_Gravity_Direction (Self : Godot.Area2D.Area2D; Direction : Godot.Vector2);

   function Get_Gravity_Direction (Self : Godot.Area2D.Area2D) return Godot.Vector2;

   procedure Set_Gravity (Self : Godot.Area2D.Area2D; Gravity : Float);

   function Get_Gravity (Self : Godot.Area2D.Area2D) return Float;

   procedure Set_Linear_Damp_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride);

   function Get_Linear_Damp_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride;

   procedure Set_Angular_Damp_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride);

   function Get_Angular_Damp_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride;

   procedure Set_Linear_Damp (Self : Godot.Area2D.Area2D; Linear_Damp : Float);

   function Get_Linear_Damp (Self : Godot.Area2D.Area2D) return Float;

   procedure Set_Angular_Damp (Self : Godot.Area2D.Area2D; Angular_Damp : Float);

   function Get_Angular_Damp (Self : Godot.Area2D.Area2D) return Float;

   procedure Set_Priority (Self : Godot.Area2D.Area2D; Priority : Integer);

   function Get_Priority (Self : Godot.Area2D.Area2D) return Integer;

   procedure Set_Monitoring (Self : Godot.Area2D.Area2D; Enable : Boolean);

   function Is_Monitoring (Self : Godot.Area2D.Area2D) return Boolean;

   procedure Set_Monitorable (Self : Godot.Area2D.Area2D; Enable : Boolean);

   function Is_Monitorable (Self : Godot.Area2D.Area2D) return Boolean;

   function Get_Overlapping_Bodies (Self : Godot.Area2D.Area2D) return Godot.GArray;

   function Get_Overlapping_Areas (Self : Godot.Area2D.Area2D) return Godot.GArray;

   function Has_Overlapping_Bodies (Self : Godot.Area2D.Area2D) return Boolean;

   function Has_Overlapping_Areas (Self : Godot.Area2D.Area2D) return Boolean;

   function Overlaps_Body (Self : Godot.Area2D.Area2D; Body_Value : Godot.Node.Node'Class) return Boolean;

   function Overlaps_Area (Self : Godot.Area2D.Area2D; Area : Godot.Node.Node'Class) return Boolean;

   procedure Set_Audio_Bus_Name (Self : Godot.Area2D.Area2D; Name : Godot.StringName);

   function Get_Audio_Bus_Name (Self : Godot.Area2D.Area2D) return Godot.StringName;

   procedure Set_Audio_Bus_Override (Self : Godot.Area2D.Area2D; Enable : Boolean);

   function Is_Overriding_Audio_Bus (Self : Godot.Area2D.Area2D) return Boolean;

   --  Make Extended, an Ada type derived from Area2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Area2D.Area2D with private;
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

end Godot.Area2D;
