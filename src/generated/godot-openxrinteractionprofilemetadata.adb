--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRAction;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRInteractionProfileMetadata is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRInteractionProfileMetadata'Class is
   begin
      return OpenXRInteractionProfileMetadata'Class (Runtime.Construct_Object ("OpenXRInteractionProfileMetadata",
        OpenXRInteractionProfileMetadata'Tag, Counted => False));
   end Create;

   Register_Profile_Rename_Bind : Runtime.Method_Cache;

   procedure Register_Profile_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString) is
   begin
      Runtime.Call (Register_Profile_Rename_Bind, "OpenXRInteractionProfileMetadata", "register_profile_rename",
         3186203200, Godot.Handle (Self), [Old_Name.Value.Native'Address, New_Name.Value.Native'Address],
         System.Null_Address);
   end Register_Profile_Rename;

   Register_Path_Rename_Bind : Runtime.Method_Cache;

   procedure Register_Path_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString) is
   begin
      Runtime.Call (Register_Path_Rename_Bind, "OpenXRInteractionProfileMetadata", "register_path_rename", 3186203200,
         Godot.Handle (Self), [Old_Name.Value.Native'Address, New_Name.Value.Native'Address], System.Null_Address);
   end Register_Path_Rename;

   Register_Top_Level_Path_Bind : Runtime.Method_Cache;

   procedure Register_Top_Level_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString) is
   begin
      Runtime.Call (Register_Top_Level_Path_Bind, "OpenXRInteractionProfileMetadata", "register_top_level_path",
         254767734, Godot.Handle (Self), [Display_Name.Value.Native'Address, Openxr_Path.Value.Native'Address,
         Openxr_Extension_Names.Value.Native'Address], System.Null_Address);
   end Register_Top_Level_Path;

   Register_Interaction_Profile_Bind : Runtime.Method_Cache;

   procedure Register_Interaction_Profile
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString) is
   begin
      Runtime.Call (Register_Interaction_Profile_Bind, "OpenXRInteractionProfileMetadata",
         "register_interaction_profile", 254767734, Godot.Handle (Self), [Display_Name.Value.Native'Address,
         Openxr_Path.Value.Native'Address, Openxr_Extension_Names.Value.Native'Address], System.Null_Address);
   end Register_Interaction_Profile;

   Register_Io_Path_Bind : Runtime.Method_Cache;

   procedure Register_Io_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Interaction_Profile    : Godot.GString;
      Display_Name           : Godot.GString;
      Toplevel_Path          : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString;
      Action_Type            : Godot.OpenXRAction.ActionType) is
      Action_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRAction.ActionType'Enum_Rep (Action_Type);
   begin
      Runtime.Call (Register_Io_Path_Bind, "OpenXRInteractionProfileMetadata", "register_io_path", 3443511926,
         Godot.Handle (Self), [Interaction_Profile.Value.Native'Address, Display_Name.Value.Native'Address,
         Toplevel_Path.Value.Native'Address, Openxr_Path.Value.Native'Address,
         Openxr_Extension_Names.Value.Native'Address, Action_Type_Argument'Address], System.Null_Address);
   end Register_Io_Path;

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
         Class := Registry.New_Class (Name, "OpenXRInteractionProfileMetadata", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRInteractionProfileMetadata",
        Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRInteractionProfileMetadata;
