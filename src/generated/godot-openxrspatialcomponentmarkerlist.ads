--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialComponentData;
with Interfaces;

package Godot.OpenXRSpatialComponentMarkerList is

   type OpenXRSpatialComponentMarkerList is new Godot.OpenXRSpatialComponentData.OpenXRSpatialComponentData
     with null record;

   type MarkerType is
     (MARKER_TYPE_UNKNOWN,
      MARKER_TYPE_QRCODE,
      MARKER_TYPE_MICRO_QRCODE,
      MARKER_TYPE_ARUCO,
      MARKER_TYPE_APRIL_TAG,
      MARKER_TYPE_MAX);
   for MarkerType use
     (MARKER_TYPE_UNKNOWN => 0,
      MARKER_TYPE_QRCODE => 1,
      MARKER_TYPE_MICRO_QRCODE => 2,
      MARKER_TYPE_ARUCO => 3,
      MARKER_TYPE_APRIL_TAG => 4,
      MARKER_TYPE_MAX => 5);
   for MarkerType'Size use 64;

   --  A new OpenXRSpatialComponentMarkerList, like OpenXRSpatialComponentMarkerList.new () in GDScript.
   function Create return OpenXRSpatialComponentMarkerList'Class;

   function Get_Marker_Type
     (Self  : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList;
      Index : Long_Long_Integer) return Godot.OpenXRSpatialComponentMarkerList.MarkerType;

   function Get_Marker_Id
     (Self  : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList;
      Index : Long_Long_Integer) return Interfaces.Unsigned_32;

   function Get_Marker_Data
     (Self     : Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList;
      Snapshot : Godot.RID;
      Index    : Long_Long_Integer) return Godot.Variant;

   --  Make Extended, an Ada type derived from OpenXRSpatialComponentMarkerList, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialComponentMarkerList.OpenXRSpatialComponentMarkerList with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Set_Capacity :
        access procedure
          (Self     : in out Extended;
           Capacity : Interfaces.Unsigned_32) := null;
      Get_Component_Type :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := null;
      Get_Structure_Data :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64 := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRSpatialComponentMarkerList;
