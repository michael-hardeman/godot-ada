--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRAction;
with Godot.Runtime;
with Interfaces;
with System;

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
        OpenXRInteractionProfileMetadata'Tag));
   end Create;

   Register_Profile_Rename_Bind : Runtime.Method_Cache;

   procedure Register_Profile_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString) is
   begin
      Runtime.Call (Register_Profile_Rename_Bind, "OpenXRInteractionProfileMetadata", "register_profile_rename",
         3186203200, Runtime.Not_Null (Godot.Handle (Self)), [Old_Name.Value.Native'Address,
         New_Name.Value.Native'Address], System.Null_Address);
   end Register_Profile_Rename;

   Register_Path_Rename_Bind : Runtime.Method_Cache;

   procedure Register_Path_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString) is
   begin
      Runtime.Call (Register_Path_Rename_Bind, "OpenXRInteractionProfileMetadata", "register_path_rename", 3186203200,
         Runtime.Not_Null (Godot.Handle (Self)), [Old_Name.Value.Native'Address, New_Name.Value.Native'Address],
         System.Null_Address);
   end Register_Path_Rename;

   Register_Top_Level_Path_Bind : Runtime.Method_Cache;

   procedure Register_Top_Level_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString) is
   begin
      Runtime.Call (Register_Top_Level_Path_Bind, "OpenXRInteractionProfileMetadata", "register_top_level_path",
         254767734, Runtime.Not_Null (Godot.Handle (Self)), [Display_Name.Value.Native'Address,
         Openxr_Path.Value.Native'Address, Openxr_Extension_Names.Value.Native'Address], System.Null_Address);
   end Register_Top_Level_Path;

   Register_Interaction_Profile_Bind : Runtime.Method_Cache;

   procedure Register_Interaction_Profile
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString) is
   begin
      Runtime.Call (Register_Interaction_Profile_Bind, "OpenXRInteractionProfileMetadata",
         "register_interaction_profile", 254767734, Runtime.Not_Null (Godot.Handle (Self)),
         [Display_Name.Value.Native'Address, Openxr_Path.Value.Native'Address,
         Openxr_Extension_Names.Value.Native'Address], System.Null_Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Interaction_Profile.Value.Native'Address,
         Display_Name.Value.Native'Address, Toplevel_Path.Value.Native'Address, Openxr_Path.Value.Native'Address,
         Openxr_Extension_Names.Value.Native'Address, Action_Type_Argument'Address], System.Null_Address);
   end Register_Io_Path;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRInteractionProfileMetadata",
        Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.OpenXRInteractionProfileMetadata;
