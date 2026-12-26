--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Godot.Virtuals.AudioEffectInstance;

package body Godot.AudioEffectInstance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectInstance.AudioEffectInstance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectInstance'Class is
   begin
      return AudioEffectInstance'Class (Runtime.Construct_Object ("AudioEffectInstance", AudioEffectInstance'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self         : in out Extended;
           Src_Buffer   : System.Address;
           R_Dst_Buffer : System.Address;
           Frame_Count  : Integer) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.AudioEffectInstance.Process
          (Extended, Process_Callback);
      Process_Silence_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Process_Silence;
      procedure Process_Silence_Thunk
        is new Godot.Virtuals.AudioEffectInstance.Process_Silence
          (Extended, Process_Silence_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Process /= null then
            Shared.Add_Virtual ("_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Process_Silence /= null then
            Shared.Add_Virtual ("_process_silence", Process_Silence_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioEffectInstance", Godot.AudioEffectInstance.AudioEffectInstance'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectInstance;
