--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
with Interfaces;
limited with Godot.InputEvent;

package Godot.NavigationObstacle2D is

   type NavigationObstacle2D is new Godot.Node2D.Node2D with null record;

   --  A new NavigationObstacle2D, like NavigationObstacle2D.new () in GDScript.
   function Create return NavigationObstacle2D'Class;

   function Get_Rid (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Godot.RID;

   procedure Set_Avoidance_Enabled (Self : Godot.NavigationObstacle2D.NavigationObstacle2D; Enabled : Boolean);

   function Get_Avoidance_Enabled (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Boolean;

   procedure Set_Navigation_Map (Self : Godot.NavigationObstacle2D.NavigationObstacle2D; Navigation_Map : Godot.RID);

   function Get_Navigation_Map (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Godot.RID;

   procedure Set_Radius (Self : Godot.NavigationObstacle2D.NavigationObstacle2D; Radius : Float);

   function Get_Radius (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Float;

   procedure Set_Velocity (Self : Godot.NavigationObstacle2D.NavigationObstacle2D; Velocity : Godot.Vector2);

   function Get_Velocity (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Godot.Vector2;

   procedure Set_Vertices
     (Self     : Godot.NavigationObstacle2D.NavigationObstacle2D;
      Vertices : Godot.PackedVector2Array);

   function Get_Vertices (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Godot.PackedVector2Array;

   procedure Set_Avoidance_Layers
     (Self   : Godot.NavigationObstacle2D.NavigationObstacle2D;
      Layers : Interfaces.Unsigned_32);

   function Get_Avoidance_Layers
     (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Interfaces.Unsigned_32;

   procedure Set_Avoidance_Layer_Value
     (Self         : Godot.NavigationObstacle2D.NavigationObstacle2D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Avoidance_Layer_Value
     (Self         : Godot.NavigationObstacle2D.NavigationObstacle2D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Affect_Navigation_Mesh (Self : Godot.NavigationObstacle2D.NavigationObstacle2D; Enabled : Boolean);

   function Get_Affect_Navigation_Mesh (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Boolean;

   procedure Set_Carve_Navigation_Mesh (Self : Godot.NavigationObstacle2D.NavigationObstacle2D; Enabled : Boolean);

   function Get_Carve_Navigation_Mesh (Self : Godot.NavigationObstacle2D.NavigationObstacle2D) return Boolean;

   --  Make Extended, an Ada type derived from NavigationObstacle2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationObstacle2D.NavigationObstacle2D with private;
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

end Godot.NavigationObstacle2D;
