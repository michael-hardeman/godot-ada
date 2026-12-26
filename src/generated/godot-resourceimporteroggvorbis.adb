--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamOggVorbis;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.ResourceImporter;

package body Godot.ResourceImporterOggVorbis is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceImporterOggVorbis.ResourceImporterOggVorbis do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ResourceImporterOggVorbis'Class is
   begin
      return ResourceImporterOggVorbis'Class (Runtime.Construct_Object ("ResourceImporterOggVorbis",
        ResourceImporterOggVorbis'Tag, Counted => True));
   end Create;

   Load_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_From_Buffer_Bind, "ResourceImporterOggVorbis", "load_from_buffer", 354904730,
         System.Null_Address, [Stream_Data.Value.Native'Address], Result'Address);
      return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class (Runtime.Wrap (Result,
         Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Tag, Counted => True, Owned => True));
   end Load_From_Buffer;

   Load_From_File_Bind : Runtime.Method_Cache;

   function Load_From_File (Path : Godot.GString) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_From_File_Bind, "ResourceImporterOggVorbis", "load_from_file", 797568536,
         System.Null_Address, [Path.Value.Native'Address], Result'Address);
      return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class (Runtime.Wrap (Result,
         Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Tag, Counted => True, Owned => True));
   end Load_From_File;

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
      Get_Build_Dependencies_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := Get_Build_Dependencies;
      procedure Get_Build_Dependencies_Thunk
        is new Godot.Virtuals.ResourceImporter.Get_Build_Dependencies
          (Extended, Get_Build_Dependencies_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "ResourceImporterOggVorbis", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Build_Dependencies /= null then
            Registry.Add_Virtual (Class, "_get_build_dependencies", Get_Build_Dependencies_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceImporterOggVorbis",
        Godot.ResourceImporterOggVorbis.ResourceImporterOggVorbis'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ResourceImporterOggVorbis;
