--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialEntityTracker;
with Interfaces;
limited with Godot.OpenXRSpatialComponentMarkerList;

package Godot.OpenXRMarkerTracker is

   type OpenXRMarkerTracker is new Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker with null record;

   --  A new OpenXRMarkerTracker, like OpenXRMarkerTracker.new () in GDScript.
   function Create return OpenXRMarkerTracker'Class;

   procedure Set_Bounds_Size (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Bounds_Size : Godot.Vector2);

   function Get_Bounds_Size (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.Vector2;

   procedure Set_Marker_Type
     (Self        : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker;
      Marker_Type : Godot.OpenXRSpatialComponentMarkerList.MarkerType);

   function Get_Marker_Type
     (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.OpenXRSpatialComponentMarkerList.MarkerType;

   procedure Set_Marker_Id (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Marker_Id : Interfaces.Unsigned_32);

   function Get_Marker_Id (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Interfaces.Unsigned_32;

   procedure Set_Marker_Data (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Marker_Data : Godot.Variant);

   function Get_Marker_Data (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.Variant;

   --  Make Extended, an Ada type derived from OpenXRMarkerTracker, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRMarkerTracker.OpenXRMarkerTracker with private;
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

end Godot.OpenXRMarkerTracker;
