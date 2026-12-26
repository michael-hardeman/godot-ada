--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialCapabilityConfigurationBaseHeader;
with Interfaces;

package Godot.OpenXRSpatialCapabilityConfigurationAruco is

   type OpenXRSpatialCapabilityConfigurationAruco
     is new Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader
     with null record;

   type ArucoDict is
     (ARUCO_DICT_4X4_50,
      ARUCO_DICT_4X4_100,
      ARUCO_DICT_4X4_250,
      ARUCO_DICT_4X4_1000,
      ARUCO_DICT_5X5_50,
      ARUCO_DICT_5X5_100,
      ARUCO_DICT_5X5_250,
      ARUCO_DICT_5X5_1000,
      ARUCO_DICT_6X6_50,
      ARUCO_DICT_6X6_100,
      ARUCO_DICT_6X6_250,
      ARUCO_DICT_6X6_1000,
      ARUCO_DICT_7X7_50,
      ARUCO_DICT_7X7_100,
      ARUCO_DICT_7X7_250,
      ARUCO_DICT_7X7_1000);
   for ArucoDict use
     (ARUCO_DICT_4X4_50 => 1,
      ARUCO_DICT_4X4_100 => 2,
      ARUCO_DICT_4X4_250 => 3,
      ARUCO_DICT_4X4_1000 => 4,
      ARUCO_DICT_5X5_50 => 5,
      ARUCO_DICT_5X5_100 => 6,
      ARUCO_DICT_5X5_250 => 7,
      ARUCO_DICT_5X5_1000 => 8,
      ARUCO_DICT_6X6_50 => 9,
      ARUCO_DICT_6X6_100 => 10,
      ARUCO_DICT_6X6_250 => 11,
      ARUCO_DICT_6X6_1000 => 12,
      ARUCO_DICT_7X7_50 => 13,
      ARUCO_DICT_7X7_100 => 14,
      ARUCO_DICT_7X7_250 => 15,
      ARUCO_DICT_7X7_1000 => 16);
   for ArucoDict'Size use 64;

   --  A new OpenXRSpatialCapabilityConfigurationAruco, like OpenXRSpatialCapabilityConfigurationAruco.new () in
   --  GDScript.
   function Create return OpenXRSpatialCapabilityConfigurationAruco'Class;

   function Get_Enabled_Components
     (Self : Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco)
     return Godot.PackedInt64Array;

   procedure Set_Aruco_Dict
     (Self       : Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco;
      Aruco_Dict : Godot.OpenXRSpatialCapabilityConfigurationAruco.ArucoDict);

   function Get_Aruco_Dict
     (Self : Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco)
     return Godot.OpenXRSpatialCapabilityConfigurationAruco.ArucoDict;

   --  Make Extended, an Ada type derived from OpenXRSpatialCapabilityConfigurationAruco, a new Godot class named
   --  Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out
   --  the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended
        is new Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco with private;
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

end Godot.OpenXRSpatialCapabilityConfigurationAruco;
