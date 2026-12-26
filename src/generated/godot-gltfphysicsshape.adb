--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CollisionShape3D;
with Godot.ImporterMesh;
with Godot.Runtime;
with Godot.Shape3D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.GLTFPhysicsShape is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFPhysicsShape.GLTFPhysicsShape do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFPhysicsShape'Class is
   begin
      return GLTFPhysicsShape'Class (Runtime.Construct_Object ("GLTFPhysicsShape", GLTFPhysicsShape'Tag,
        Counted => True));
   end Create;

   From_Node_Bind : Runtime.Method_Cache;

   function From_Node
     (Shape_Node : Godot.CollisionShape3D.CollisionShape3D'Class)
     return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class is
      Shape_Node_Argument : aliased constant System.Address := Godot.Handle (Shape_Node);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Node_Bind, "GLTFPhysicsShape", "from_node", 3613751275, System.Null_Address,
         [Shape_Node_Argument'Address], Result'Address);
      return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class (Runtime.Wrap (Result,
         Godot.GLTFPhysicsShape.GLTFPhysicsShape'Tag, Counted => True, Owned => True));
   end From_Node;

   To_Node_Bind : Runtime.Method_Cache;

   function To_Node
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.CollisionShape3D.CollisionShape3D'Class is
      Cache_Shapes_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cache_Shapes);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (To_Node_Bind, "GLTFPhysicsShape", "to_node", 563689933, Godot.Handle (Self),
         [Cache_Shapes_Argument'Address], Result'Address);
      return Godot.CollisionShape3D.CollisionShape3D'Class (Runtime.Wrap (Result,
         Godot.CollisionShape3D.CollisionShape3D'Tag, Counted => False, Owned => True));
   end To_Node;

   From_Resource_Bind : Runtime.Method_Cache;

   function From_Resource
     (Shape_Resource : Godot.Shape3D.Shape3D'Class) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class is
      Shape_Resource_Argument : aliased constant System.Address := Godot.Handle (Shape_Resource);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Resource_Bind, "GLTFPhysicsShape", "from_resource", 3845569786, System.Null_Address,
         [Shape_Resource_Argument'Address], Result'Address);
      return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class (Runtime.Wrap (Result,
         Godot.GLTFPhysicsShape.GLTFPhysicsShape'Tag, Counted => True, Owned => True));
   end From_Resource;

   To_Resource_Bind : Runtime.Method_Cache;

   function To_Resource
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.Shape3D.Shape3D'Class is
      Cache_Shapes_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cache_Shapes);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (To_Resource_Bind, "GLTFPhysicsShape", "to_resource", 1913542110, Godot.Handle (Self),
         [Cache_Shapes_Argument'Address], Result'Address);
      return Godot.Shape3D.Shape3D'Class (Runtime.Wrap (Result, Godot.Shape3D.Shape3D'Tag, Counted => True,
         Owned => True));
   end To_Resource;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary
     (Dictionary_Value : Godot.Dictionary) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFPhysicsShape", "from_dictionary", 2390691823, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class (Runtime.Wrap (Result,
         Godot.GLTFPhysicsShape.GLTFPhysicsShape'Tag, Counted => True, Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFPhysicsShape", "to_dictionary", 3102165223, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Shape_Type_Bind : Runtime.Method_Cache;

   function Get_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Shape_Type_Bind, "GLTFPhysicsShape", "get_shape_type", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Shape_Type;

   Set_Shape_Type_Bind : Runtime.Method_Cache;

   procedure Set_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Shape_Type : Godot.GString) is
   begin
      Runtime.Call (Set_Shape_Type_Bind, "GLTFPhysicsShape", "set_shape_type", 83702148, Godot.Handle (Self),
         [Shape_Type.Value.Native'Address], System.Null_Address);
   end Set_Shape_Type;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Size_Bind, "GLTFPhysicsShape", "get_size", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Size : Godot.Vector3) is
      Size_Argument : aliased constant Godot.Vector3 := Size;
   begin
      Runtime.Call (Set_Size_Bind, "GLTFPhysicsShape", "set_size", 3460891852, Godot.Handle (Self),
         [Size_Argument'Address], System.Null_Address);
   end Set_Size;

   Get_Radius_Bind : Runtime.Method_Cache;

   function Get_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Radius_Bind, "GLTFPhysicsShape", "get_radius", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Radius;

   Set_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Radius_Bind, "GLTFPhysicsShape", "set_radius", 373806689, Godot.Handle (Self),
         [Radius_Argument'Address], System.Null_Address);
   end Set_Radius;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Height_Bind, "GLTFPhysicsShape", "get_height", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Height;

   Set_Height_Bind : Runtime.Method_Cache;

   procedure Set_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Height : Float) is
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Set_Height_Bind, "GLTFPhysicsShape", "set_height", 373806689, Godot.Handle (Self),
         [Height_Argument'Address], System.Null_Address);
   end Set_Height;

   Get_Is_Trigger_Bind : Runtime.Method_Cache;

   function Get_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Is_Trigger_Bind, "GLTFPhysicsShape", "get_is_trigger", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Is_Trigger;

   Set_Is_Trigger_Bind : Runtime.Method_Cache;

   procedure Set_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Is_Trigger : Boolean) is
      Is_Trigger_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Trigger);
   begin
      Runtime.Call (Set_Is_Trigger_Bind, "GLTFPhysicsShape", "set_is_trigger", 2586408642, Godot.Handle (Self),
         [Is_Trigger_Argument'Address], System.Null_Address);
   end Set_Is_Trigger;

   Get_Mesh_Index_Bind : Runtime.Method_Cache;

   function Get_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mesh_Index_Bind, "GLTFPhysicsShape", "get_mesh_index", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Mesh_Index;

   Set_Mesh_Index_Bind : Runtime.Method_Cache;

   procedure Set_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Mesh_Index : Integer) is
      Mesh_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mesh_Index);
   begin
      Runtime.Call (Set_Mesh_Index_Bind, "GLTFPhysicsShape", "set_mesh_index", 1286410249, Godot.Handle (Self),
         [Mesh_Index_Argument'Address], System.Null_Address);
   end Set_Mesh_Index;

   Get_Importer_Mesh_Bind : Runtime.Method_Cache;

   function Get_Importer_Mesh
     (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.ImporterMesh.ImporterMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Importer_Mesh_Bind, "GLTFPhysicsShape", "get_importer_mesh", 3161779525, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ImporterMesh.ImporterMesh'Class (Runtime.Wrap (Result, Godot.ImporterMesh.ImporterMesh'Tag,
         Counted => True, Owned => True));
   end Get_Importer_Mesh;

   Set_Importer_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Importer_Mesh
     (Self          : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Importer_Mesh : Godot.ImporterMesh.ImporterMesh'Class) is
      Importer_Mesh_Argument : aliased constant System.Address := Godot.Handle (Importer_Mesh);
   begin
      Runtime.Call (Set_Importer_Mesh_Bind, "GLTFPhysicsShape", "set_importer_mesh", 2255166972, Godot.Handle (Self),
         [Importer_Mesh_Argument'Address], System.Null_Address);
   end Set_Importer_Mesh;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GLTFPhysicsShape", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GLTFPhysicsShape", Godot.GLTFPhysicsShape.GLTFPhysicsShape'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GLTFPhysicsShape;
