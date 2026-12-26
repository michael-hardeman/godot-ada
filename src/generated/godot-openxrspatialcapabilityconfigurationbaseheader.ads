--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.OpenXRSpatialCapabilityConfigurationBaseHeader is

   type OpenXRSpatialCapabilityConfigurationBaseHeader is new Godot.RefCounted.RefCounted with null record;

   --  A new OpenXRSpatialCapabilityConfigurationBaseHeader, like OpenXRSpatialCapabilityConfigurationBaseHeader.new ()
   --  in GDScript.
   function Create return OpenXRSpatialCapabilityConfigurationBaseHeader'Class;

   function Has_Valid_Configuration
     (Self : Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader)
     return Boolean;

   function Get_Configuration
     (Self : Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader)
     return Interfaces.Unsigned_64;

   --  Make Extended, an Ada type derived from OpenXRSpatialCapabilityConfigurationBaseHeader, a new Godot class
   --  named Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave
   --  out the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended
        is new Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader
        with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Has_Valid_Configuration :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Configuration :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRSpatialCapabilityConfigurationBaseHeader;
