--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.NavigationMesh;
with Godot.NavigationMeshSourceGeometryData3D;
with Godot.Node;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.NavigationMeshGenerator is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationMeshGenerator.NavigationMeshGenerator do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return NavigationMeshGenerator is
   begin
      return NavigationMeshGenerator (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "NavigationMeshGenerator"),
        NavigationMeshGenerator'Tag, Owned => False));
   end Singleton;

   function Create return NavigationMeshGenerator'Class is
   begin
      return NavigationMeshGenerator'Class (Runtime.Construct_Object ("NavigationMeshGenerator",
        NavigationMeshGenerator'Tag));
   end Create;

   Bake_Bind : Runtime.Method_Cache;

   procedure Bake
     (Self            : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class;
      Root_Node       : Godot.Node.Node'Class) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Root_Node_Argument : aliased constant System.Address := Godot.Handle (Root_Node);
   begin
      Runtime.Call (Bake_Bind, "NavigationMeshGenerator", "bake", 1401173477, Runtime.Not_Null (Godot.Handle (Self)),
         [Navigation_Mesh_Argument'Address, Root_Node_Argument'Address], System.Null_Address);
   end Bake;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear
     (Self            : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
   begin
      Runtime.Call (Clear_Bind, "NavigationMeshGenerator", "clear", 2923361153,
         Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Mesh_Argument'Address], System.Null_Address);
   end Clear;

   Parse_Source_Geometry_Data_Bind : Runtime.Method_Cache;

   procedure Parse_Source_Geometry_Data
     (Self                 : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Source_Geometry_Data_Argument : aliased constant System.Address := Godot.Handle (Source_Geometry_Data);
      Root_Node_Argument : aliased constant System.Address := Godot.Handle (Root_Node);
   begin
      Runtime.Call (Parse_Source_Geometry_Data_Bind, "NavigationMeshGenerator", "parse_source_geometry_data",
         3172802542, Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Mesh_Argument'Address,
         Source_Geometry_Data_Argument'Address, Root_Node_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Parse_Source_Geometry_Data;

   Bake_From_Source_Geometry_Data_Bind : Runtime.Method_Cache;

   procedure Bake_From_Source_Geometry_Data
     (Self                 : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Source_Geometry_Data_Argument : aliased constant System.Address := Godot.Handle (Source_Geometry_Data);
   begin
      Runtime.Call (Bake_From_Source_Geometry_Data_Bind, "NavigationMeshGenerator", "bake_from_source_geometry_data",
         1286748856, Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Mesh_Argument'Address,
         Source_Geometry_Data_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Bake_From_Source_Geometry_Data;

   procedure Bake (Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class; Root_Node : Godot.Node.Node'Class) is
   begin
      Bake (Singleton, Navigation_Mesh => Navigation_Mesh, Root_Node => Root_Node);
   end Bake;

   procedure Clear (Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) is
   begin
      Clear (Singleton, Navigation_Mesh => Navigation_Mesh);
   end Clear;

   procedure Parse_Source_Geometry_Data
     (Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty) is
   begin
      Parse_Source_Geometry_Data (Singleton, Navigation_Mesh => Navigation_Mesh,
        Source_Geometry_Data => Source_Geometry_Data, Root_Node => Root_Node, Callback => Callback);
   end Parse_Source_Geometry_Data;

   procedure Bake_From_Source_Geometry_Data
     (Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty) is
   begin
      Bake_From_Source_Geometry_Data (Singleton, Navigation_Mesh => Navigation_Mesh,
        Source_Geometry_Data => Source_Geometry_Data, Callback => Callback);
   end Bake_From_Source_Geometry_Data;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NavigationMeshGenerator", Godot.NavigationMeshGenerator.NavigationMeshGenerator'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.NavigationMeshGenerator;
