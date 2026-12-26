--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.CollisionObject3D;

package Godot.GLTFPhysicsBody is

   type GLTFPhysicsBody is new Godot.Resource.Resource with null record;

   --  A new GLTFPhysicsBody, like GLTFPhysicsBody.new () in GDScript.
   function Create return GLTFPhysicsBody'Class;

   function From_Node
     (Body_Node : Godot.CollisionObject3D.CollisionObject3D'Class) return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class;

   function To_Node
     (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.CollisionObject3D.CollisionObject3D'Class;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class;

   function To_Dictionary (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Dictionary;

   function Get_Body_Type (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.GString;

   procedure Set_Body_Type (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Body_Type : Godot.GString);

   function Get_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Float;

   procedure Set_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Mass : Float);

   function Get_Linear_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   procedure Set_Linear_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Linear_Velocity : Godot.Vector3);

   function Get_Angular_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   procedure Set_Angular_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Angular_Velocity : Godot.Vector3);

   function Get_Center_Of_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   procedure Set_Center_Of_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Center_Of_Mass : Godot.Vector3);

   function Get_Inertia_Diagonal (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   procedure Set_Inertia_Diagonal (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Inertia_Diagonal : Godot.Vector3);

   function Get_Inertia_Orientation (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Quaternion;

   procedure Set_Inertia_Orientation
     (Self                : Godot.GLTFPhysicsBody.GLTFPhysicsBody;
      Inertia_Orientation : Godot.Quaternion);

   function Get_Inertia_Tensor (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Basis;

   procedure Set_Inertia_Tensor (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Inertia_Tensor : Godot.Basis);

   --  Make Extended, an Ada type derived from GLTFPhysicsBody, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFPhysicsBody.GLTFPhysicsBody with private;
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

end Godot.GLTFPhysicsBody;
