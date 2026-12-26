--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.NavigationMeshSourceGeometryData2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationMeshSourceGeometryData2D'Class is
   begin
      return NavigationMeshSourceGeometryData2D'Class (Runtime.Construct_Object ("NavigationMeshSourceGeometryData2D",
        NavigationMeshSourceGeometryData2D'Tag));
   end Create;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) is
   begin
      Runtime.Call (Clear_Bind, "NavigationMeshSourceGeometryData2D", "clear", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Has_Data_Bind : Runtime.Method_Cache;

   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Data_Bind, "NavigationMeshSourceGeometryData2D", "has_data", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Data;

   Set_Traversable_Outlines_Bind : Runtime.Method_Cache;

   procedure Set_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Set_Traversable_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "set_traversable_outlines",
         381264803, Runtime.Not_Null (Godot.Handle (Self)), [Traversable_Outlines.Value.Native'Address],
         System.Null_Address);
   end Set_Traversable_Outlines;

   Get_Traversable_Outlines_Bind : Runtime.Method_Cache;

   function Get_Traversable_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Traversable_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "get_traversable_outlines",
         3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Traversable_Outlines;

   Set_Obstruction_Outlines_Bind : Runtime.Method_Cache;

   procedure Set_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Set_Obstruction_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "set_obstruction_outlines",
         381264803, Runtime.Not_Null (Godot.Handle (Self)), [Obstruction_Outlines.Value.Native'Address],
         System.Null_Address);
   end Set_Obstruction_Outlines;

   Get_Obstruction_Outlines_Bind : Runtime.Method_Cache;

   function Get_Obstruction_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Obstruction_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "get_obstruction_outlines",
         3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Obstruction_Outlines;

   Append_Traversable_Outlines_Bind : Runtime.Method_Cache;

   procedure Append_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Append_Traversable_Outlines_Bind, "NavigationMeshSourceGeometryData2D",
         "append_traversable_outlines", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Traversable_Outlines.Value.Native'Address], System.Null_Address);
   end Append_Traversable_Outlines;

   Append_Obstruction_Outlines_Bind : Runtime.Method_Cache;

   procedure Append_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Append_Obstruction_Outlines_Bind, "NavigationMeshSourceGeometryData2D",
         "append_obstruction_outlines", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Obstruction_Outlines.Value.Native'Address], System.Null_Address);
   end Append_Obstruction_Outlines;

   Add_Traversable_Outline_Bind : Runtime.Method_Cache;

   procedure Add_Traversable_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Add_Traversable_Outline_Bind, "NavigationMeshSourceGeometryData2D", "add_traversable_outline",
         1509147220, Runtime.Not_Null (Godot.Handle (Self)), [Shape_Outline.Value.Native'Address], System.Null_Address);
   end Add_Traversable_Outline;

   Add_Obstruction_Outline_Bind : Runtime.Method_Cache;

   procedure Add_Obstruction_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Add_Obstruction_Outline_Bind, "NavigationMeshSourceGeometryData2D", "add_obstruction_outline",
         1509147220, Runtime.Not_Null (Godot.Handle (Self)), [Shape_Outline.Value.Native'Address], System.Null_Address);
   end Add_Obstruction_Outline;

   Merge_Bind : Runtime.Method_Cache;

   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D'Class) is
      Other_Geometry_Argument : aliased constant System.Address := Godot.Handle (Other_Geometry);
   begin
      Runtime.Call (Merge_Bind, "NavigationMeshSourceGeometryData2D", "merge", 742424872,
         Runtime.Not_Null (Godot.Handle (Self)), [Other_Geometry_Argument'Address], System.Null_Address);
   end Merge;

   Add_Projected_Obstruction_Bind : Runtime.Method_Cache;

   procedure Add_Projected_Obstruction
     (Self     : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Vertices : Godot.PackedVector2Array;
      Carve    : Boolean) is
      Carve_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Carve);
   begin
      Runtime.Call (Add_Projected_Obstruction_Bind, "NavigationMeshSourceGeometryData2D", "add_projected_obstruction",
         3882407395, Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address, Carve_Argument'Address],
         System.Null_Address);
   end Add_Projected_Obstruction;

   Clear_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) is
   begin
      Runtime.Call (Clear_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData2D",
         "clear_projected_obstructions", 3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear_Projected_Obstructions;

   Set_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Projected_Obstructions : Godot.GArray) is
   begin
      Runtime.Call (Set_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData2D",
         "set_projected_obstructions", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Projected_Obstructions.Value.Native'Address], System.Null_Address);
   end Set_Projected_Obstructions;

   Get_Projected_Obstructions_Bind : Runtime.Method_Cache;

   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData2D",
         "get_projected_obstructions", 3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Projected_Obstructions;

   Get_Bounds_Bind : Runtime.Method_Cache;

   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Bounds_Bind, "NavigationMeshSourceGeometryData2D", "get_bounds", 3248174,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds;

   package body Extension is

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
         Shared.Start_Class;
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
      Runtime.Register_Class ("NavigationMeshSourceGeometryData2D",
        Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.NavigationMeshSourceGeometryData2D;
