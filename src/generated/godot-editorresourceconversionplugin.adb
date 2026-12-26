--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
        EditorResourceConversionPlugin'Tag, Counted => True));
   end Create;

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
         Class := Registry.New_Class (Name, "EditorResourceConversionPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Converts_To /= null then
            Registry.Add_Virtual (Class, "_converts_to", Converts_To_Thunk'Unrestricted_Access);
         end if;
         if Handles /= null then
            Registry.Add_Virtual (Class, "_handles", Handles_Thunk'Unrestricted_Access);
         end if;
         if Convert /= null then
            Registry.Add_Virtual (Class, "_convert", Convert_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorResourceConversionPlugin",
        Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorResourceConversionPlugin;
