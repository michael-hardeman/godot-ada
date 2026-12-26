--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GLTFState;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFBufferView is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFBufferView.GLTFBufferView do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFBufferView'Class is
   begin
      return GLTFBufferView'Class (Runtime.Construct_Object ("GLTFBufferView", GLTFBufferView'Tag));
   end Create;

   Load_Buffer_View_Data_Bind : Runtime.Method_Cache;

   function Load_Buffer_View_Data
     (Self  : Godot.GLTFBufferView.GLTFBufferView;
      State : Godot.GLTFState.GLTFState'Class) return Godot.PackedByteArray is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Load_Buffer_View_Data_Bind, "GLTFBufferView", "load_buffer_view_data", 3945446907,
         Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Load_Buffer_View_Data;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFBufferView.GLTFBufferView'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFBufferView", "from_dictionary", 2594413512, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFBufferView.GLTFBufferView'Class (Runtime.Wrap (Result, Godot.GLTFBufferView.GLTFBufferView'Tag,
         Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFBufferView.GLTFBufferView) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFBufferView", "to_dictionary", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Buffer_Bind : Runtime.Method_Cache;

   function Get_Buffer (Self : Godot.GLTFBufferView.GLTFBufferView) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Buffer_Bind, "GLTFBufferView", "get_buffer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Buffer;

   Set_Buffer_Bind : Runtime.Method_Cache;

   procedure Set_Buffer (Self : Godot.GLTFBufferView.GLTFBufferView; Buffer : Integer) is
      Buffer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer);
   begin
      Runtime.Call (Set_Buffer_Bind, "GLTFBufferView", "set_buffer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Argument'Address], System.Null_Address);
   end Set_Buffer;

   Get_Byte_Offset_Bind : Runtime.Method_Cache;

   function Get_Byte_Offset (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Offset_Bind, "GLTFBufferView", "get_byte_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Offset;

   Set_Byte_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Offset (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Offset : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
   begin
      Runtime.Call (Set_Byte_Offset_Bind, "GLTFBufferView", "set_byte_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Offset_Argument'Address], System.Null_Address);
   end Set_Byte_Offset;

   Get_Byte_Length_Bind : Runtime.Method_Cache;

   function Get_Byte_Length (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Length_Bind, "GLTFBufferView", "get_byte_length", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Length;

   Set_Byte_Length_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Length (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Length : Long_Long_Integer) is
      Byte_Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Length);
   begin
      Runtime.Call (Set_Byte_Length_Bind, "GLTFBufferView", "set_byte_length", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Length_Argument'Address], System.Null_Address);
   end Set_Byte_Length;

   Get_Byte_Stride_Bind : Runtime.Method_Cache;

   function Get_Byte_Stride (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Byte_Stride_Bind, "GLTFBufferView", "get_byte_stride", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Byte_Stride;

   Set_Byte_Stride_Bind : Runtime.Method_Cache;

   procedure Set_Byte_Stride (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Stride : Long_Long_Integer) is
      Byte_Stride_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Stride);
   begin
      Runtime.Call (Set_Byte_Stride_Bind, "GLTFBufferView", "set_byte_stride", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Byte_Stride_Argument'Address], System.Null_Address);
   end Set_Byte_Stride;

   Get_Indices_Bind : Runtime.Method_Cache;

   function Get_Indices (Self : Godot.GLTFBufferView.GLTFBufferView) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Indices_Bind, "GLTFBufferView", "get_indices", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Indices;

   Set_Indices_Bind : Runtime.Method_Cache;

   procedure Set_Indices (Self : Godot.GLTFBufferView.GLTFBufferView; Indices : Boolean) is
      Indices_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Indices);
   begin
      Runtime.Call (Set_Indices_Bind, "GLTFBufferView", "set_indices", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Indices_Argument'Address], System.Null_Address);
   end Set_Indices;

   Get_Vertex_Attributes_Bind : Runtime.Method_Cache;

   function Get_Vertex_Attributes (Self : Godot.GLTFBufferView.GLTFBufferView) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Vertex_Attributes_Bind, "GLTFBufferView", "get_vertex_attributes", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Vertex_Attributes;

   Set_Vertex_Attributes_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Attributes (Self : Godot.GLTFBufferView.GLTFBufferView; Is_Attributes : Boolean) is
      Is_Attributes_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Attributes);
   begin
      Runtime.Call (Set_Vertex_Attributes_Bind, "GLTFBufferView", "set_vertex_attributes", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Is_Attributes_Argument'Address], System.Null_Address);
   end Set_Vertex_Attributes;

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
      Runtime.Register_Class ("GLTFBufferView", Godot.GLTFBufferView.GLTFBufferView'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFBufferView;
