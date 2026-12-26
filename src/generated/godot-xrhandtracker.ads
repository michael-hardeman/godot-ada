--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRPositionalTracker;
with Interfaces;

package Godot.XRHandTracker is

   type XRHandTracker is new Godot.XRPositionalTracker.XRPositionalTracker with null record;

   type HandTrackingSource is
     (HAND_TRACKING_SOURCE_UNKNOWN,
      HAND_TRACKING_SOURCE_UNOBSTRUCTED,
      HAND_TRACKING_SOURCE_CONTROLLER,
      HAND_TRACKING_SOURCE_NOT_TRACKED,
      HAND_TRACKING_SOURCE_MAX);
   for HandTrackingSource use
     (HAND_TRACKING_SOURCE_UNKNOWN => 0,
      HAND_TRACKING_SOURCE_UNOBSTRUCTED => 1,
      HAND_TRACKING_SOURCE_CONTROLLER => 2,
      HAND_TRACKING_SOURCE_NOT_TRACKED => 3,
      HAND_TRACKING_SOURCE_MAX => 4);
   for HandTrackingSource'Size use 64;

   type HandJoint is
     (HAND_JOINT_PALM,
      HAND_JOINT_WRIST,
      HAND_JOINT_THUMB_METACARPAL,
      HAND_JOINT_THUMB_PHALANX_PROXIMAL,
      HAND_JOINT_THUMB_PHALANX_DISTAL,
      HAND_JOINT_THUMB_TIP,
      HAND_JOINT_INDEX_FINGER_METACARPAL,
      HAND_JOINT_INDEX_FINGER_PHALANX_PROXIMAL,
      HAND_JOINT_INDEX_FINGER_PHALANX_INTERMEDIATE,
      HAND_JOINT_INDEX_FINGER_PHALANX_DISTAL,
      HAND_JOINT_INDEX_FINGER_TIP,
      HAND_JOINT_MIDDLE_FINGER_METACARPAL,
      HAND_JOINT_MIDDLE_FINGER_PHALANX_PROXIMAL,
      HAND_JOINT_MIDDLE_FINGER_PHALANX_INTERMEDIATE,
      HAND_JOINT_MIDDLE_FINGER_PHALANX_DISTAL,
      HAND_JOINT_MIDDLE_FINGER_TIP,
      HAND_JOINT_RING_FINGER_METACARPAL,
      HAND_JOINT_RING_FINGER_PHALANX_PROXIMAL,
      HAND_JOINT_RING_FINGER_PHALANX_INTERMEDIATE,
      HAND_JOINT_RING_FINGER_PHALANX_DISTAL,
      HAND_JOINT_RING_FINGER_TIP,
      HAND_JOINT_PINKY_FINGER_METACARPAL,
      HAND_JOINT_PINKY_FINGER_PHALANX_PROXIMAL,
      HAND_JOINT_PINKY_FINGER_PHALANX_INTERMEDIATE,
      HAND_JOINT_PINKY_FINGER_PHALANX_DISTAL,
      HAND_JOINT_PINKY_FINGER_TIP,
      HAND_JOINT_MAX);
   for HandJoint use
     (HAND_JOINT_PALM => 0,
      HAND_JOINT_WRIST => 1,
      HAND_JOINT_THUMB_METACARPAL => 2,
      HAND_JOINT_THUMB_PHALANX_PROXIMAL => 3,
      HAND_JOINT_THUMB_PHALANX_DISTAL => 4,
      HAND_JOINT_THUMB_TIP => 5,
      HAND_JOINT_INDEX_FINGER_METACARPAL => 6,
      HAND_JOINT_INDEX_FINGER_PHALANX_PROXIMAL => 7,
      HAND_JOINT_INDEX_FINGER_PHALANX_INTERMEDIATE => 8,
      HAND_JOINT_INDEX_FINGER_PHALANX_DISTAL => 9,
      HAND_JOINT_INDEX_FINGER_TIP => 10,
      HAND_JOINT_MIDDLE_FINGER_METACARPAL => 11,
      HAND_JOINT_MIDDLE_FINGER_PHALANX_PROXIMAL => 12,
      HAND_JOINT_MIDDLE_FINGER_PHALANX_INTERMEDIATE => 13,
      HAND_JOINT_MIDDLE_FINGER_PHALANX_DISTAL => 14,
      HAND_JOINT_MIDDLE_FINGER_TIP => 15,
      HAND_JOINT_RING_FINGER_METACARPAL => 16,
      HAND_JOINT_RING_FINGER_PHALANX_PROXIMAL => 17,
      HAND_JOINT_RING_FINGER_PHALANX_INTERMEDIATE => 18,
      HAND_JOINT_RING_FINGER_PHALANX_DISTAL => 19,
      HAND_JOINT_RING_FINGER_TIP => 20,
      HAND_JOINT_PINKY_FINGER_METACARPAL => 21,
      HAND_JOINT_PINKY_FINGER_PHALANX_PROXIMAL => 22,
      HAND_JOINT_PINKY_FINGER_PHALANX_INTERMEDIATE => 23,
      HAND_JOINT_PINKY_FINGER_PHALANX_DISTAL => 24,
      HAND_JOINT_PINKY_FINGER_TIP => 25,
      HAND_JOINT_MAX => 26);
   for HandJoint'Size use 64;

   type HandJointFlags is new Interfaces.Unsigned_64;
   HAND_JOINT_FLAG_ORIENTATION_VALID      : constant HandJointFlags := 1;
   HAND_JOINT_FLAG_ORIENTATION_TRACKED    : constant HandJointFlags := 2;
   HAND_JOINT_FLAG_POSITION_VALID         : constant HandJointFlags := 4;
   HAND_JOINT_FLAG_POSITION_TRACKED       : constant HandJointFlags := 8;
   HAND_JOINT_FLAG_LINEAR_VELOCITY_VALID  : constant HandJointFlags := 16;
   HAND_JOINT_FLAG_ANGULAR_VELOCITY_VALID : constant HandJointFlags := 32;

   --  A new XRHandTracker, like XRHandTracker.new () in GDScript.
   function Create return XRHandTracker'Class;

   procedure Set_Has_Tracking_Data (Self : Godot.XRHandTracker.XRHandTracker; Has_Data : Boolean);

   function Get_Has_Tracking_Data (Self : Godot.XRHandTracker.XRHandTracker) return Boolean;

   procedure Set_Hand_Tracking_Source
     (Self   : Godot.XRHandTracker.XRHandTracker;
      Source : Godot.XRHandTracker.HandTrackingSource);

   function Get_Hand_Tracking_Source
     (Self : Godot.XRHandTracker.XRHandTracker) return Godot.XRHandTracker.HandTrackingSource;

   procedure Set_Hand_Joint_Flags
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint;
      Flags : Godot.XRHandTracker.HandJointFlags);

   function Get_Hand_Joint_Flags
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.XRHandTracker.HandJointFlags;

   procedure Set_Hand_Joint_Transform
     (Self      : Godot.XRHandTracker.XRHandTracker;
      Joint     : Godot.XRHandTracker.HandJoint;
      Transform : Godot.Transform3D);

   function Get_Hand_Joint_Transform
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Transform3D;

   procedure Set_Hand_Joint_Radius
     (Self   : Godot.XRHandTracker.XRHandTracker;
      Joint  : Godot.XRHandTracker.HandJoint;
      Radius : Float);

   function Get_Hand_Joint_Radius
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Float;

   procedure Set_Hand_Joint_Linear_Velocity
     (Self            : Godot.XRHandTracker.XRHandTracker;
      Joint           : Godot.XRHandTracker.HandJoint;
      Linear_Velocity : Godot.Vector3);

   function Get_Hand_Joint_Linear_Velocity
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Vector3;

   procedure Set_Hand_Joint_Angular_Velocity
     (Self             : Godot.XRHandTracker.XRHandTracker;
      Joint            : Godot.XRHandTracker.HandJoint;
      Angular_Velocity : Godot.Vector3);

   function Get_Hand_Joint_Angular_Velocity
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Vector3;

   --  Make Extended, an Ada type derived from XRHandTracker, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRHandTracker.XRHandTracker with private;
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

end Godot.XRHandTracker;
