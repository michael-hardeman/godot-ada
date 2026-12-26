--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.OpenXRSpatialContainerState is

   type OpenXRSpatialContainerState is new Godot.RefCounted.RefCounted with null record;

   type BoundsMode is
     (BOUNDS_MODE_BOUNDED,
      BOUNDS_MODE_IMMERSIVE);
   for BoundsMode use
     (BOUNDS_MODE_BOUNDED => 0,
      BOUNDS_MODE_IMMERSIVE => 1);
   for BoundsMode'Size use 64;

   --  A new OpenXRSpatialContainerState, like OpenXRSpatialContainerState.new () in GDScript.
   function Create return OpenXRSpatialContainerState'Class;

   function Get_Bounds_Mode
     (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState)
     return Godot.OpenXRSpatialContainerState.BoundsMode;

   function Is_Interactable (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState) return Boolean;

   function Is_Visible (Self : Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState) return Boolean;

   --  Make Extended, an Ada type derived from OpenXRSpatialContainerState, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialContainerState.OpenXRSpatialContainerState with private;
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

end Godot.OpenXRSpatialContainerState;
