--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
with Interfaces;
limited with Godot.InputEvent;

package Godot.NavigationObstacle3D is

   type NavigationObstacle3D is new Godot.Node3D.Node3D with null record;

   --  A new NavigationObstacle3D, like NavigationObstacle3D.new () in GDScript.
   function Create return NavigationObstacle3D'Class;

   function Get_Rid (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Godot.RID;

   procedure Set_Avoidance_Enabled (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Enabled : Boolean);

   function Get_Avoidance_Enabled (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Boolean;

   procedure Set_Navigation_Map (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Navigation_Map : Godot.RID);

   function Get_Navigation_Map (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Godot.RID;

   procedure Set_Radius (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Radius : Float);

   function Get_Radius (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Float;

   procedure Set_Height (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Height : Float);

   function Get_Height (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Float;

   procedure Set_Velocity (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Velocity : Godot.Vector3);

   function Get_Velocity (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Godot.Vector3;

   procedure Set_Vertices
     (Self     : Godot.NavigationObstacle3D.NavigationObstacle3D;
      Vertices : Godot.PackedVector3Array);

   function Get_Vertices (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Godot.PackedVector3Array;

   procedure Set_Avoidance_Layers
     (Self   : Godot.NavigationObstacle3D.NavigationObstacle3D;
      Layers : Interfaces.Unsigned_32);

   function Get_Avoidance_Layers
     (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Interfaces.Unsigned_32;

   procedure Set_Avoidance_Layer_Value
     (Self         : Godot.NavigationObstacle3D.NavigationObstacle3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Avoidance_Layer_Value
     (Self         : Godot.NavigationObstacle3D.NavigationObstacle3D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Use_3d_Avoidance (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Enabled : Boolean);

   function Get_Use_3d_Avoidance (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Boolean;

   procedure Set_Affect_Navigation_Mesh (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Enabled : Boolean);

   function Get_Affect_Navigation_Mesh (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Boolean;

   procedure Set_Carve_Navigation_Mesh (Self : Godot.NavigationObstacle3D.NavigationObstacle3D; Enabled : Boolean);

   function Get_Carve_Navigation_Mesh (Self : Godot.NavigationObstacle3D.NavigationObstacle3D) return Boolean;

   --  Make Extended, an Ada type derived from NavigationObstacle3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationObstacle3D.NavigationObstacle3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.NavigationObstacle3D;
