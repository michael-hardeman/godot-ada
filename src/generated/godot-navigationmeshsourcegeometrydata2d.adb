--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
        NavigationMeshSourceGeometryData2D'Tag, Counted => True));
   end Create;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) is
   begin
      Runtime.Call (Clear_Bind, "NavigationMeshSourceGeometryData2D", "clear", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Has_Data_Bind : Runtime.Method_Cache;

   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Data_Bind, "NavigationMeshSourceGeometryData2D", "has_data", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Data;

   Set_Traversable_Outlines_Bind : Runtime.Method_Cache;

   procedure Set_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Set_Traversable_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "set_traversable_outlines",
         381264803, Godot.Handle (Self), [Traversable_Outlines.Value.Native'Address], System.Null_Address);
   end Set_Traversable_Outlines;

   Get_Traversable_Outlines_Bind : Runtime.Method_Cache;

   function Get_Traversable_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Traversable_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "get_traversable_outlines",
         3995934104, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Traversable_Outlines;

   Set_Obstruction_Outlines_Bind : Runtime.Method_Cache;

   procedure Set_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Set_Obstruction_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "set_obstruction_outlines",
         381264803, Godot.Handle (Self), [Obstruction_Outlines.Value.Native'Address], System.Null_Address);
   end Set_Obstruction_Outlines;

   Get_Obstruction_Outlines_Bind : Runtime.Method_Cache;

   function Get_Obstruction_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Obstruction_Outlines_Bind, "NavigationMeshSourceGeometryData2D", "get_obstruction_outlines",
         3995934104, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Obstruction_Outlines;

   Append_Traversable_Outlines_Bind : Runtime.Method_Cache;

   procedure Append_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Append_Traversable_Outlines_Bind, "NavigationMeshSourceGeometryData2D",
         "append_traversable_outlines", 381264803, Godot.Handle (Self), [Traversable_Outlines.Value.Native'Address],
         System.Null_Address);
   end Append_Traversable_Outlines;

   Append_Obstruction_Outlines_Bind : Runtime.Method_Cache;

   procedure Append_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray) is
   begin
      Runtime.Call (Append_Obstruction_Outlines_Bind, "NavigationMeshSourceGeometryData2D",
         "append_obstruction_outlines", 381264803, Godot.Handle (Self), [Obstruction_Outlines.Value.Native'Address],
         System.Null_Address);
   end Append_Obstruction_Outlines;

   Add_Traversable_Outline_Bind : Runtime.Method_Cache;

   procedure Add_Traversable_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Add_Traversable_Outline_Bind, "NavigationMeshSourceGeometryData2D", "add_traversable_outline",
         1509147220, Godot.Handle (Self), [Shape_Outline.Value.Native'Address], System.Null_Address);
   end Add_Traversable_Outline;

   Add_Obstruction_Outline_Bind : Runtime.Method_Cache;

   procedure Add_Obstruction_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Add_Obstruction_Outline_Bind, "NavigationMeshSourceGeometryData2D", "add_obstruction_outline",
         1509147220, Godot.Handle (Self), [Shape_Outline.Value.Native'Address], System.Null_Address);
   end Add_Obstruction_Outline;

   Merge_Bind : Runtime.Method_Cache;

   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D'Class) is
      Other_Geometry_Argument : aliased constant System.Address := Godot.Handle (Other_Geometry);
   begin
      Runtime.Call (Merge_Bind, "NavigationMeshSourceGeometryData2D", "merge", 742424872, Godot.Handle (Self),
         [Other_Geometry_Argument'Address], System.Null_Address);
   end Merge;

   Add_Projected_Obstruction_Bind : Runtime.Method_Cache;

   procedure Add_Projected_Obstruction
     (Self     : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Vertices : Godot.PackedVector2Array;
      Carve    : Boolean) is
      Carve_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Carve);
   begin
      Runtime.Call (Add_Projected_Obstruction_Bind, "NavigationMeshSourceGeometryData2D", "add_projected_obstruction",
         3882407395, Godot.Handle (Self), [Vertices.Value.Native'Address, Carve_Argument'Address], System.Null_Address);
   end Add_Projected_Obstruction;

   Clear_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) is
   begin
      Runtime.Call (Clear_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData2D",
         "clear_projected_obstructions", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Projected_Obstructions;

   Set_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Projected_Obstructions : Godot.GArray) is
   begin
      Runtime.Call (Set_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData2D",
         "set_projected_obstructions", 381264803, Godot.Handle (Self), [Projected_Obstructions.Value.Native'Address],
         System.Null_Address);
   end Set_Projected_Obstructions;

   Get_Projected_Obstructions_Bind : Runtime.Method_Cache;

   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData2D",
         "get_projected_obstructions", 3995934104, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Projected_Obstructions;

   Get_Bounds_Bind : Runtime.Method_Cache;

   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Bounds_Bind, "NavigationMeshSourceGeometryData2D", "get_bounds", 3248174, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds;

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
         Class := Registry.New_Class (Name, "NavigationMeshSourceGeometryData2D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("NavigationMeshSourceGeometryData2D",
        Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NavigationMeshSourceGeometryData2D;
