--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.PolygonPathFinder is

   type PolygonPathFinder is new Godot.Resource.Resource with null record;

   --  A new PolygonPathFinder, like PolygonPathFinder.new () in GDScript.
   function Create return PolygonPathFinder'Class;

   procedure Setup
     (Self        : Godot.PolygonPathFinder.PolygonPathFinder;
      Points      : Godot.PackedVector2Array;
      Connections : Godot.PackedInt32Array);

   function Find_Path
     (Self : Godot.PolygonPathFinder.PolygonPathFinder;
      From : Godot.Vector2;
      To   : Godot.Vector2) return Godot.PackedVector2Array;

   function Get_Intersections
     (Self : Godot.PolygonPathFinder.PolygonPathFinder;
      From : Godot.Vector2;
      To   : Godot.Vector2) return Godot.PackedVector2Array;

   function Get_Closest_Point
     (Self  : Godot.PolygonPathFinder.PolygonPathFinder;
      Point : Godot.Vector2) return Godot.Vector2;

   function Is_Point_Inside (Self : Godot.PolygonPathFinder.PolygonPathFinder; Point : Godot.Vector2) return Boolean;

   procedure Set_Point_Penalty
     (Self    : Godot.PolygonPathFinder.PolygonPathFinder;
      Idx     : Integer;
      Penalty : Float);

   function Get_Point_Penalty (Self : Godot.PolygonPathFinder.PolygonPathFinder; Idx : Integer) return Float;

   function Get_Bounds (Self : Godot.PolygonPathFinder.PolygonPathFinder) return Godot.Rect2;

   --  Make Extended, an Ada type derived from PolygonPathFinder, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PolygonPathFinder.PolygonPathFinder with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PolygonPathFinder;
