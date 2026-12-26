--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ArrayMesh;
with Godot.Material;
with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.ImporterMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ImporterMesh.ImporterMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ImporterMesh'Class is
   begin
      return ImporterMesh'Class (Runtime.Construct_Object ("ImporterMesh", ImporterMesh'Tag));
   end Create;

   Merge_Importer_Meshes_Bind : Runtime.Method_Cache;

   function Merge_Importer_Meshes
     (Importer_Meshes      : Godot.GArray;
      Relative_Transforms  : Godot.GArray;
      Deduplicate_Surfaces : Boolean := True) return Godot.ImporterMesh.ImporterMesh'Class is
      Deduplicate_Surfaces_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deduplicate_Surfaces);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Merge_Importer_Meshes_Bind, "ImporterMesh", "merge_importer_meshes", 1030647649,
         System.Null_Address, [Importer_Meshes.Value.Native'Address, Relative_Transforms.Value.Native'Address,
         Deduplicate_Surfaces_Argument'Address], Result'Address);
      return Godot.ImporterMesh.ImporterMesh'Class (Runtime.Wrap (Result, Godot.ImporterMesh.ImporterMesh'Tag,
         Owned => True));
   end Merge_Importer_Meshes;

   Add_Blend_Shape_Bind : Runtime.Method_Cache;

   procedure Add_Blend_Shape (Self : Godot.ImporterMesh.ImporterMesh; Name : Godot.GString) is
   begin
      Runtime.Call (Add_Blend_Shape_Bind, "ImporterMesh", "add_blend_shape", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Add_Blend_Shape;

   Get_Blend_Shape_Count_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Count (Self : Godot.ImporterMesh.ImporterMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Shape_Count_Bind, "ImporterMesh", "get_blend_shape_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Blend_Shape_Count;

   Get_Blend_Shape_Name_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Name
     (Self            : Godot.ImporterMesh.ImporterMesh;
      Blend_Shape_Idx : Integer) return Godot.GString is
      Blend_Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blend_Shape_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Blend_Shape_Name_Bind, "ImporterMesh", "get_blend_shape_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Shape_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Blend_Shape_Name;

   Set_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shape_Mode (Self : Godot.ImporterMesh.ImporterMesh; Mode : Godot.Mesh.BlendShapeMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.BlendShapeMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Blend_Shape_Mode_Bind, "ImporterMesh", "set_blend_shape_mode", 227983991,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Blend_Shape_Mode;

   Get_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Mode (Self : Godot.ImporterMesh.ImporterMesh) return Godot.Mesh.BlendShapeMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Shape_Mode_Bind, "ImporterMesh", "get_blend_shape_mode", 836485024,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.BlendShapeMode'Enum_Val (Result);
   end Get_Blend_Shape_Mode;

   Add_Surface_Bind : Runtime.Method_Cache;

   procedure Add_Surface
     (Self           : Godot.ImporterMesh.ImporterMesh;
      Primitive      : Godot.Mesh.PrimitiveType;
      Arrays         : Godot.GArray;
      Blend_Shapes   : Godot.GArray := Godot.Empty;
      Lods           : Godot.Dictionary := Godot.Empty;
      Material_Value : Godot.Material.Material'Class;
      Name           : Godot.GString := "";
      Flags          : Interfaces.Unsigned_64 := 0) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Flags);
   begin
      Runtime.Call (Add_Surface_Bind, "ImporterMesh", "add_surface", 1740448849,
         Runtime.Not_Null (Godot.Handle (Self)), [Primitive_Argument'Address, Arrays.Value.Native'Address,
         Blend_Shapes.Value.Native'Address, Lods.Value.Native'Address, Material_Value_Argument'Address,
         Name.Value.Native'Address, Flags_Argument'Address], System.Null_Address);
   end Add_Surface;

   procedure Add_Surface
     (Self         : Godot.ImporterMesh.ImporterMesh;
      Primitive    : Godot.Mesh.PrimitiveType;
      Arrays       : Godot.GArray;
      Blend_Shapes : Godot.GArray := Godot.Empty;
      Lods         : Godot.Dictionary := Godot.Empty;
      Name         : Godot.GString := "";
      Flags        : Interfaces.Unsigned_64 := 0) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
      Material_Value_Argument : aliased constant System.Address := System.Null_Address;
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Flags);
   begin
      Runtime.Call (Add_Surface_Bind, "ImporterMesh", "add_surface", 1740448849,
         Runtime.Not_Null (Godot.Handle (Self)), [Primitive_Argument'Address, Arrays.Value.Native'Address,
         Blend_Shapes.Value.Native'Address, Lods.Value.Native'Address, Material_Value_Argument'Address,
         Name.Value.Native'Address, Flags_Argument'Address], System.Null_Address);
   end Add_Surface;

   Get_Surface_Count_Bind : Runtime.Method_Cache;

   function Get_Surface_Count (Self : Godot.ImporterMesh.ImporterMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Count_Bind, "ImporterMesh", "get_surface_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Surface_Count;

   Get_Surface_Primitive_Type_Bind : Runtime.Method_Cache;

   function Get_Surface_Primitive_Type
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Godot.Mesh.PrimitiveType is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Primitive_Type_Bind, "ImporterMesh", "get_surface_primitive_type", 3552571330,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Godot.Mesh.PrimitiveType'Enum_Val (Result);
   end Get_Surface_Primitive_Type;

   Get_Surface_Name_Bind : Runtime.Method_Cache;

   function Get_Surface_Name (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Godot.GString is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Surface_Name_Bind, "ImporterMesh", "get_surface_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Surface_Name;

   Get_Surface_Arrays_Bind : Runtime.Method_Cache;

   function Get_Surface_Arrays (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Godot.GArray is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Surface_Arrays_Bind, "ImporterMesh", "get_surface_arrays", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Surface_Arrays;

   Get_Surface_Blend_Shape_Arrays_Bind : Runtime.Method_Cache;

   function Get_Surface_Blend_Shape_Arrays
     (Self            : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx     : Integer;
      Blend_Shape_Idx : Integer) return Godot.GArray is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Blend_Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blend_Shape_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Surface_Blend_Shape_Arrays_Bind, "ImporterMesh", "get_surface_blend_shape_arrays", 2345056839,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Blend_Shape_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Surface_Blend_Shape_Arrays;

   Get_Surface_Lod_Count_Bind : Runtime.Method_Cache;

   function Get_Surface_Lod_Count (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Integer is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Lod_Count_Bind, "ImporterMesh", "get_surface_lod_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Surface_Lod_Count;

   Get_Surface_Lod_Size_Bind : Runtime.Method_Cache;

   function Get_Surface_Lod_Size
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Lod_Idx     : Integer) return Float is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Lod_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lod_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Surface_Lod_Size_Bind, "ImporterMesh", "get_surface_lod_size", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Lod_Idx_Argument'Address],
         Result'Address);
      return Float (Result);
   end Get_Surface_Lod_Size;

   Get_Surface_Lod_Indices_Bind : Runtime.Method_Cache;

   function Get_Surface_Lod_Indices
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Lod_Idx     : Integer) return Godot.PackedInt32Array is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Lod_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lod_Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Surface_Lod_Indices_Bind, "ImporterMesh", "get_surface_lod_indices", 1265128013,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Lod_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Surface_Lod_Indices;

   Get_Surface_Material_Bind : Runtime.Method_Cache;

   function Get_Surface_Material
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Godot.Material.Material'Class is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Surface_Material_Bind, "ImporterMesh", "get_surface_material", 2897466400,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Surface_Material;

   Get_Surface_Format_Bind : Runtime.Method_Cache;

   function Get_Surface_Format
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Interfaces.Unsigned_64 is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Format_Bind, "ImporterMesh", "get_surface_format", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Surface_Format;

   Set_Surface_Name_Bind : Runtime.Method_Cache;

   procedure Set_Surface_Name
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Name        : Godot.GString) is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
   begin
      Runtime.Call (Set_Surface_Name_Bind, "ImporterMesh", "set_surface_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Surface_Name;

   Set_Surface_Material_Bind : Runtime.Method_Cache;

   procedure Set_Surface_Material
     (Self           : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx    : Integer;
      Material_Value : Godot.Material.Material'Class) is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Surface_Material_Bind, "ImporterMesh", "set_surface_material", 3671737478,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Material_Value_Argument'Address],
         System.Null_Address);
   end Set_Surface_Material;

   Generate_Lods_Bind : Runtime.Method_Cache;

   procedure Generate_Lods
     (Self                 : Godot.ImporterMesh.ImporterMesh;
      Normal_Merge_Angle   : Float;
      Normal_Split_Angle   : Float;
      Bone_Transform_Array : Godot.GArray) is
      Normal_Merge_Angle_Argument : aliased constant Long_Float := Long_Float (Normal_Merge_Angle);
      Normal_Split_Angle_Argument : aliased constant Long_Float := Long_Float (Normal_Split_Angle);
   begin
      Runtime.Call (Generate_Lods_Bind, "ImporterMesh", "generate_lods", 2491878677,
         Runtime.Not_Null (Godot.Handle (Self)), [Normal_Merge_Angle_Argument'Address,
         Normal_Split_Angle_Argument'Address, Bone_Transform_Array.Value.Native'Address], System.Null_Address);
   end Generate_Lods;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh
     (Self      : Godot.ImporterMesh.ImporterMesh;
      Base_Mesh : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class is
      Base_Mesh_Argument : aliased constant System.Address := Godot.Handle (Base_Mesh);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "ImporterMesh", "get_mesh", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Base_Mesh_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Get_Mesh;

   function Get_Mesh (Self : Godot.ImporterMesh.ImporterMesh) return Godot.ArrayMesh.ArrayMesh'Class is
      Base_Mesh_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "ImporterMesh", "get_mesh", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Base_Mesh_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Get_Mesh;

   From_Mesh_Bind : Runtime.Method_Cache;

   function From_Mesh (Mesh_Value : Godot.Mesh.Mesh'Class) return Godot.ImporterMesh.ImporterMesh'Class is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Mesh_Bind, "ImporterMesh", "from_mesh", 283226343, System.Null_Address,
         [Mesh_Value_Argument'Address], Result'Address);
      return Godot.ImporterMesh.ImporterMesh'Class (Runtime.Wrap (Result, Godot.ImporterMesh.ImporterMesh'Tag,
         Owned => True));
   end From_Mesh;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.ImporterMesh.ImporterMesh) is
   begin
      Runtime.Call (Clear_Bind, "ImporterMesh", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Set_Lightmap_Size_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Lightmap_Size_Hint (Self : Godot.ImporterMesh.ImporterMesh; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Lightmap_Size_Hint_Bind, "ImporterMesh", "set_lightmap_size_hint", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Lightmap_Size_Hint;

   Get_Lightmap_Size_Hint_Bind : Runtime.Method_Cache;

   function Get_Lightmap_Size_Hint (Self : Godot.ImporterMesh.ImporterMesh) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Lightmap_Size_Hint_Bind, "ImporterMesh", "get_lightmap_size_hint", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lightmap_Size_Hint;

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
         Class := Registry.New_Class (Name, "ImporterMesh", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ImporterMesh", Godot.ImporterMesh.ImporterMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ImporterMesh;
