--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.OggPacketSequencePlayback is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OggPacketSequencePlayback.OggPacketSequencePlayback do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OggPacketSequencePlayback'Class is
   begin
      return OggPacketSequencePlayback'Class (Runtime.Construct_Object ("OggPacketSequencePlayback",
        OggPacketSequencePlayback'Tag));
   end Create;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OggPacketSequencePlayback",
        Godot.OggPacketSequencePlayback.OggPacketSequencePlayback'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OggPacketSequencePlayback;
