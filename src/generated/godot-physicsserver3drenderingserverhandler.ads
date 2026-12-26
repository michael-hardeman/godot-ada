--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.PhysicsServer3DRenderingServerHandler is

   type PhysicsServer3DRenderingServerHandler is new Godot.Object.Object with null record;

   --  A new PhysicsServer3DRenderingServerHandler, like PhysicsServer3DRenderingServerHandler.new () in GDScript.
   function Create return PhysicsServer3DRenderingServerHandler'Class;

   procedure Set_Vertex
     (Self      : Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler;
      Vertex_Id : Integer;
      Vertex    : Godot.Vector3);

   procedure Set_Normal
     (Self      : Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler;
      Vertex_Id : Integer;
      Normal    : Godot.Vector3);

   procedure Set_Aabb
     (Self       : Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler;
      Aabb_Value : Godot.AABB);

   --  Make Extended, an Ada type derived from PhysicsServer3DRenderingServerHandler, a new Godot class named
   --  Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out
   --  the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler
        with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Set_Vertex :
        access procedure
          (Self      : in out Extended;
           Vertex_Id : Integer;
           Vertex    : Godot.Vector3) := null;
      Set_Normal :
        access procedure
          (Self      : in out Extended;
           Vertex_Id : Integer;
           Normal    : Godot.Vector3) := null;
      Set_Aabb :
        access procedure
          (Self       : in out Extended;
           Aabb_Value : Godot.AABB) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsServer3DRenderingServerHandler;
