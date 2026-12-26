--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.EditorNode3DGizmo;
with Godot.Node3D;
with Godot.Runtime;
with Godot.StandardMaterial3D;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorNode3DGizmoPlugin;
with Godot.Virtuals.Resource;

package body Godot.EditorNode3DGizmoPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorNode3DGizmoPlugin'Class is
   begin
      return EditorNode3DGizmoPlugin'Class (Runtime.Construct_Object ("EditorNode3DGizmoPlugin",
        EditorNode3DGizmoPlugin'Tag));
   end Create;

   Create_Material_Bind : Runtime.Method_Cache;

   procedure Create_Material
     (Self             : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name             : Godot.GString;
      Color_Value      : Godot.Color;
      Billboard        : Boolean := False;
      On_Top           : Boolean := False;
      Use_Vertex_Color : Boolean := False) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Billboard_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Billboard);
      On_Top_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (On_Top);
      Use_Vertex_Color_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Vertex_Color);
   begin
      Runtime.Call (Create_Material_Bind, "EditorNode3DGizmoPlugin", "create_material", 3486012546,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Color_Value_Argument'Address,
         Billboard_Argument'Address, On_Top_Argument'Address, Use_Vertex_Color_Argument'Address], System.Null_Address);
   end Create_Material;

   Create_Icon_Material_Bind : Runtime.Method_Cache;

   procedure Create_Icon_Material
     (Self        : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name        : Godot.GString;
      Texture     : Godot.Texture2D.Texture2D'Class;
      On_Top      : Boolean := False;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      On_Top_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (On_Top);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Create_Icon_Material_Bind, "EditorNode3DGizmoPlugin", "create_icon_material", 3804976916,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Texture_Argument'Address,
         On_Top_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Create_Icon_Material;

   Create_Handle_Material_Bind : Runtime.Method_Cache;

   procedure Create_Handle_Material
     (Self      : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name      : Godot.GString;
      Billboard : Boolean := False;
      Texture   : Godot.Texture2D.Texture2D'Class) is
      Billboard_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Billboard);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Create_Handle_Material_Bind, "EditorNode3DGizmoPlugin", "create_handle_material", 2486475223,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Billboard_Argument'Address,
         Texture_Argument'Address], System.Null_Address);
   end Create_Handle_Material;

   procedure Create_Handle_Material
     (Self      : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name      : Godot.GString;
      Billboard : Boolean := False) is
      Billboard_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Billboard);
      Texture_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Handle_Material_Bind, "EditorNode3DGizmoPlugin", "create_handle_material", 2486475223,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Billboard_Argument'Address,
         Texture_Argument'Address], System.Null_Address);
   end Create_Handle_Material;

   Add_Material_Bind : Runtime.Method_Cache;

   procedure Add_Material
     (Self     : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name     : Godot.GString;
      Material : Godot.StandardMaterial3D.StandardMaterial3D'Class) is
      Material_Argument : aliased constant System.Address := Godot.Handle (Material);
   begin
      Runtime.Call (Add_Material_Bind, "EditorNode3DGizmoPlugin", "add_material", 1374068695,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Material_Argument'Address],
         System.Null_Address);
   end Add_Material;

   Get_Material_Bind : Runtime.Method_Cache;

   function Get_Material
     (Self  : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name  : Godot.GString;
      Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class)
     return Godot.StandardMaterial3D.StandardMaterial3D'Class is
      Gizmo_Argument : aliased constant System.Address := Godot.Handle (Gizmo);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "EditorNode3DGizmoPlugin", "get_material", 974464017,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Gizmo_Argument'Address], Result'Address);
      return Godot.StandardMaterial3D.StandardMaterial3D'Class (Runtime.Wrap (Result,
         Godot.StandardMaterial3D.StandardMaterial3D'Tag, Owned => True));
   end Get_Material;

   function Get_Material
     (Self : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name : Godot.GString) return Godot.StandardMaterial3D.StandardMaterial3D'Class is
      Gizmo_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "EditorNode3DGizmoPlugin", "get_material", 974464017,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Gizmo_Argument'Address], Result'Address);
      return Godot.StandardMaterial3D.StandardMaterial3D'Class (Runtime.Wrap (Result,
         Godot.StandardMaterial3D.StandardMaterial3D'Tag, Owned => True));
   end Get_Material;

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
      Has_Gizmo_Callback :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Boolean := Has_Gizmo;
      procedure Has_Gizmo_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Has_Gizmo
          (Extended, Has_Gizmo_Callback);
      Create_Gizmo_Callback :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class := Create_Gizmo;
      procedure Create_Gizmo_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Create_Gizmo
          (Extended, Create_Gizmo_Callback);
      Get_Gizmo_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Gizmo_Name;
      procedure Get_Gizmo_Name_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Get_Gizmo_Name
          (Extended, Get_Gizmo_Name_Callback);
      Get_Priority_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Priority;
      procedure Get_Priority_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Get_Priority
          (Extended, Get_Priority_Callback);
      Can_Be_Hidden_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Be_Hidden;
      procedure Can_Be_Hidden_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Can_Be_Hidden
          (Extended, Can_Be_Hidden_Callback);
      Is_Selectable_When_Hidden_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Selectable_When_Hidden;
      procedure Is_Selectable_When_Hidden_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Is_Selectable_When_Hidden
          (Extended, Is_Selectable_When_Hidden_Callback);
      Can_Commit_Handle_On_Click_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Commit_Handle_On_Click;
      procedure Can_Commit_Handle_On_Click_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Can_Commit_Handle_On_Click
          (Extended, Can_Commit_Handle_On_Click_Callback);
      Redraw_Callback :
        access procedure
          (Self  : in out Extended;
           Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class) := Redraw;
      procedure Redraw_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Redraw
          (Extended, Redraw_Callback);
      Get_Handle_Name_Callback :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.GString := Get_Handle_Name;
      procedure Get_Handle_Name_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Get_Handle_Name
          (Extended, Get_Handle_Name_Callback);
      Is_Handle_Highlighted_Callback :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Boolean := Is_Handle_Highlighted;
      procedure Is_Handle_Highlighted_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Is_Handle_Highlighted
          (Extended, Is_Handle_Highlighted_Callback);
      Get_Handle_Value_Callback :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.Variant := Get_Handle_Value;
      procedure Get_Handle_Value_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Get_Handle_Value
          (Extended, Get_Handle_Value_Callback);
      Begin_Handle_Action_Callback :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean) := Begin_Handle_Action;
      procedure Begin_Handle_Action_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Begin_Handle_Action
          (Extended, Begin_Handle_Action_Callback);
      Set_Handle_Callback :
        access procedure
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id  : Integer;
           Secondary  : Boolean;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2) := Set_Handle;
      procedure Set_Handle_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Set_Handle
          (Extended, Set_Handle_Callback);
      Commit_Handle_Callback :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean) := Commit_Handle;
      procedure Commit_Handle_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Commit_Handle
          (Extended, Commit_Handle_Callback);
      Subgizmos_Intersect_Ray_Callback :
        access function
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2)
          return Integer := Subgizmos_Intersect_Ray;
      procedure Subgizmos_Intersect_Ray_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Subgizmos_Intersect_Ray
          (Extended, Subgizmos_Intersect_Ray_Callback);
      Subgizmos_Intersect_Frustum_Callback :
        access function
          (Self           : in out Extended;
           Gizmo          : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Frustum_Planes : Godot.GArray)
          return Godot.PackedInt32Array := Subgizmos_Intersect_Frustum;
      procedure Subgizmos_Intersect_Frustum_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Subgizmos_Intersect_Frustum
          (Extended, Subgizmos_Intersect_Frustum_Callback);
      Get_Subgizmo_Transform_Callback :
        access function
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer)
          return Godot.Transform3D := Get_Subgizmo_Transform;
      procedure Get_Subgizmo_Transform_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Get_Subgizmo_Transform
          (Extended, Get_Subgizmo_Transform_Callback);
      Set_Subgizmo_Transform_Callback :
        access procedure
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer;
           Transform   : Godot.Transform3D) := Set_Subgizmo_Transform;
      procedure Set_Subgizmo_Transform_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Set_Subgizmo_Transform
          (Extended, Set_Subgizmo_Transform_Callback);
      Commit_Subgizmos_Callback :
        access procedure
          (Self     : in out Extended;
           Gizmo    : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean) := Commit_Subgizmos;
      procedure Commit_Subgizmos_Thunk
        is new Godot.Virtuals.EditorNode3DGizmoPlugin.Commit_Subgizmos
          (Extended, Commit_Subgizmos_Callback);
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
         Class := Registry.New_Class (Name, "EditorNode3DGizmoPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Has_Gizmo /= null then
            Registry.Add_Virtual (Class, "_has_gizmo", Has_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Create_Gizmo /= null then
            Registry.Add_Virtual (Class, "_create_gizmo", Create_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Get_Gizmo_Name /= null then
            Registry.Add_Virtual (Class, "_get_gizmo_name", Get_Gizmo_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Priority /= null then
            Registry.Add_Virtual (Class, "_get_priority", Get_Priority_Thunk'Unrestricted_Access);
         end if;
         if Can_Be_Hidden /= null then
            Registry.Add_Virtual (Class, "_can_be_hidden", Can_Be_Hidden_Thunk'Unrestricted_Access);
         end if;
         if Is_Selectable_When_Hidden /= null then
            Registry.Add_Virtual (Class, "_is_selectable_when_hidden",
              Is_Selectable_When_Hidden_Thunk'Unrestricted_Access);
         end if;
         if Can_Commit_Handle_On_Click /= null then
            Registry.Add_Virtual (Class, "_can_commit_handle_on_click",
              Can_Commit_Handle_On_Click_Thunk'Unrestricted_Access);
         end if;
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
         if Get_Subgizmo_Transform /= null then
            Registry.Add_Virtual (Class, "_get_subgizmo_transform", Get_Subgizmo_Transform_Thunk'Unrestricted_Access);
         end if;
         if Set_Subgizmo_Transform /= null then
            Registry.Add_Virtual (Class, "_set_subgizmo_transform", Set_Subgizmo_Transform_Thunk'Unrestricted_Access);
         end if;
         if Commit_Subgizmos /= null then
            Registry.Add_Virtual (Class, "_commit_subgizmos", Commit_Subgizmos_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("EditorNode3DGizmoPlugin", Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorNode3DGizmoPlugin;
