--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRTracker;
limited with Godot.XRPose;

package Godot.XRPositionalTracker is

   type XRPositionalTracker is new Godot.XRTracker.XRTracker with null record;

   type TrackerHand is
     (TRACKER_HAND_UNKNOWN,
      TRACKER_HAND_LEFT,
      TRACKER_HAND_RIGHT,
      TRACKER_HAND_MAX);
   for TrackerHand use
     (TRACKER_HAND_UNKNOWN => 0,
      TRACKER_HAND_LEFT => 1,
      TRACKER_HAND_RIGHT => 2,
      TRACKER_HAND_MAX => 3);
   for TrackerHand'Size use 64;

   --  A new XRPositionalTracker, like XRPositionalTracker.new () in GDScript.
   function Create return XRPositionalTracker'Class;

   function Get_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.GString;

   procedure Set_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker; Profile : Godot.GString);

   function Get_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.XRPositionalTracker.TrackerHand;

   procedure Set_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Hand : Godot.XRPositionalTracker.TrackerHand);

   function Has_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName) return Boolean;

   function Get_Pose
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.XRPose.XRPose'Class;

   procedure Invalidate_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName);

   procedure Set_Pose
     (Self                : Godot.XRPositionalTracker.XRPositionalTracker;
      Name                : Godot.StringName;
      Transform           : Godot.Transform3D;
      Linear_Velocity     : Godot.Vector3;
      Angular_Velocity    : Godot.Vector3;
      Tracking_Confidence : Godot.XRPose.TrackingConfidence);

   function Get_Input
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.Variant;

   procedure Set_Input
     (Self  : Godot.XRPositionalTracker.XRPositionalTracker;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Make Extended, an Ada type derived from XRPositionalTracker, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRPositionalTracker.XRPositionalTracker with private;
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

end Godot.XRPositionalTracker;
