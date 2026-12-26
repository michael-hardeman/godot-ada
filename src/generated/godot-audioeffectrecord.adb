--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.AudioStreamWAV;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectRecord is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectRecord.AudioEffectRecord do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectRecord'Class is
   begin
      return AudioEffectRecord'Class (Runtime.Construct_Object ("AudioEffectRecord", AudioEffectRecord'Tag,
        Counted => True));
   end Create;

   Set_Recording_Active_Bind : Runtime.Method_Cache;

   procedure Set_Recording_Active (Self : Godot.AudioEffectRecord.AudioEffectRecord; Record_Value : Boolean) is
      Record_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Record_Value);
   begin
      Runtime.Call (Set_Recording_Active_Bind, "AudioEffectRecord", "set_recording_active", 2586408642,
         Godot.Handle (Self), [Record_Value_Argument'Address], System.Null_Address);
   end Set_Recording_Active;

   Is_Recording_Active_Bind : Runtime.Method_Cache;

   function Is_Recording_Active (Self : Godot.AudioEffectRecord.AudioEffectRecord) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Recording_Active_Bind, "AudioEffectRecord", "is_recording_active", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Recording_Active;

   Set_Format_Bind : Runtime.Method_Cache;

   procedure Set_Format
     (Self         : Godot.AudioEffectRecord.AudioEffectRecord;
      Format_Value : Godot.AudioStreamWAV.Format) is
      Format_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamWAV.Format'Enum_Rep (Format_Value);
   begin
      Runtime.Call (Set_Format_Bind, "AudioEffectRecord", "set_format", 60648488, Godot.Handle (Self),
         [Format_Value_Argument'Address], System.Null_Address);
   end Set_Format;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.AudioEffectRecord.AudioEffectRecord) return Godot.AudioStreamWAV.Format is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "AudioEffectRecord", "get_format", 3151724922, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamWAV.Format'Enum_Val (Result);
   end Get_Format;

   Get_Recording_Bind : Runtime.Method_Cache;

   function Get_Recording
     (Self : Godot.AudioEffectRecord.AudioEffectRecord) return Godot.AudioStreamWAV.AudioStreamWAV'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Recording_Bind, "AudioEffectRecord", "get_recording", 2964110865, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamWAV.AudioStreamWAV'Class (Runtime.Wrap (Result, Godot.AudioStreamWAV.AudioStreamWAV'Tag,
         Counted => True, Owned => True));
   end Get_Recording;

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
      Instantiate_Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioEffectInstance.AudioEffectInstance'Class := Instantiate;
      procedure Instantiate_Thunk
        is new Godot.Virtuals.AudioEffect.Instantiate
          (Extended, Instantiate_Callback);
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
         Class := Registry.New_Class (Name, "AudioEffectRecord", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Instantiate /= null then
            Registry.Add_Virtual (Class, "_instantiate", Instantiate_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("AudioEffectRecord", Godot.AudioEffectRecord.AudioEffectRecord'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AudioEffectRecord;
