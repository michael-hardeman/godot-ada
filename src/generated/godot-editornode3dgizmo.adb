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
      return EditorNode3DGizmo'Class (Runtime.Construct_Object ("EditorNode3DGizmo", EditorNode3DGizmo'Tag));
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
      Runtime.Call (Add_Lines_Bind, "EditorNode3DGizmo", "add_lines", 2910971437,
         Runtime.Not_Null (Godot.Handle (Self)), [Lines.Value.Native'Address, Material_Value_Argument'Address,
         Billboard_Argument'Address, Modulate_Argument'Address], System.Null_Address);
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
      Runtime.Call (Add_Mesh_Bind, "EditorNode3DGizmo", "add_mesh", 1579955111,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Value_Argument'Address, Material_Value_Argument'Address,
         Transform_Argument'Address, Skeleton_Argument'Address], System.Null_Address);
   end Add_Mesh;

   procedure Add_Mesh
     (Self       : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Transform  : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0))) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
      Material_Value_Argument : aliased constant System.Address := System.Null_Address;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Skeleton_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Add_Mesh_Bind, "EditorNode3DGizmo", "add_mesh", 1579955111,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Value_Argument'Address, Material_Value_Argument'Address,
         Transform_Argument'Address, Skeleton_Argument'Address], System.Null_Address);
   end Add_Mesh;

   Add_Collision_Segments_Bind : Runtime.Method_Cache;

   procedure Add_Collision_Segments
     (Self     : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Segments : Godot.PackedVector3Array) is
   begin
      Runtime.Call (Add_Collision_Segments_Bind, "EditorNode3DGizmo", "add_collision_segments", 334873810,
         Runtime.Not_Null (Godot.Handle (Self)), [Segments.Value.Native'Address], System.Null_Address);
   end Add_Collision_Segments;

   Add_Collision_Triangles_Bind : Runtime.Method_Cache;

   procedure Add_Collision_Triangles
     (Self      : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Triangles : Godot.TriangleMesh.TriangleMesh'Class) is
      Triangles_Argument : aliased constant System.Address := Godot.Handle (Triangles);
   begin
      Runtime.Call (Add_Collision_Triangles_Bind, "EditorNode3DGizmo", "add_collision_triangles", 54901064,
         Runtime.Not_Null (Godot.Handle (Self)), [Triangles_Argument'Address], System.Null_Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Value_Argument'Address, Default_Scale_Argument'Address,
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
      Runtime.Call (Add_Handles_Bind, "EditorNode3DGizmo", "add_handles", 2254560097,
         Runtime.Not_Null (Godot.Handle (Self)), [Handles.Value.Native'Address, Material_Value_Argument'Address,
         Ids.Value.Native'Address, Billboard_Argument'Address, Secondary_Argument'Address], System.Null_Address);
   end Add_Handles;

   Set_Node_3d_Bind : Runtime.Method_Cache;

   procedure Set_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Set_Node_3d_Bind, "EditorNode3DGizmo", "set_node_3d", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], System.Null_Address);
   end Set_Node_3d;

   Get_Node_3d_Bind : Runtime.Method_Cache;

   function Get_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.Node3D.Node3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_3d_Bind, "EditorNode3DGizmo", "get_node_3d", 151077316,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node3D.Node3D'Class (Runtime.Wrap (Result, Godot.Node3D.Node3D'Tag, Owned => False));
   end Get_Node_3d;

   Get_Plugin_Bind : Runtime.Method_Cache;

   function Get_Plugin
     (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo)
     return Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Plugin_Bind, "EditorNode3DGizmo", "get_plugin", 4250544552,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class (Runtime.Wrap (Result,
         Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Tag, Owned => True));
   end Get_Plugin;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) is
   begin
      Runtime.Call (Clear_Bind, "EditorNode3DGizmo", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Set_Hidden_Bind : Runtime.Method_Cache;

   procedure Set_Hidden (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Hidden : Boolean) is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Hidden_Bind, "EditorNode3DGizmo", "set_hidden", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Hidden_Argument'Address], System.Null_Address);
   end Set_Hidden;

   Is_Subgizmo_Selected_Bind : Runtime.Method_Cache;

   function Is_Subgizmo_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Id : Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Subgizmo_Selected_Bind, "EditorNode3DGizmo", "is_subgizmo_selected", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Subgizmo_Selected;

   Get_Subgizmo_Selection_Bind : Runtime.Method_Cache;

   function Get_Subgizmo_Selection (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Subgizmo_Selection_Bind, "EditorNode3DGizmo", "get_subgizmo_selection", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Subgizmo_Selection;

   Is_Selected_Bind : Runtime.Method_Cache;

   function Is_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selected_Bind, "EditorNode3DGizmo", "is_selected", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Selected;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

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
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorNode3DGizmo", Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.EditorNode3DGizmo;
