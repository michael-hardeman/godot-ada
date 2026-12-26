--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.OpenXRAction;

package Godot.OpenXRInteractionProfileMetadata is

   type OpenXRInteractionProfileMetadata is new Godot.Object.Object with null record;

   --  A new OpenXRInteractionProfileMetadata, like OpenXRInteractionProfileMetadata.new () in GDScript.
   function Create return OpenXRInteractionProfileMetadata'Class;

   procedure Register_Profile_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString);

   procedure Register_Path_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString);

   procedure Register_Top_Level_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString);

   procedure Register_Interaction_Profile
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString);

   procedure Register_Io_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Interaction_Profile    : Godot.GString;
      Display_Name           : Godot.GString;
      Toplevel_Path          : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString;
      Action_Type            : Godot.OpenXRAction.ActionType);

   --  Make Extended, an Ada type derived from OpenXRInteractionProfileMetadata, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRInteractionProfileMetadata;
