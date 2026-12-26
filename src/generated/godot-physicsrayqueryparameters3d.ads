--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsRayQueryParameters3D is

   type PhysicsRayQueryParameters3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsRayQueryParameters3D, like PhysicsRayQueryParameters3D.new () in GDScript.
   function Create return PhysicsRayQueryParameters3D'Class;

   function Create
     (From           : Godot.Vector3;
      To             : Godot.Vector3;
      Collision_Mask : Interfaces.Unsigned_32 := 4294967295;
      Exclude        : Godot.GArray) return Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class;

   procedure Set_From (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D; From : Godot.Vector3);

   function Get_From (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.Vector3;

   procedure Set_To (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D; To : Godot.Vector3);

   function Get_To (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.Vector3;

   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Collision_Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Interfaces.Unsigned_32;

   procedure Set_Exclude
     (Self    : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Exclude : Godot.GArray);

   function Get_Exclude (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.GArray;

   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   procedure Set_Hit_From_Inside
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   function Is_Hit_From_Inside_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   procedure Set_Hit_Back_Faces
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   function Is_Hit_Back_Faces_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsRayQueryParameters3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D with private;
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

end Godot.PhysicsRayQueryParameters3D;
