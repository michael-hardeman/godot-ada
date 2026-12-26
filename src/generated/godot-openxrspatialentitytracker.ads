--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRPositionalTracker;
limited with Godot.OpenXRStructureBase;

package Godot.OpenXRSpatialEntityTracker is

   type OpenXRSpatialEntityTracker is new Godot.XRPositionalTracker.XRPositionalTracker with null record;

   type EntityTrackingState is
     (ENTITY_TRACKING_STATE_STOPPED,
      ENTITY_TRACKING_STATE_PAUSED,
      ENTITY_TRACKING_STATE_TRACKING);
   for EntityTrackingState use
     (ENTITY_TRACKING_STATE_STOPPED => 1,
      ENTITY_TRACKING_STATE_PAUSED => 2,
      ENTITY_TRACKING_STATE_TRACKING => 3);
   for EntityTrackingState'Size use 64;

   --  A new OpenXRSpatialEntityTracker, like OpenXRSpatialEntityTracker.new () in GDScript.
   function Create return OpenXRSpatialEntityTracker'Class;

   procedure Set_Spatial_Context
     (Self            : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Spatial_Context : Godot.RID);

   function Get_Spatial_Context (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker) return Godot.RID;

   procedure Set_Entity (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker; Entity : Godot.RID);

   function Get_Entity (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker) return Godot.RID;

   procedure Set_Spatial_Tracking_State
     (Self                   : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Spatial_Tracking_State : Godot.OpenXRSpatialEntityTracker.EntityTrackingState);

   function Get_Spatial_Tracking_State
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker)
     return Godot.OpenXRSpatialEntityTracker.EntityTrackingState;

   function Get_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker)
     return Godot.OpenXRStructureBase.OpenXRStructureBase'Class;

   procedure Add_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Next : Godot.OpenXRStructureBase.OpenXRStructureBase'Class);

   procedure Remove_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Next : Godot.OpenXRStructureBase.OpenXRStructureBase'Class);

   --  Make Extended, an Ada type derived from OpenXRSpatialEntityTracker, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker with private;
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

end Godot.OpenXRSpatialEntityTracker;
