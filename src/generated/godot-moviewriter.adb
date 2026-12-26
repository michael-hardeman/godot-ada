--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioServer;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.MovieWriter;

package body Godot.MovieWriter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MovieWriter.MovieWriter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MovieWriter'Class is
   begin
      return MovieWriter'Class (Runtime.Construct_Object ("MovieWriter", MovieWriter'Tag, Counted => False));
   end Create;

   Add_Writer_Bind : Runtime.Method_Cache;

   procedure Add_Writer (Writer : Godot.MovieWriter.MovieWriter'Class) is
      Writer_Argument : aliased constant System.Address := Godot.Handle (Writer);
   begin
      Runtime.Call (Add_Writer_Bind, "MovieWriter", "add_writer", 4023702871, System.Null_Address,
         [Writer_Argument'Address], System.Null_Address);
   end Add_Writer;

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
      Get_Audio_Mix_Rate_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_Audio_Mix_Rate;
      procedure Get_Audio_Mix_Rate_Thunk
        is new Godot.Virtuals.MovieWriter.Get_Audio_Mix_Rate
          (Extended, Get_Audio_Mix_Rate_Callback);
      Get_Audio_Speaker_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioServer.SpeakerMode := Get_Audio_Speaker_Mode;
      procedure Get_Audio_Speaker_Mode_Thunk
        is new Godot.Virtuals.MovieWriter.Get_Audio_Speaker_Mode
          (Extended, Get_Audio_Speaker_Mode_Callback);
      Handles_File_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := Handles_File;
      procedure Handles_File_Thunk
        is new Godot.Virtuals.MovieWriter.Handles_File
          (Extended, Handles_File_Callback);
      Get_Supported_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Supported_Extensions;
      procedure Get_Supported_Extensions_Thunk
        is new Godot.Virtuals.MovieWriter.Get_Supported_Extensions
          (Extended, Get_Supported_Extensions_Callback);
      Write_Begin_Callback :
        access function
          (Self       : in out Extended;
           Movie_Size : Godot.Vector2i;
           Fps        : Interfaces.Unsigned_32;
           Base_Path  : Godot.GString)
          return Godot.Global_Scope.Error := Write_Begin;
      procedure Write_Begin_Thunk
        is new Godot.Virtuals.MovieWriter.Write_Begin
          (Extended, Write_Begin_Callback);
      Write_Frame_Callback :
        access function
          (Self              : in out Extended;
           Frame_Image       : Godot.Image.Image'Class;
           Audio_Frame_Block : System.Address)
          return Godot.Global_Scope.Error := Write_Frame;
      procedure Write_Frame_Thunk
        is new Godot.Virtuals.MovieWriter.Write_Frame
          (Extended, Write_Frame_Callback);
      Write_End_Callback :
        access procedure
          (Self : in out Extended) := Write_End;
      procedure Write_End_Thunk
        is new Godot.Virtuals.MovieWriter.Write_End
          (Extended, Write_End_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "MovieWriter", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Audio_Mix_Rate /= null then
            Registry.Add_Virtual (Class, "_get_audio_mix_rate", Get_Audio_Mix_Rate_Thunk'Unrestricted_Access);
         end if;
         if Get_Audio_Speaker_Mode /= null then
            Registry.Add_Virtual (Class, "_get_audio_speaker_mode", Get_Audio_Speaker_Mode_Thunk'Unrestricted_Access);
         end if;
         if Handles_File /= null then
            Registry.Add_Virtual (Class, "_handles_file", Handles_File_Thunk'Unrestricted_Access);
         end if;
         if Get_Supported_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_supported_extensions",
              Get_Supported_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Write_Begin /= null then
            Registry.Add_Virtual (Class, "_write_begin", Write_Begin_Thunk'Unrestricted_Access);
         end if;
         if Write_Frame /= null then
            Registry.Add_Virtual (Class, "_write_frame", Write_Frame_Thunk'Unrestricted_Access);
         end if;
         if Write_End /= null then
            Registry.Add_Virtual (Class, "_write_end", Write_End_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MovieWriter", Godot.MovieWriter.MovieWriter'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MovieWriter;
