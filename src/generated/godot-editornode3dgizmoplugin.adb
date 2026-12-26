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
         Shared.Start_Class;
         if Has_Gizmo /= null then
            Shared.Add_Virtual ("_has_gizmo", Has_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Create_Gizmo /= null then
            Shared.Add_Virtual ("_create_gizmo", Create_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Get_Gizmo_Name /= null then
            Shared.Add_Virtual ("_get_gizmo_name", Get_Gizmo_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Priority /= null then
            Shared.Add_Virtual ("_get_priority", Get_Priority_Thunk'Unrestricted_Access);
         end if;
         if Can_Be_Hidden /= null then
            Shared.Add_Virtual ("_can_be_hidden", Can_Be_Hidden_Thunk'Unrestricted_Access);
         end if;
         if Is_Selectable_When_Hidden /= null then
            Shared.Add_Virtual ("_is_selectable_when_hidden", Is_Selectable_When_Hidden_Thunk'Unrestricted_Access);
         end if;
         if Can_Commit_Handle_On_Click /= null then
            Shared.Add_Virtual ("_can_commit_handle_on_click", Can_Commit_Handle_On_Click_Thunk'Unrestricted_Access);
         end if;
         if Redraw /= null then
            Shared.Add_Virtual ("_redraw", Redraw_Thunk'Unrestricted_Access);
         end if;
         if Get_Handle_Name /= null then
            Shared.Add_Virtual ("_get_handle_name", Get_Handle_Name_Thunk'Unrestricted_Access);
         end if;
         if Is_Handle_Highlighted /= null then
            Shared.Add_Virtual ("_is_handle_highlighted", Is_Handle_Highlighted_Thunk'Unrestricted_Access);
         end if;
         if Get_Handle_Value /= null then
            Shared.Add_Virtual ("_get_handle_value", Get_Handle_Value_Thunk'Unrestricted_Access);
         end if;
         if Begin_Handle_Action /= null then
            Shared.Add_Virtual ("_begin_handle_action", Begin_Handle_Action_Thunk'Unrestricted_Access);
         end if;
         if Set_Handle /= null then
            Shared.Add_Virtual ("_set_handle", Set_Handle_Thunk'Unrestricted_Access);
         end if;
         if Commit_Handle /= null then
            Shared.Add_Virtual ("_commit_handle", Commit_Handle_Thunk'Unrestricted_Access);
         end if;
         if Subgizmos_Intersect_Ray /= null then
            Shared.Add_Virtual ("_subgizmos_intersect_ray", Subgizmos_Intersect_Ray_Thunk'Unrestricted_Access);
         end if;
         if Subgizmos_Intersect_Frustum /= null then
            Shared.Add_Virtual ("_subgizmos_intersect_frustum", Subgizmos_Intersect_Frustum_Thunk'Unrestricted_Access);
         end if;
         if Get_Subgizmo_Transform /= null then
            Shared.Add_Virtual ("_get_subgizmo_transform", Get_Subgizmo_Transform_Thunk'Unrestricted_Access);
         end if;
         if Set_Subgizmo_Transform /= null then
            Shared.Add_Virtual ("_set_subgizmo_transform", Set_Subgizmo_Transform_Thunk'Unrestricted_Access);
         end if;
         if Commit_Subgizmos /= null then
            Shared.Add_Virtual ("_commit_subgizmos", Commit_Subgizmos_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorNode3DGizmoPlugin", Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorNode3DGizmoPlugin;
