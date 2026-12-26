--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.OpenXRIPBinding;
limited with Godot.OpenXRIPBindingModifier;

package Godot.OpenXRInteractionProfile is

   type OpenXRInteractionProfile is new Godot.Resource.Resource with null record;

   --  A new OpenXRInteractionProfile, like OpenXRInteractionProfile.new () in GDScript.
   function Create return OpenXRInteractionProfile'Class;

   procedure Set_Interaction_Profile_Path
     (Self                     : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Interaction_Profile_Path : Godot.GString);

   function Get_Interaction_Profile_Path
     (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Godot.GString;

   function Get_Binding_Count (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Integer;

   function Get_Binding
     (Self  : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Index : Integer) return Godot.OpenXRIPBinding.OpenXRIPBinding'Class;

   procedure Set_Bindings (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile; Bindings : Godot.GArray);

   function Get_Bindings (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Godot.GArray;

   function Get_Binding_Modifier_Count
     (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Integer;

   function Get_Binding_Modifier
     (Self  : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Index : Integer) return Godot.OpenXRIPBindingModifier.OpenXRIPBindingModifier'Class;

   procedure Set_Binding_Modifiers
     (Self              : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile;
      Binding_Modifiers : Godot.GArray);

   function Get_Binding_Modifiers
     (Self : Godot.OpenXRInteractionProfile.OpenXRInteractionProfile) return Godot.GArray;

   --  Make Extended, an Ada type derived from OpenXRInteractionProfile, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRInteractionProfile.OpenXRInteractionProfile with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRInteractionProfile;
