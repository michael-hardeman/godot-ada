--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialCapabilityConfigurationBaseHeader;
with Interfaces;

package Godot.OpenXRSpatialCapabilityConfigurationAprilTag is

   type OpenXRSpatialCapabilityConfigurationAprilTag
     is new Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader
     with null record;

   type AprilTagDict is
     (APRIL_TAG_DICT_16H5,
      APRIL_TAG_DICT_25H9,
      APRIL_TAG_DICT_36H10,
      APRIL_TAG_DICT_36H11);
   for AprilTagDict use
     (APRIL_TAG_DICT_16H5 => 1,
      APRIL_TAG_DICT_25H9 => 2,
      APRIL_TAG_DICT_36H10 => 3,
      APRIL_TAG_DICT_36H11 => 4);
   for AprilTagDict'Size use 64;

   --  A new OpenXRSpatialCapabilityConfigurationAprilTag, like OpenXRSpatialCapabilityConfigurationAprilTag.new () in
   --  GDScript.
   function Create return OpenXRSpatialCapabilityConfigurationAprilTag'Class;

   function Get_Enabled_Components
     (Self : Godot.OpenXRSpatialCapabilityConfigurationAprilTag.OpenXRSpatialCapabilityConfigurationAprilTag)
     return Godot.PackedInt64Array;

   procedure Set_April_Dict
     (Self       : Godot.OpenXRSpatialCapabilityConfigurationAprilTag.OpenXRSpatialCapabilityConfigurationAprilTag;
      April_Dict : Godot.OpenXRSpatialCapabilityConfigurationAprilTag.AprilTagDict);

   function Get_April_Dict
     (Self : Godot.OpenXRSpatialCapabilityConfigurationAprilTag.OpenXRSpatialCapabilityConfigurationAprilTag)
     return Godot.OpenXRSpatialCapabilityConfigurationAprilTag.AprilTagDict;

   --  Make Extended, an Ada type derived from OpenXRSpatialCapabilityConfigurationAprilTag, a new Godot class
   --  named Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave
   --  out the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended
        is new Godot.OpenXRSpatialCapabilityConfigurationAprilTag.OpenXRSpatialCapabilityConfigurationAprilTag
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

end Godot.OpenXRSpatialCapabilityConfigurationAprilTag;
