--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsPointQueryParameters3D is

   type PhysicsPointQueryParameters3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsPointQueryParameters3D, like PhysicsPointQueryParameters3D.new () in GDScript.
   function Create return PhysicsPointQueryParameters3D'Class;

   procedure Set_Position
     (Self     : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D;
      Position : Godot.Vector3);

   function Get_Position
     (Self : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D) return Godot.Vector3;

   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D;
      Collision_Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D) return Interfaces.Unsigned_32;

   procedure Set_Exclude
     (Self    : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D;
      Exclude : Godot.GArray);

   function Get_Exclude
     (Self : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D) return Godot.GArray;

   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D;
      Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D) return Boolean;

   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D;
      Enable : Boolean);

   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsPointQueryParameters3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D with private;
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

end Godot.PhysicsPointQueryParameters3D;
