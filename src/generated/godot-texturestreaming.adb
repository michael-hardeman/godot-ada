--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TextureStreaming is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextureStreaming.TextureStreaming do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return TextureStreaming is
   begin
      return TextureStreaming (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "TextureStreaming"),
        TextureStreaming'Tag, Counted => False, Owned => False));
   end Singleton;

   function Create return TextureStreaming'Class is
   begin
      return TextureStreaming'Class (Runtime.Construct_Object ("TextureStreaming", TextureStreaming'Tag,
        Counted => False));
   end Create;

   Get_Min_Lod_Override_Bind : Runtime.Method_Cache;

   function Get_Min_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Min_Lod_Override_Bind, "TextureStreaming", "get_min_lod_override", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Min_Lod_Override;

   Set_Min_Lod_Override_Bind : Runtime.Method_Cache;

   procedure Set_Min_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming; Min_Lod : Integer) is
      Min_Lod_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Lod);
   begin
      Runtime.Call (Set_Min_Lod_Override_Bind, "TextureStreaming", "set_min_lod_override", 1286410249,
         Godot.Handle (Self), [Min_Lod_Argument'Address], System.Null_Address);
   end Set_Min_Lod_Override;

   Get_Max_Lod_Override_Bind : Runtime.Method_Cache;

   function Get_Max_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Lod_Override_Bind, "TextureStreaming", "get_max_lod_override", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Lod_Override;

   Set_Max_Lod_Override_Bind : Runtime.Method_Cache;

   procedure Set_Max_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming; Max_Lod : Integer) is
      Max_Lod_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lod);
   begin
      Runtime.Call (Set_Max_Lod_Override_Bind, "TextureStreaming", "set_max_lod_override", 1286410249,
         Godot.Handle (Self), [Max_Lod_Argument'Address], System.Null_Address);
   end Set_Max_Lod_Override;

   Get_Memory_Budget_Mb_Override_Bind : Runtime.Method_Cache;

   function Get_Memory_Budget_Mb_Override
     (Self : Godot.TextureStreaming.TextureStreaming) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Memory_Budget_Mb_Override_Bind, "TextureStreaming", "get_memory_budget_mb_override",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Memory_Budget_Mb_Override;

   Set_Memory_Budget_Mb_Override_Bind : Runtime.Method_Cache;

   procedure Set_Memory_Budget_Mb_Override
     (Self : Godot.TextureStreaming.TextureStreaming;
      Mb   : Interfaces.Unsigned_32) is
      Mb_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mb);
   begin
      Runtime.Call (Set_Memory_Budget_Mb_Override_Bind, "TextureStreaming", "set_memory_budget_mb_override",
         1286410249, Godot.Handle (Self), [Mb_Argument'Address], System.Null_Address);
   end Set_Memory_Budget_Mb_Override;

   Get_Memory_Budget_Bytes_Used_Bind : Runtime.Method_Cache;

   function Get_Memory_Budget_Bytes_Used
     (Self : Godot.TextureStreaming.TextureStreaming) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Memory_Budget_Bytes_Used_Bind, "TextureStreaming", "get_memory_budget_bytes_used", 2455072627,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Memory_Budget_Bytes_Used;

   Flush_Texture_Streaming_Bind : Runtime.Method_Cache;

   procedure Flush_Texture_Streaming (Self : Godot.TextureStreaming.TextureStreaming) is
   begin
      Runtime.Call (Flush_Texture_Streaming_Bind, "TextureStreaming", "flush_texture_streaming", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Flush_Texture_Streaming;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "TextureStreaming", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TextureStreaming", Godot.TextureStreaming.TextureStreaming'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TextureStreaming;
