--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.CollisionShape3D;
limited with Godot.ImporterMesh;
limited with Godot.Shape3D;

package Godot.GLTFPhysicsShape is

   type GLTFPhysicsShape is new Godot.Resource.Resource with null record;

   --  A new GLTFPhysicsShape, like GLTFPhysicsShape.new () in GDScript.
   function Create return GLTFPhysicsShape'Class;

   function From_Node
     (Shape_Node : Godot.CollisionShape3D.CollisionShape3D'Class)
     return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   function To_Node
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.CollisionShape3D.CollisionShape3D'Class;

   function From_Resource
     (Shape_Resource : Godot.Shape3D.Shape3D'Class) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   function To_Resource
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.Shape3D.Shape3D'Class;

   function From_Dictionary
     (Dictionary_Value : Godot.Dictionary) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   function To_Dictionary (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Dictionary;

   function Get_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.GString;

   procedure Set_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Shape_Type : Godot.GString);

   function Get_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Vector3;

   procedure Set_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Size : Godot.Vector3);

   function Get_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float;

   procedure Set_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Radius : Float);

   function Get_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float;

   procedure Set_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Height : Float);

   function Get_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Boolean;

   procedure Set_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Is_Trigger : Boolean);

   function Get_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Integer;

   procedure Set_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Mesh_Index : Integer);

   function Get_Importer_Mesh
     (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.ImporterMesh.ImporterMesh'Class;

   procedure Set_Importer_Mesh
     (Self          : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Importer_Mesh : Godot.ImporterMesh.ImporterMesh'Class);

   --  Make Extended, an Ada type derived from GLTFPhysicsShape, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFPhysicsShape.GLTFPhysicsShape with private;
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

end Godot.GLTFPhysicsShape;
