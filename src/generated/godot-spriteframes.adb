--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.SpriteFrames is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SpriteFrames.SpriteFrames do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SpriteFrames'Class is
   begin
      return SpriteFrames'Class (Runtime.Construct_Object ("SpriteFrames", SpriteFrames'Tag, Counted => True));
   end Create;

   Add_Animation_Bind : Runtime.Method_Cache;

   procedure Add_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) is
   begin
      Runtime.Call (Add_Animation_Bind, "SpriteFrames", "add_animation", 3304788590, Godot.Handle (Self),
         [Anim.Value.Native'Address], System.Null_Address);
   end Add_Animation;

   Has_Animation_Bind : Runtime.Method_Cache;

   function Has_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Animation_Bind, "SpriteFrames", "has_animation", 2619796661, Godot.Handle (Self),
         [Anim.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Animation;

   Duplicate_Animation_Bind : Runtime.Method_Cache;

   procedure Duplicate_Animation
     (Self      : Godot.SpriteFrames.SpriteFrames;
      Anim_From : Godot.StringName;
      Anim_To   : Godot.StringName) is
   begin
      Runtime.Call (Duplicate_Animation_Bind, "SpriteFrames", "duplicate_animation", 3740211285, Godot.Handle (Self),
         [Anim_From.Value.Native'Address, Anim_To.Value.Native'Address], System.Null_Address);
   end Duplicate_Animation;

   Remove_Animation_Bind : Runtime.Method_Cache;

   procedure Remove_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) is
   begin
      Runtime.Call (Remove_Animation_Bind, "SpriteFrames", "remove_animation", 3304788590, Godot.Handle (Self),
         [Anim.Value.Native'Address], System.Null_Address);
   end Remove_Animation;

   Rename_Animation_Bind : Runtime.Method_Cache;

   procedure Rename_Animation
     (Self    : Godot.SpriteFrames.SpriteFrames;
      Anim    : Godot.StringName;
      Newname : Godot.StringName) is
   begin
      Runtime.Call (Rename_Animation_Bind, "SpriteFrames", "rename_animation", 3740211285, Godot.Handle (Self),
         [Anim.Value.Native'Address, Newname.Value.Native'Address], System.Null_Address);
   end Rename_Animation;

   Get_Animation_Names_Bind : Runtime.Method_Cache;

   function Get_Animation_Names (Self : Godot.SpriteFrames.SpriteFrames) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Animation_Names_Bind, "SpriteFrames", "get_animation_names", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Animation_Names;

   Set_Animation_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Animation_Speed
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Fps  : Long_Float) is
      Fps_Argument : aliased constant Long_Float := Fps;
   begin
      Runtime.Call (Set_Animation_Speed_Bind, "SpriteFrames", "set_animation_speed", 4135858297, Godot.Handle (Self),
         [Anim.Value.Native'Address, Fps_Argument'Address], System.Null_Address);
   end Set_Animation_Speed;

   Get_Animation_Speed_Bind : Runtime.Method_Cache;

   function Get_Animation_Speed (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Animation_Speed_Bind, "SpriteFrames", "get_animation_speed", 2349060816, Godot.Handle (Self),
         [Anim.Value.Native'Address], Result'Address);
      return Result;
   end Get_Animation_Speed;

   Set_Animation_Loop_Bind : Runtime.Method_Cache;

   procedure Set_Animation_Loop
     (Self       : Godot.SpriteFrames.SpriteFrames;
      Anim       : Godot.StringName;
      Loop_Value : Boolean) is
      Loop_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Loop_Value);
   begin
      Runtime.Call (Set_Animation_Loop_Bind, "SpriteFrames", "set_animation_loop", 2524380260, Godot.Handle (Self),
         [Anim.Value.Native'Address, Loop_Value_Argument'Address], System.Null_Address);
   end Set_Animation_Loop;

   Get_Animation_Loop_Bind : Runtime.Method_Cache;

   function Get_Animation_Loop (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Animation_Loop_Bind, "SpriteFrames", "get_animation_loop", 2619796661, Godot.Handle (Self),
         [Anim.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Get_Animation_Loop;

   Set_Animation_Loop_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Animation_Loop_Mode
     (Self      : Godot.SpriteFrames.SpriteFrames;
      Anim      : Godot.StringName;
      Loop_Mode : Godot.SpriteFrames.LoopMode) is
      Loop_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.SpriteFrames.LoopMode'Enum_Rep (Loop_Mode);
   begin
      Runtime.Call (Set_Animation_Loop_Mode_Bind, "SpriteFrames", "set_animation_loop_mode", 918068248,
         Godot.Handle (Self), [Anim.Value.Native'Address, Loop_Mode_Argument'Address], System.Null_Address);
   end Set_Animation_Loop_Mode;

   Get_Animation_Loop_Mode_Bind : Runtime.Method_Cache;

   function Get_Animation_Loop_Mode
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName) return Godot.SpriteFrames.LoopMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Animation_Loop_Mode_Bind, "SpriteFrames", "get_animation_loop_mode", 3606360228,
         Godot.Handle (Self), [Anim.Value.Native'Address], Result'Address);
      return Godot.SpriteFrames.LoopMode'Enum_Val (Result);
   end Get_Animation_Loop_Mode;

   Add_Frame_Bind : Runtime.Method_Cache;

   procedure Add_Frame
     (Self        : Godot.SpriteFrames.SpriteFrames;
      Anim        : Godot.StringName;
      Texture     : Godot.Texture2D.Texture2D'Class;
      Duration    : Float := 1.0;
      At_Position : Integer := -1) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Duration_Argument : aliased constant Long_Float := Long_Float (Duration);
      At_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Position);
   begin
      Runtime.Call (Add_Frame_Bind, "SpriteFrames", "add_frame", 1351332740, Godot.Handle (Self),
         [Anim.Value.Native'Address, Texture_Argument'Address, Duration_Argument'Address,
         At_Position_Argument'Address], System.Null_Address);
   end Add_Frame;

   Set_Frame_Bind : Runtime.Method_Cache;

   procedure Set_Frame
     (Self     : Godot.SpriteFrames.SpriteFrames;
      Anim     : Godot.StringName;
      Idx      : Integer;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Duration : Float := 1.0) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Duration_Argument : aliased constant Long_Float := Long_Float (Duration);
   begin
      Runtime.Call (Set_Frame_Bind, "SpriteFrames", "set_frame", 56804795, Godot.Handle (Self),
         [Anim.Value.Native'Address, Idx_Argument'Address, Texture_Argument'Address, Duration_Argument'Address],
         System.Null_Address);
   end Set_Frame;

   Remove_Frame_Bind : Runtime.Method_Cache;

   procedure Remove_Frame
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Frame_Bind, "SpriteFrames", "remove_frame", 2415702435, Godot.Handle (Self),
         [Anim.Value.Native'Address, Idx_Argument'Address], System.Null_Address);
   end Remove_Frame;

   Get_Frame_Count_Bind : Runtime.Method_Cache;

   function Get_Frame_Count (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frame_Count_Bind, "SpriteFrames", "get_frame_count", 2458036349, Godot.Handle (Self),
         [Anim.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Frame_Count;

   Get_Frame_Texture_Bind : Runtime.Method_Cache;

   function Get_Frame_Texture
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer) return Godot.Texture2D.Texture2D'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Frame_Texture_Bind, "SpriteFrames", "get_frame_texture", 2900517879, Godot.Handle (Self),
         [Anim.Value.Native'Address, Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
   end Get_Frame_Texture;

   Get_Frame_Duration_Bind : Runtime.Method_Cache;

   function Get_Frame_Duration
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer) return Float is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Frame_Duration_Bind, "SpriteFrames", "get_frame_duration", 1129309260, Godot.Handle (Self),
         [Anim.Value.Native'Address, Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Frame_Duration;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) is
   begin
      Runtime.Call (Clear_Bind, "SpriteFrames", "clear", 3304788590, Godot.Handle (Self), [Anim.Value.Native'Address],
         System.Null_Address);
   end Clear;

   Clear_All_Bind : Runtime.Method_Cache;

   procedure Clear_All (Self : Godot.SpriteFrames.SpriteFrames) is
   begin
      Runtime.Call (Clear_All_Bind, "SpriteFrames", "clear_all", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_All;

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
         Class := Registry.New_Class (Name, "SpriteFrames", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("SpriteFrames", Godot.SpriteFrames.SpriteFrames'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SpriteFrames;
