--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.OggPacketSequence is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OggPacketSequence.OggPacketSequence do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OggPacketSequence'Class is
   begin
      return OggPacketSequence'Class (Runtime.Construct_Object ("OggPacketSequence", OggPacketSequence'Tag));
   end Create;

   Set_Packet_Data_Bind : Runtime.Method_Cache;

   procedure Set_Packet_Data (Self : Godot.OggPacketSequence.OggPacketSequence; Packet_Data : Godot.GArray) is
   begin
      Runtime.Call (Set_Packet_Data_Bind, "OggPacketSequence", "set_packet_data", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Packet_Data.Value.Native'Address], System.Null_Address);
   end Set_Packet_Data;

   Get_Packet_Data_Bind : Runtime.Method_Cache;

   function Get_Packet_Data (Self : Godot.OggPacketSequence.OggPacketSequence) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Packet_Data_Bind, "OggPacketSequence", "get_packet_data", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Packet_Data;

   Set_Packet_Granule_Positions_Bind : Runtime.Method_Cache;

   procedure Set_Packet_Granule_Positions
     (Self              : Godot.OggPacketSequence.OggPacketSequence;
      Granule_Positions : Godot.PackedInt64Array) is
   begin
      Runtime.Call (Set_Packet_Granule_Positions_Bind, "OggPacketSequence", "set_packet_granule_positions",
         3709968205, Runtime.Not_Null (Godot.Handle (Self)), [Granule_Positions.Value.Native'Address],
         System.Null_Address);
   end Set_Packet_Granule_Positions;

   Get_Packet_Granule_Positions_Bind : Runtime.Method_Cache;

   function Get_Packet_Granule_Positions
     (Self : Godot.OggPacketSequence.OggPacketSequence) return Godot.PackedInt64Array is
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Get_Packet_Granule_Positions_Bind, "OggPacketSequence", "get_packet_granule_positions", 235988956,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Packet_Granule_Positions;

   Set_Sampling_Rate_Bind : Runtime.Method_Cache;

   procedure Set_Sampling_Rate (Self : Godot.OggPacketSequence.OggPacketSequence; Sampling_Rate : Float) is
      Sampling_Rate_Argument : aliased constant Long_Float := Long_Float (Sampling_Rate);
   begin
      Runtime.Call (Set_Sampling_Rate_Bind, "OggPacketSequence", "set_sampling_rate", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Sampling_Rate_Argument'Address], System.Null_Address);
   end Set_Sampling_Rate;

   Get_Sampling_Rate_Bind : Runtime.Method_Cache;

   function Get_Sampling_Rate (Self : Godot.OggPacketSequence.OggPacketSequence) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sampling_Rate_Bind, "OggPacketSequence", "get_sampling_rate", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sampling_Rate;

   Get_Length_Bind : Runtime.Method_Cache;

   function Get_Length (Self : Godot.OggPacketSequence.OggPacketSequence) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Length_Bind, "OggPacketSequence", "get_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Length;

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
      Runtime.Register_Class ("OggPacketSequence", Godot.OggPacketSequence.OggPacketSequence'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OggPacketSequence;
