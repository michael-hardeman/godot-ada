--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.Material;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Mesh;
with Godot.Virtuals.PrimitiveMesh;
with Godot.Virtuals.Resource;

package body Godot.TubeTrailMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TubeTrailMesh.TubeTrailMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TubeTrailMesh'Class is
   begin
      return TubeTrailMesh'Class (Runtime.Construct_Object ("TubeTrailMesh", TubeTrailMesh'Tag, Counted => True));
   end Create;

   Set_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Radius_Bind, "TubeTrailMesh", "set_radius", 373806689, Godot.Handle (Self),
         [Radius_Argument'Address], System.Null_Address);
   end Set_Radius;

   Get_Radius_Bind : Runtime.Method_Cache;

   function Get_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Radius_Bind, "TubeTrailMesh", "get_radius", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Radius;

   Set_Radial_Steps_Bind : Runtime.Method_Cache;

   procedure Set_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radial_Steps : Integer) is
      Radial_Steps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Radial_Steps);
   begin
      Runtime.Call (Set_Radial_Steps_Bind, "TubeTrailMesh", "set_radial_steps", 1286410249, Godot.Handle (Self),
         [Radial_Steps_Argument'Address], System.Null_Address);
   end Set_Radial_Steps;

   Get_Radial_Steps_Bind : Runtime.Method_Cache;

   function Get_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Radial_Steps_Bind, "TubeTrailMesh", "get_radial_steps", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Radial_Steps;

   Set_Sections_Bind : Runtime.Method_Cache;

   procedure Set_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh; Sections : Integer) is
      Sections_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sections);
   begin
      Runtime.Call (Set_Sections_Bind, "TubeTrailMesh", "set_sections", 1286410249, Godot.Handle (Self),
         [Sections_Argument'Address], System.Null_Address);
   end Set_Sections;

   Get_Sections_Bind : Runtime.Method_Cache;

   function Get_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sections_Bind, "TubeTrailMesh", "get_sections", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sections;

   Set_Section_Length_Bind : Runtime.Method_Cache;

   procedure Set_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Length : Float) is
      Section_Length_Argument : aliased constant Long_Float := Long_Float (Section_Length);
   begin
      Runtime.Call (Set_Section_Length_Bind, "TubeTrailMesh", "set_section_length", 373806689, Godot.Handle (Self),
         [Section_Length_Argument'Address], System.Null_Address);
   end Set_Section_Length;

   Get_Section_Length_Bind : Runtime.Method_Cache;

   function Get_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Section_Length_Bind, "TubeTrailMesh", "get_section_length", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Section_Length;

   Set_Section_Rings_Bind : Runtime.Method_Cache;

   procedure Set_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Rings : Integer) is
      Section_Rings_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Section_Rings);
   begin
      Runtime.Call (Set_Section_Rings_Bind, "TubeTrailMesh", "set_section_rings", 1286410249, Godot.Handle (Self),
         [Section_Rings_Argument'Address], System.Null_Address);
   end Set_Section_Rings;

   Get_Section_Rings_Bind : Runtime.Method_Cache;

   function Get_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Section_Rings_Bind, "TubeTrailMesh", "get_section_rings", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Section_Rings;

   Set_Cap_Top_Bind : Runtime.Method_Cache;

   procedure Set_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Top : Boolean) is
      Cap_Top_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cap_Top);
   begin
      Runtime.Call (Set_Cap_Top_Bind, "TubeTrailMesh", "set_cap_top", 2586408642, Godot.Handle (Self),
         [Cap_Top_Argument'Address], System.Null_Address);
   end Set_Cap_Top;

   Is_Cap_Top_Bind : Runtime.Method_Cache;

   function Is_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Cap_Top_Bind, "TubeTrailMesh", "is_cap_top", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Cap_Top;

   Set_Cap_Bottom_Bind : Runtime.Method_Cache;

   procedure Set_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Bottom : Boolean) is
      Cap_Bottom_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Cap_Bottom);
   begin
      Runtime.Call (Set_Cap_Bottom_Bind, "TubeTrailMesh", "set_cap_bottom", 2586408642, Godot.Handle (Self),
         [Cap_Bottom_Argument'Address], System.Null_Address);
   end Set_Cap_Bottom;

   Is_Cap_Bottom_Bind : Runtime.Method_Cache;

   function Is_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Cap_Bottom_Bind, "TubeTrailMesh", "is_cap_bottom", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Cap_Bottom;

   Set_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh; Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Curve_Bind, "TubeTrailMesh", "set_curve", 270443179, Godot.Handle (Self),
         [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Curve;

   Get_Curve_Bind : Runtime.Method_Cache;

   function Get_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Curve_Bind, "TubeTrailMesh", "get_curve", 2460114913, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Counted => True, Owned => True));
   end Get_Curve;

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
      Create_Mesh_Array_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Create_Mesh_Array;
      procedure Create_Mesh_Array_Thunk
        is new Godot.Virtuals.PrimitiveMesh.Create_Mesh_Array
          (Extended, Create_Mesh_Array_Callback);
      Get_Surface_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Surface_Count;
      procedure Get_Surface_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Surface_Count
          (Extended, Get_Surface_Count_Callback);
      Surface_Get_Array_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Len;
      procedure Surface_Get_Array_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Len
          (Extended, Surface_Get_Array_Len_Callback);
      Surface_Get_Array_Index_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Index_Len;
      procedure Surface_Get_Array_Index_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Index_Len
          (Extended, Surface_Get_Array_Index_Len_Callback);
      Surface_Get_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Arrays;
      procedure Surface_Get_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Arrays
          (Extended, Surface_Get_Arrays_Callback);
      Surface_Get_Blend_Shape_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Blend_Shape_Arrays;
      procedure Surface_Get_Blend_Shape_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Blend_Shape_Arrays
          (Extended, Surface_Get_Blend_Shape_Arrays_Callback);
      Surface_Get_Lods_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := Surface_Get_Lods;
      procedure Surface_Get_Lods_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Lods
          (Extended, Surface_Get_Lods_Callback);
      Surface_Get_Format_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Format;
      procedure Surface_Get_Format_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Format
          (Extended, Surface_Get_Format_Callback);
      Surface_Get_Primitive_Type_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Primitive_Type;
      procedure Surface_Get_Primitive_Type_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Primitive_Type
          (Extended, Surface_Get_Primitive_Type_Callback);
      Surface_Set_Material_Callback :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := Surface_Set_Material;
      procedure Surface_Set_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Set_Material
          (Extended, Surface_Set_Material_Callback);
      Surface_Get_Material_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := Surface_Get_Material;
      procedure Surface_Get_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Material
          (Extended, Surface_Get_Material_Callback);
      Get_Blend_Shape_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Blend_Shape_Count;
      procedure Get_Blend_Shape_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Count
          (Extended, Get_Blend_Shape_Count_Callback);
      Get_Blend_Shape_Name_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := Get_Blend_Shape_Name;
      procedure Get_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Name
          (Extended, Get_Blend_Shape_Name_Callback);
      Set_Blend_Shape_Name_Callback :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := Set_Blend_Shape_Name;
      procedure Set_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Set_Blend_Shape_Name
          (Extended, Set_Blend_Shape_Name_Callback);
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.Mesh.Get_Aabb
          (Extended, Get_Aabb_Callback);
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
         Class := Registry.New_Class (Name, "TubeTrailMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Create_Mesh_Array /= null then
            Registry.Add_Virtual (Class, "_create_mesh_array", Create_Mesh_Array_Thunk'Unrestricted_Access);
         end if;
         if Get_Surface_Count /= null then
            Registry.Add_Virtual (Class, "_get_surface_count", Get_Surface_Count_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_len", Surface_Get_Array_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Index_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_index_len",
              Surface_Get_Array_Index_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_arrays", Surface_Get_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Blend_Shape_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_blend_shape_arrays",
              Surface_Get_Blend_Shape_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Lods /= null then
            Registry.Add_Virtual (Class, "_surface_get_lods", Surface_Get_Lods_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Format /= null then
            Registry.Add_Virtual (Class, "_surface_get_format", Surface_Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Primitive_Type /= null then
            Registry.Add_Virtual (Class, "_surface_get_primitive_type",
              Surface_Get_Primitive_Type_Thunk'Unrestricted_Access);
         end if;
         if Surface_Set_Material /= null then
            Registry.Add_Virtual (Class, "_surface_set_material", Surface_Set_Material_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Material /= null then
            Registry.Add_Virtual (Class, "_surface_get_material", Surface_Get_Material_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Count /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_count", Get_Blend_Shape_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_name", Get_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Set_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_set_blend_shape_name", Set_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TubeTrailMesh", Godot.TubeTrailMesh.TubeTrailMesh'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TubeTrailMesh;
