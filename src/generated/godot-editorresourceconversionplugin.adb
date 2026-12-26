--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EditorResourceConversionPlugin;

package body Godot.EditorResourceConversionPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorResourceConversionPlugin'Class is
   begin
      return EditorResourceConversionPlugin'Class (Runtime.Construct_Object ("EditorResourceConversionPlugin",
        EditorResourceConversionPlugin'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Converts_To_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Converts_To;
      procedure Converts_To_Thunk
        is new Godot.Virtuals.EditorResourceConversionPlugin.Converts_To
          (Extended, Converts_To_Callback);
      Handles_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Boolean := Handles;
      procedure Handles_Thunk
        is new Godot.Virtuals.EditorResourceConversionPlugin.Handles
          (Extended, Handles_Callback);
      Convert_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Godot.Resource.Resource'Class := Convert;
      procedure Convert_Thunk
        is new Godot.Virtuals.EditorResourceConversionPlugin.Convert
          (Extended, Convert_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Converts_To /= null then
            Shared.Add_Virtual ("_converts_to", Converts_To_Thunk'Unrestricted_Access);
         end if;
         if Handles /= null then
            Shared.Add_Virtual ("_handles", Handles_Thunk'Unrestricted_Access);
         end if;
         if Convert /= null then
            Shared.Add_Virtual ("_convert", Convert_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorResourceConversionPlugin",
        Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorResourceConversionPlugin;
