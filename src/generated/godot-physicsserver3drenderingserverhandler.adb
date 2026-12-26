--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.PhysicsServer3DRenderingServerHandler;

package body Godot.PhysicsServer3DRenderingServerHandler is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsServer3DRenderingServerHandler'Class is
   begin
      return PhysicsServer3DRenderingServerHandler'Class (Runtime.Construct_Object
        ("PhysicsServer3DRenderingServerHandler", PhysicsServer3DRenderingServerHandler'Tag));
   end Create;

   Set_Vertex_Bind : Runtime.Method_Cache;

   procedure Set_Vertex
     (Self      : Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler;
      Vertex_Id : Integer;
      Vertex    : Godot.Vector3) is
      Vertex_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Id);
      Vertex_Argument : aliased constant Godot.Vector3 := Vertex;
   begin
      Runtime.Call (Set_Vertex_Bind, "PhysicsServer3DRenderingServerHandler", "set_vertex", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertex_Id_Argument'Address, Vertex_Argument'Address],
         System.Null_Address);
   end Set_Vertex;

   Set_Normal_Bind : Runtime.Method_Cache;

   procedure Set_Normal
     (Self      : Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler;
      Vertex_Id : Integer;
      Normal    : Godot.Vector3) is
      Vertex_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Id);
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
   begin
      Runtime.Call (Set_Normal_Bind, "PhysicsServer3DRenderingServerHandler", "set_normal", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertex_Id_Argument'Address, Normal_Argument'Address],
         System.Null_Address);
   end Set_Normal;

   Set_Aabb_Bind : Runtime.Method_Cache;

   procedure Set_Aabb
     (Self       : Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler;
      Aabb_Value : Godot.AABB) is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Set_Aabb_Bind, "PhysicsServer3DRenderingServerHandler", "set_aabb", 259215842,
         Runtime.Not_Null (Godot.Handle (Self)), [Aabb_Value_Argument'Address], System.Null_Address);
   end Set_Aabb;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Set_Vertex_Callback :
        access procedure
          (Self      : in out Extended;
           Vertex_Id : Integer;
           Vertex    : Godot.Vector3) := Set_Vertex;
      procedure Set_Vertex_Thunk
        is new Godot.Virtuals.PhysicsServer3DRenderingServerHandler.Set_Vertex
          (Extended, Set_Vertex_Callback);
      Set_Normal_Callback :
        access procedure
          (Self      : in out Extended;
           Vertex_Id : Integer;
           Normal    : Godot.Vector3) := Set_Normal;
      procedure Set_Normal_Thunk
        is new Godot.Virtuals.PhysicsServer3DRenderingServerHandler.Set_Normal
          (Extended, Set_Normal_Callback);
      Set_Aabb_Callback :
        access procedure
          (Self       : in out Extended;
           Aabb_Value : Godot.AABB) := Set_Aabb;
      procedure Set_Aabb_Thunk
        is new Godot.Virtuals.PhysicsServer3DRenderingServerHandler.Set_Aabb
          (Extended, Set_Aabb_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Set_Vertex /= null then
            Shared.Add_Virtual ("_set_vertex", Set_Vertex_Thunk'Unrestricted_Access);
         end if;
         if Set_Normal /= null then
            Shared.Add_Virtual ("_set_normal", Set_Normal_Thunk'Unrestricted_Access);
         end if;
         if Set_Aabb /= null then
            Shared.Add_Virtual ("_set_aabb", Set_Aabb_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsServer3DRenderingServerHandler",
        Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsServer3DRenderingServerHandler;
