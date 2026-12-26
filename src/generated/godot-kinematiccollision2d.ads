--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.RefCounted;
with Interfaces;

package Godot.KinematicCollision2D is

   type KinematicCollision2D is new Godot.RefCounted.RefCounted with null record;

   --  A new KinematicCollision2D, like KinematicCollision2D.new () in GDScript.
   function Create return KinematicCollision2D'Class;

   function Get_Position (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Vector2;

   function Get_Normal (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Vector2;

   function Get_Travel (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Vector2;

   function Get_Remainder (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Vector2;

   function Get_Angle
     (Self         : Godot.KinematicCollision2D.KinematicCollision2D;
      Up_Direction : Godot.Vector2 := Godot.Vector2'(0.0, -1.0)) return Float;

   function Get_Depth (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Float;

   function Get_Local_Shape (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Object.Object'Class;

   function Get_Collider (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Object.Object'Class;

   function Get_Collider_Id (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Interfaces.Unsigned_64;

   function Get_Collider_Rid (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.RID;

   function Get_Collider_Shape
     (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Object.Object'Class;

   function Get_Collider_Shape_Index (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Integer;

   function Get_Collider_Velocity (Self : Godot.KinematicCollision2D.KinematicCollision2D) return Godot.Vector2;

   --  Make Extended, an Ada type derived from KinematicCollision2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.KinematicCollision2D.KinematicCollision2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.KinematicCollision2D;
