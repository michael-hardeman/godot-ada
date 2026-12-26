--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.EditorNode3DGizmoPlugin;
with Godot.Material;
with Godot.Mesh;
with Godot.Node;
with Godot.Node3D;
with Godot.Runtime;
with Godot.SkinReference;
with Godot.TriangleMesh;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorNode3DGizmo;

package body Godot.EditorNode3DGizmo is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorNode3DGizmo.EditorNode3DGizmo do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorNode3DGizmo'Class is
   begin
      return EditorNode3DGizmo'Class (Runtime.Construct_Object ("EditorNode3DGizmo", EditorNode3DGizmo'Tag,
        Counted => True));
   end Create;

   Add_Lines_Bind : Runtime.Method_Cache;

   procedure Add_Lines
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Lines          : Godot.PackedVector3Array;
      Material_Value : Godot.Material.Material'Class;
      Billboard      : Boolean := False;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
      Billboard_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Billboard);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Add_Lines_Bind, "EditorNode3DGizmo", "add_lines", 2910971437, Godot.Handle (Self),
         [Lines.Value.Native'Address, Material_Value_Argument'Address, Billboard_Argument'Address,
         Modulate_Argument'Address], System.Null_Address);
   end Add_Lines;

   Add_Mesh_Bind : Runtime.Method_Cache;

   procedure Add_Mesh
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Mesh_Value     : Godot.Mesh.Mesh'Class;
      Material_Value : Godot.Material.Material'Class;
      Transform      : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)),
        (0.0, 0.0, 0.0));
      Skeleton       : Godot.SkinReference.SkinReference'Class) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Skeleton_Argument : aliased constant System.Address := Godot.Handle (Skeleton);
   begin
      Runtime.Call (Add_Mesh_Bind, "EditorNode3DGizmo", "add_mesh", 1579955111, Godot.Handle (Self),
         [Mesh_Value_Argument'Address, Material_Value_Argument'Address, Transform_Argument'Address,
         Skeleton_Argument'Address], System.Null_Address);
   end Add_Mesh;

   Add_Collision_Segments_Bind : Runtime.Method_Cache;

   procedure Add_Collision_Segments
     (Self     : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Segments : Godot.PackedVector3Array) is
   begin
      Runtime.Call (Add_Collision_Segments_Bind, "EditorNode3DGizmo", "add_collision_segments", 334873810,
         Godot.Handle (Self), [Segments.Value.Native'Address], System.Null_Address);
   end Add_Collision_Segments;

   Add_Collision_Triangles_Bind : Runtime.Method_Cache;

   procedure Add_Collision_Triangles
     (Self      : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Triangles : Godot.TriangleMesh.TriangleMesh'Class) is
      Triangles_Argument : aliased constant System.Address := Godot.Handle (Triangles);
   begin
      Runtime.Call (Add_Collision_Triangles_Bind, "EditorNode3DGizmo", "add_collision_triangles", 54901064,
         Godot.Handle (Self), [Triangles_Argument'Address], System.Null_Address);
   end Add_Collision_Triangles;

   Add_Unscaled_Billboard_Bind : Runtime.Method_Cache;

   procedure Add_Unscaled_Billboard
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Material_Value : Godot.Material.Material'Class;
      Default_Scale  : Float := 1.0;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
      Default_Scale_Argument : aliased constant Long_Float := Long_Float (Default_Scale);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Add_Unscaled_Billboard_Bind, "EditorNode3DGizmo", "add_unscaled_billboard", 520007164,
         Godot.Handle (Self), [Material_Value_Argument'Address, Default_Scale_Argument'Address,
         Modulate_Argument'Address], System.Null_Address);
   end Add_Unscaled_Billboard;

   Add_Handles_Bind : Runtime.Method_Cache;

   procedure Add_Handles
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Handles        : Godot.PackedVector3Array;
      Material_Value : Godot.Material.Material'Class;
      Ids            : Godot.PackedInt32Array;
      Billboard      : Boolean := False;
      Secondary      : Boolean := False) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
      Billboard_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Billboard);
      Secondary_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Secondary);
   begin
      Runtime.Call (Add_Handles_Bind, "EditorNode3DGizmo", "add_handles", 2254560097, Godot.Handle (Self),
         [Handles.Value.Native'Address, Material_Value_Argument'Address, Ids.Value.Native'Address,
         Billboard_Argument'Address, Secondary_Argument'Address], System.Null_Address);
   end Add_Handles;

   Set_Node_3d_Bind : Runtime.Method_Cache;

   procedure Set_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Set_Node_3d_Bind, "EditorNode3DGizmo", "set_node_3d", 1078189570, Godot.Handle (Self),
         [Node_Value_Argument'Address], System.Null_Address);
   end Set_Node_3d;

   Get_Node_3d_Bind : Runtime.Method_Cache;

   function Get_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.Node3D.Node3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_3d_Bind, "EditorNode3DGizmo", "get_node_3d", 151077316, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node3D.Node3D'Class (Runtime.Wrap (Result, Godot.Node3D.Node3D'Tag, Counted => False,
         Owned => True));
   end Get_Node_3d;

   Get_Plugin_Bind : Runtime.Method_Cache;

   function Get_Plugin
     (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo)
     return Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Plugin_Bind, "EditorNode3DGizmo", "get_plugin", 4250544552, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class (Runtime.Wrap (Result,
         Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Tag, Counted => True, Owned => True));
   end Get_Plugin;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) is
   begin
      Runtime.Call (Clear_Bind, "EditorNode3DGizmo", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

   Set_Hidden_Bind : Runtime.Method_Cache;

   procedure Set_Hidden (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Hidden : Boolean) is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Hidden_Bind, "EditorNode3DGizmo", "set_hidden", 2586408642, Godot.Handle (Self),
         [Hidden_Argument'Address], System.Null_Address);
   end Set_Hidden;

   Is_Subgizmo_Selected_Bind : Runtime.Method_Cache;

   function Is_Subgizmo_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Id : Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Subgizmo_Selected_Bind, "EditorNode3DGizmo", "is_subgizmo_selected", 1116898809,
         Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Subgizmo_Selected;

   Get_Subgizmo_Selection_Bind : Runtime.Method_Cache;

   function Get_Subgizmo_Selection (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Subgizmo_Selection_Bind, "EditorNode3DGizmo", "get_subgizmo_selection", 1930428628,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Subgizmo_Selection;

   Is_Selected_Bind : Runtime.Method_Cache;

   function Is_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selected_Bind, "EditorNode3DGizmo", "is_selected", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Selected;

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
      Redraw_Callback :
        access procedure
          (Self : in out Extended) := Redraw;
      procedure Redraw_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Redraw
          (Extended, Redraw_Callback);
      Get_Handle_Name_Callback :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.GString := Get_Handle_Name;
      procedure Get_Handle_Name_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Get_Handle_Name
          (Extended, Get_Handle_Name_Callback);
      Is_Handle_Highlighted_Callback :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Boolean := Is_Handle_Highlighted;
      procedure Is_Handle_Highlighted_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Is_Handle_Highlighted
          (Extended, Is_Handle_Highlighted_Callback);
      Get_Handle_Value_Callback :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.Variant := Get_Handle_Value;
      procedure Get_Handle_Value_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Get_Handle_Value
          (Extended, Get_Handle_Value_Callback);
      Begin_Handle_Action_Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean) := Begin_Handle_Action;
      procedure Begin_Handle_Action_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Begin_Handle_Action
          (Extended, Begin_Handle_Action_Callback);
      Set_Handle_Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Camera    : Godot.Camera3D.Camera3D'Class;
           Point     : Godot.Vector2) := Set_Handle;
      procedure Set_Handle_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Set_Handle
          (Extended, Set_Handle_Callback);
      Commit_Handle_Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean) := Commit_Handle;
      procedure Commit_Handle_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Commit_Handle
          (Extended, Commit_Handle_Callback);
      Subgizmos_Intersect_Ray_Callback :
        access function
          (Self   : in out Extended;
           Camera : Godot.Camera3D.Camera3D'Class;
           Point  : Godot.Vector2)
          return Integer := Subgizmos_Intersect_Ray;
      procedure Subgizmos_Intersect_Ray_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Subgizmos_Intersect_Ray
          (Extended, Subgizmos_Intersect_Ray_Callback);
      Subgizmos_Intersect_Frustum_Callback :
        access function
          (Self    : in out Extended;
           Camera  : Godot.Camera3D.Camera3D'Class;
           Frustum : Godot.GArray)
          return Godot.PackedInt32Array := Subgizmos_Intersect_Frustum;
      procedure Subgizmos_Intersect_Frustum_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Subgizmos_Intersect_Frustum
          (Extended, Subgizmos_Intersect_Frustum_Callback);
      Set_Subgizmo_Transform_Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Transform : Godot.Transform3D) := Set_Subgizmo_Transform;
      procedure Set_Subgizmo_Transform_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Set_Subgizmo_Transform
          (Extended, Set_Subgizmo_Transform_Callback);
      Get_Subgizmo_Transform_Callback :
        access function
          (Self : in out Extended;
           Id   : Integer)
          return Godot.Transform3D := Get_Subgizmo_Transform;
      procedure Get_Subgizmo_Transform_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Get_Subgizmo_Transform
          (Extended, Get_Subgizmo_Transform_Callback);
      Commit_Subgizmos_Callback :
        access procedure
          (Self     : in out Extended;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean) := Commit_Subgizmos;
      procedure Commit_Subgizmos_Thunk
        is new Godot.Virtuals.EditorNode3DGizmo.Commit_Subgizmos
          (Extended, Commit_Subgizmos_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorNode3DGizmo", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Redraw /= null then
            Registry.Add_Virtual (Class, "_redraw", Redraw_Thunk'Unrestricted_Access);
         end if;
         if Get_Handle_Name /= null then
            Registry.Add_Virtual (Class, "_get_handle_name", Get_Handle_Name_Thunk'Unrestricted_Access);
         end if;
         if Is_Handle_Highlighted /= null then
            Registry.Add_Virtual (Class, "_is_handle_highlighted", Is_Handle_Highlighted_Thunk'Unrestricted_Access);
         end if;
         if Get_Handle_Value /= null then
            Registry.Add_Virtual (Class, "_get_handle_value", Get_Handle_Value_Thunk'Unrestricted_Access);
         end if;
         if Begin_Handle_Action /= null then
            Registry.Add_Virtual (Class, "_begin_handle_action", Begin_Handle_Action_Thunk'Unrestricted_Access);
         end if;
         if Set_Handle /= null then
            Registry.Add_Virtual (Class, "_set_handle", Set_Handle_Thunk'Unrestricted_Access);
         end if;
         if Commit_Handle /= null then
            Registry.Add_Virtual (Class, "_commit_handle", Commit_Handle_Thunk'Unrestricted_Access);
         end if;
         if Subgizmos_Intersect_Ray /= null then
            Registry.Add_Virtual (Class, "_subgizmos_intersect_ray", Subgizmos_Intersect_Ray_Thunk'Unrestricted_Access);
         end if;
         if Subgizmos_Intersect_Frustum /= null then
            Registry.Add_Virtual (Class, "_subgizmos_intersect_frustum",
              Subgizmos_Intersect_Frustum_Thunk'Unrestricted_Access);
         end if;
         if Set_Subgizmo_Transform /= null then
            Registry.Add_Virtual (Class, "_set_subgizmo_transform", Set_Subgizmo_Transform_Thunk'Unrestricted_Access);
         end if;
         if Get_Subgizmo_Transform /= null then
            Registry.Add_Virtual (Class, "_get_subgizmo_transform", Get_Subgizmo_Transform_Thunk'Unrestricted_Access);
         end if;
         if Commit_Subgizmos /= null then
            Registry.Add_Virtual (Class, "_commit_subgizmos", Commit_Subgizmos_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorNode3DGizmo", Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorNode3DGizmo;
