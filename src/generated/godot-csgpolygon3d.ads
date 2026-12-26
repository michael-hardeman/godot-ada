--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CSGPrimitive3D;
limited with Godot.InputEvent;
limited with Godot.Material;

package Godot.CSGPolygon3D is

   type CSGPolygon3D is new Godot.CSGPrimitive3D.CSGPrimitive3D with null record;

   type Mode is
     (MODE_DEPTH,
      MODE_SPIN,
      MODE_PATH);
   for Mode use
     (MODE_DEPTH => 0,
      MODE_SPIN => 1,
      MODE_PATH => 2);
   for Mode'Size use 64;

   type PathRotation is
     (PATH_ROTATION_POLYGON,
      PATH_ROTATION_PATH,
      PATH_ROTATION_PATH_FOLLOW);
   for PathRotation use
     (PATH_ROTATION_POLYGON => 0,
      PATH_ROTATION_PATH => 1,
      PATH_ROTATION_PATH_FOLLOW => 2);
   for PathRotation'Size use 64;

   type PathIntervalType is
     (PATH_INTERVAL_DISTANCE,
      PATH_INTERVAL_SUBDIVIDE);
   for PathIntervalType use
     (PATH_INTERVAL_DISTANCE => 0,
      PATH_INTERVAL_SUBDIVIDE => 1);
   for PathIntervalType'Size use 64;

   --  A new CSGPolygon3D, like CSGPolygon3D.new () in GDScript.
   function Create return CSGPolygon3D'Class;

   procedure Set_Polygon (Self : Godot.CSGPolygon3D.CSGPolygon3D; Polygon : Godot.PackedVector2Array);

   function Get_Polygon (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.PackedVector2Array;

   procedure Set_Mode (Self : Godot.CSGPolygon3D.CSGPolygon3D; Mode_Value : Godot.CSGPolygon3D.Mode);

   function Get_Mode (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.Mode;

   procedure Set_Depth (Self : Godot.CSGPolygon3D.CSGPolygon3D; Depth : Float);

   function Get_Depth (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Spin_Degrees (Self : Godot.CSGPolygon3D.CSGPolygon3D; Degrees : Float);

   function Get_Spin_Degrees (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Spin_Sides (Self : Godot.CSGPolygon3D.CSGPolygon3D; Spin_Sides : Integer);

   function Get_Spin_Sides (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Integer;

   procedure Set_Path_Node (Self : Godot.CSGPolygon3D.CSGPolygon3D; Path : Godot.NodePath);

   function Get_Path_Node (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.NodePath;

   procedure Set_Path_Interval_Type
     (Self          : Godot.CSGPolygon3D.CSGPolygon3D;
      Interval_Type : Godot.CSGPolygon3D.PathIntervalType);

   function Get_Path_Interval_Type
     (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.PathIntervalType;

   procedure Set_Path_Interval (Self : Godot.CSGPolygon3D.CSGPolygon3D; Interval : Float);

   function Get_Path_Interval (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Path_Simplify_Angle (Self : Godot.CSGPolygon3D.CSGPolygon3D; Degrees : Float);

   function Get_Path_Simplify_Angle (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Path_Rotation
     (Self          : Godot.CSGPolygon3D.CSGPolygon3D;
      Path_Rotation : Godot.CSGPolygon3D.PathRotation);

   function Get_Path_Rotation (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.PathRotation;

   procedure Set_Path_Rotation_Accurate (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Get_Path_Rotation_Accurate (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Path_Local (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Is_Path_Local (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Path_Continuous_U (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Is_Path_Continuous_U (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Path_U_Distance (Self : Godot.CSGPolygon3D.CSGPolygon3D; Distance : Float);

   function Get_Path_U_Distance (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Path_Joined (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Is_Path_Joined (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Material (Self : Godot.CSGPolygon3D.CSGPolygon3D; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.Material.Material'Class;

   procedure Set_Smooth_Faces (Self : Godot.CSGPolygon3D.CSGPolygon3D; Smooth_Faces : Boolean);

   function Get_Smooth_Faces (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   --  Make Extended, an Ada type derived from CSGPolygon3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CSGPolygon3D.CSGPolygon3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

end Godot.CSGPolygon3D;
