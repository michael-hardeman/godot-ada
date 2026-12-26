--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialComponentData;
with Interfaces;

package Godot.OpenXRSpatialComponentPlaneSemanticLabelList is

   type OpenXRSpatialComponentPlaneSemanticLabelList is new Godot.OpenXRSpatialComponentData.OpenXRSpatialComponentData
     with null record;

   type PlaneSemanticLabel is
     (PLANE_SEMANTIC_LABEL_UNCATEGORIZED,
      PLANE_SEMANTIC_LABEL_FLOOR,
      PLANE_SEMANTIC_LABEL_WALL,
      PLANE_SEMANTIC_LABEL_CEILING,
      PLANE_SEMANTIC_LABEL_TABLE);
   for PlaneSemanticLabel use
     (PLANE_SEMANTIC_LABEL_UNCATEGORIZED => 1,
      PLANE_SEMANTIC_LABEL_FLOOR => 2,
      PLANE_SEMANTIC_LABEL_WALL => 3,
      PLANE_SEMANTIC_LABEL_CEILING => 4,
      PLANE_SEMANTIC_LABEL_TABLE => 5);
   for PlaneSemanticLabel'Size use 64;

   --  A new OpenXRSpatialComponentPlaneSemanticLabelList, like OpenXRSpatialComponentPlaneSemanticLabelList.new () in
   --  GDScript.
   function Create return OpenXRSpatialComponentPlaneSemanticLabelList'Class;

   function Get_Plane_Semantic_Label
     (Self  : Godot.OpenXRSpatialComponentPlaneSemanticLabelList.OpenXRSpatialComponentPlaneSemanticLabelList;
      Index : Long_Long_Integer) return Godot.OpenXRSpatialComponentPlaneSemanticLabelList.PlaneSemanticLabel;

   --  Make Extended, an Ada type derived from OpenXRSpatialComponentPlaneSemanticLabelList, a new Godot class
   --  named Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave
   --  out the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended
        is new Godot.OpenXRSpatialComponentPlaneSemanticLabelList.OpenXRSpatialComponentPlaneSemanticLabelList
        with private;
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

end Godot.OpenXRSpatialComponentPlaneSemanticLabelList;
