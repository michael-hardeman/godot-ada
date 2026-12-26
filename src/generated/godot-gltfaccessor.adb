--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFAccessor is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFAccessor.GLTFAccessor do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFAccessor'Class is
   begin
      return GLTFAccessor'Class (Runtime.Construct_Object ("GLTFAccessor", GLTFAccessor'Tag));
   end Create;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFAccessor.GLTFAccessor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFAccessor", "from_dictionary", 3495091019, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFAccessor.GLTFAccessor'Class (Runtime.Wrap (Result, Godot.GLTFAccessor.GLTFAccessor'Tag,
         Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFAccessor", "to_dictionary", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Buffer_View_Bind : Runtime.Method_Cache;

   function Get_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Buffer_View_Bind, "GLTFAccessor", "get_buffer_view", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Buffer_View;

   Set_Buffer_View_Bind : Runtime.Method_Cache;

   procedure Set_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor; Buffer_View : Integer) is
      Buffer_View_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_View);
   begin
      Runtime.Call (Set_Buffer_View_Bind, "GLTFAccessor", "set_buffer_view", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_View_Argument'Address], System.Null_Address);
   end Set_Buffer_View;

   Get_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Offset_Bind, "GLTFAccessor", "get_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Offset;

   Set_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor; Byte_Offset : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
   begin
      Runtime.Call (Set_Byte_Offset_Bind, "GLTFAccessor", "set_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Byte_Offset;

   Get_Component_Type_Bind : Runtime.Method_Cache;

   function Get_Component_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Component_Type_Bind, "GLTFAccessor", "get_component_type", 852227802,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFComponentType'Enum_Val (Result);
   end Get_Component_Type;

   Set_Component_Type_Bind : Runtime.Method_Cache;

   procedure Set_Component_Type
     (Self           : Godot.GLTFAccessor.GLTFAccessor;
      Component_Type : Godot.GLTFAccessor.GLTFComponentType) is
      Component_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFAccessor.GLTFComponentType'Enum_Rep (Component_Type);
   begin
      Runtime.Call (Set_Component_Type_Bind, "GLTFAccessor", "set_component_type", 1780020221,
         Runtime.Not_Null (Godot.Handle (Self)), [Component_Type_Argument'Address], System.Null_Address);
   end Set_Component_Type;

   Get_Normalized_Bind : Runtime.Method_Cache;

   function Get_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Normalized_Bind, "GLTFAccessor", "get_normalized", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Normalized;

   Set_Normalized_Bind : Runtime.Method_Cache;

   procedure Set_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor; Normalized : Boolean) is
      Normalized_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalized);
   begin
      Runtime.Call (Set_Normalized_Bind, "GLTFAccessor", "set_normalized", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Normalized_Argument'Address], System.Null_Address);
   end Set_Normalized;

   Get_Count_Bind : Runtime.Method_Cache;

   function Get_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Count_Bind, "GLTFAccessor", "get_count", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Count;

   Set_Count_Bind : Runtime.Method_Cache;

   procedure Set_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Count : Long_Long_Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Count_Bind, "GLTFAccessor", "set_count", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Count_Argument'Address], System.Null_Address);
   end Set_Count;

   Get_Accessor_Type_Bind : Runtime.Method_Cache;

   function Get_Accessor_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFAccessorType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Accessor_Type_Bind, "GLTFAccessor", "get_accessor_type", 1998183368,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFAccessorType'Enum_Val (Result);
   end Get_Accessor_Type;

   Set_Accessor_Type_Bind : Runtime.Method_Cache;

   procedure Set_Accessor_Type
     (Self          : Godot.GLTFAccessor.GLTFAccessor;
      Accessor_Type : Godot.GLTFAccessor.GLTFAccessorType) is
      Accessor_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFAccessor.GLTFAccessorType'Enum_Rep (Accessor_Type);
   begin
      Runtime.Call (Set_Accessor_Type_Bind, "GLTFAccessor", "set_accessor_type", 2347728198,
         Runtime.Not_Null (Godot.Handle (Self)), [Accessor_Type_Argument'Address], System.Null_Address);
   end Set_Accessor_Type;

   Get_Type_Bind : Runtime.Method_Cache;

   function Get_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Type_Bind, "GLTFAccessor", "get_type", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Type;

   Set_Type_Bind : Runtime.Method_Cache;

   procedure Set_Type (Self : Godot.GLTFAccessor.GLTFAccessor; Type_Value : Integer) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
   begin
      Runtime.Call (Set_Type_Bind, "GLTFAccessor", "set_type", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Type_Value_Argument'Address], System.Null_Address);
   end Set_Type;

   Get_Min_Bind : Runtime.Method_Cache;

   function Get_Min (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array is
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call (Get_Min_Bind, "GLTFAccessor", "get_min", 547233126, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Min;

   Set_Min_Bind : Runtime.Method_Cache;

   procedure Set_Min (Self : Godot.GLTFAccessor.GLTFAccessor; Min : Godot.PackedFloat64Array) is
   begin
      Runtime.Call (Set_Min_Bind, "GLTFAccessor", "set_min", 2576592201, Runtime.Not_Null (Godot.Handle (Self)),
         [Min.Value.Native'Address], System.Null_Address);
   end Set_Min;

   Get_Max_Bind : Runtime.Method_Cache;

   function Get_Max (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array is
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call (Get_Max_Bind, "GLTFAccessor", "get_max", 547233126, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Max;

   Set_Max_Bind : Runtime.Method_Cache;

   procedure Set_Max (Self : Godot.GLTFAccessor.GLTFAccessor; Max : Godot.PackedFloat64Array) is
   begin
      Runtime.Call (Set_Max_Bind, "GLTFAccessor", "set_max", 2576592201, Runtime.Not_Null (Godot.Handle (Self)),
         [Max.Value.Native'Address], System.Null_Address);
   end Set_Max;

   Get_Sparse_Count_Bind : Runtime.Method_Cache;

   function Get_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Count_Bind, "GLTFAccessor", "get_sparse_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Sparse_Count;

   Set_Sparse_Count_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Sparse_Count : Long_Long_Integer) is
      Sparse_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sparse_Count);
   begin
      Runtime.Call (Set_Sparse_Count_Bind, "GLTFAccessor", "set_sparse_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Count_Argument'Address], System.Null_Address);
   end Set_Sparse_Count;

   Get_Sparse_Indices_Buffer_View_Bind : Runtime.Method_Cache;

   function Get_Sparse_Indices_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Indices_Buffer_View_Bind, "GLTFAccessor", "get_sparse_indices_buffer_view", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sparse_Indices_Buffer_View;

   Set_Sparse_Indices_Buffer_View_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Indices_Buffer_View
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Buffer_View : Integer) is
      Sparse_Indices_Buffer_View_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Indices_Buffer_View);
   begin
      Runtime.Call (Set_Sparse_Indices_Buffer_View_Bind, "GLTFAccessor", "set_sparse_indices_buffer_view", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Indices_Buffer_View_Argument'Address], System.Null_Address);
   end Set_Sparse_Indices_Buffer_View;

   Get_Sparse_Indices_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Sparse_Indices_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Indices_Byte_Offset_Bind, "GLTFAccessor", "get_sparse_indices_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Sparse_Indices_Byte_Offset;

   Set_Sparse_Indices_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Indices_Byte_Offset
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Byte_Offset : Long_Long_Integer) is
      Sparse_Indices_Byte_Offset_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Indices_Byte_Offset);
   begin
      Runtime.Call (Set_Sparse_Indices_Byte_Offset_Bind, "GLTFAccessor", "set_sparse_indices_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Indices_Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Sparse_Indices_Byte_Offset;

   Get_Sparse_Indices_Component_Type_Bind : Runtime.Method_Cache;

   function Get_Sparse_Indices_Component_Type
     (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Indices_Component_Type_Bind, "GLTFAccessor", "get_sparse_indices_component_type",
         852227802, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFComponentType'Enum_Val (Result);
   end Get_Sparse_Indices_Component_Type;

   Set_Sparse_Indices_Component_Type_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Indices_Component_Type
     (Self                          : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Component_Type : Godot.GLTFAccessor.GLTFComponentType) is
      Sparse_Indices_Component_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFAccessor.GLTFComponentType'Enum_Rep (Sparse_Indices_Component_Type);
   begin
      Runtime.Call (Set_Sparse_Indices_Component_Type_Bind, "GLTFAccessor", "set_sparse_indices_component_type",
         1780020221, Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Indices_Component_Type_Argument'Address],
         System.Null_Address);
   end Set_Sparse_Indices_Component_Type;

   Get_Sparse_Values_Buffer_View_Bind : Runtime.Method_Cache;

   function Get_Sparse_Values_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Values_Buffer_View_Bind, "GLTFAccessor", "get_sparse_values_buffer_view", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sparse_Values_Buffer_View;

   Set_Sparse_Values_Buffer_View_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Values_Buffer_View
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Buffer_View : Integer) is
      Sparse_Values_Buffer_View_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Values_Buffer_View);
   begin
      Runtime.Call (Set_Sparse_Values_Buffer_View_Bind, "GLTFAccessor", "set_sparse_values_buffer_view", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Values_Buffer_View_Argument'Address], System.Null_Address);
   end Set_Sparse_Values_Buffer_View;

   Get_Sparse_Values_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Sparse_Values_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sparse_Values_Byte_Offset_Bind, "GLTFAccessor", "get_sparse_values_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Sparse_Values_Byte_Offset;

   Set_Sparse_Values_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Sparse_Values_Byte_Offset
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Byte_Offset : Long_Long_Integer) is
      Sparse_Values_Byte_Offset_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Sparse_Values_Byte_Offset);
   begin
      Runtime.Call (Set_Sparse_Values_Byte_Offset_Bind, "GLTFAccessor", "set_sparse_values_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sparse_Values_Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Sparse_Values_Byte_Offset;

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
      Runtime.Register_Class ("GLTFAccessor", Godot.GLTFAccessor.GLTFAccessor'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFAccessor;
