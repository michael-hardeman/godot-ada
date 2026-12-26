--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.Resource;

package Godot.PhysicsShapeQueryParameters3D is

   type PhysicsShapeQueryParameters3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsShapeQueryParameters3D, like PhysicsShapeQueryParameters3D.new () in GDScript.
   function Create return PhysicsShapeQueryParameters3D'Class;

   procedure Set_Shape
     (Self  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Shape : Godot.Resource.Resource'Class);

   function Get_Shape
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.Resource.Resource'Class;

   procedure Set_Shape_Rid
     (Self  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Shape : Godot.RID);

   function Get_Shape_Rid (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.RID;

   procedure Set_Transform
     (Self      : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Transform : Godot.Transform3D);

   function Get_Transform
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.Transform3D;

   procedure Set_Motion
     (Self   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Motion : Godot.Vector3);

   function Get_Motion
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.Vector3;

   procedure Set_Margin (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D; Margin : Float);

   function Get_Margin (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Float;

   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Collision_Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Interfaces.Unsigned_32;

   procedure Set_Exclude
     (Self    : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Exclude : Godot.GArray);

   function Get_Exclude
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.GArray;

   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Boolean;

   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Enable : Boolean);

   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsShapeQueryParameters3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D with private;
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

end Godot.PhysicsShapeQueryParameters3D;
