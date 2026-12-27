--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRPositionalTracker;
with Interfaces;

package Godot.XRHandTracker is

   --  A tracked hand in XR.
   --
   --  A hand tracking system will create an instance of this object and add it to the XRServer. This tracking
   --  system will then obtain skeleton data, convert it to the Godot Humanoid hand skeleton and store this data
   --  on the XRHandTracker object.
   --  Use XRHandModifier3D to animate a hand mesh using hand tracking data.
   type XRHandTracker is new Godot.XRPositionalTracker.XRPositionalTracker with null record;

   type HandTrackingSource is
      --  The source of hand tracking data is unknown.
     (HAND_TRACKING_SOURCE_UNKNOWN,
      --  The source of hand tracking data is unobstructed, meaning that an accurate method of hand tracking
      --  is used. These include optical hand tracking, data gloves, etc.
      HAND_TRACKING_SOURCE_UNOBSTRUCTED,
      --  The source of hand tracking data is a controller, meaning that joint positions are inferred from
      --  controller inputs.
      HAND_TRACKING_SOURCE_CONTROLLER,
      --  No hand tracking data is tracked, this either means the hand is obscured, the controller is turned
      --  off, or tracking is not supported for the current input type.
      HAND_TRACKING_SOURCE_NOT_TRACKED,
      --  Represents the size of the HandTrackingSource enum.
      HAND_TRACKING_SOURCE_MAX);
   for HandTrackingSource use
     (HAND_TRACKING_SOURCE_UNKNOWN => 0,
      HAND_TRACKING_SOURCE_UNOBSTRUCTED => 1,
      HAND_TRACKING_SOURCE_CONTROLLER => 2,
      HAND_TRACKING_SOURCE_NOT_TRACKED => 3,
      HAND_TRACKING_SOURCE_MAX => 4);
   for HandTrackingSource'Size use 64;

   type HandJoint is
      --  Palm joint.
     (HAND_JOINT_PALM,
      --  Wrist joint.
      HAND_JOINT_WRIST,
      --  Thumb metacarpal joint.
      HAND_JOINT_THUMB_METACARPAL,
      --  Thumb phalanx proximal joint.
      HAND_JOINT_THUMB_PHALANX_PROXIMAL,
      --  Thumb phalanx distal joint.
      HAND_JOINT_THUMB_PHALANX_DISTAL,
      --  Thumb tip joint.
      HAND_JOINT_THUMB_TIP,
      --  Index finger metacarpal joint.
      HAND_JOINT_INDEX_FINGER_METACARPAL,
      --  Index finger phalanx proximal joint.
      HAND_JOINT_INDEX_FINGER_PHALANX_PROXIMAL,
      --  Index finger phalanx intermediate joint.
      HAND_JOINT_INDEX_FINGER_PHALANX_INTERMEDIATE,
      --  Index finger phalanx distal joint.
      HAND_JOINT_INDEX_FINGER_PHALANX_DISTAL,
      --  Index finger tip joint.
      HAND_JOINT_INDEX_FINGER_TIP,
      --  Middle finger metacarpal joint.
      HAND_JOINT_MIDDLE_FINGER_METACARPAL,
      --  Middle finger phalanx proximal joint.
      HAND_JOINT_MIDDLE_FINGER_PHALANX_PROXIMAL,
      --  Middle finger phalanx intermediate joint.
      HAND_JOINT_MIDDLE_FINGER_PHALANX_INTERMEDIATE,
      --  Middle finger phalanx distal joint.
      HAND_JOINT_MIDDLE_FINGER_PHALANX_DISTAL,
      --  Middle finger tip joint.
      HAND_JOINT_MIDDLE_FINGER_TIP,
      --  Ring finger metacarpal joint.
      HAND_JOINT_RING_FINGER_METACARPAL,
      --  Ring finger phalanx proximal joint.
      HAND_JOINT_RING_FINGER_PHALANX_PROXIMAL,
      --  Ring finger phalanx intermediate joint.
      HAND_JOINT_RING_FINGER_PHALANX_INTERMEDIATE,
      --  Ring finger phalanx distal joint.
      HAND_JOINT_RING_FINGER_PHALANX_DISTAL,
      --  Ring finger tip joint.
      HAND_JOINT_RING_FINGER_TIP,
      --  Pinky finger metacarpal joint.
      HAND_JOINT_PINKY_FINGER_METACARPAL,
      --  Pinky finger phalanx proximal joint.
      HAND_JOINT_PINKY_FINGER_PHALANX_PROXIMAL,
      --  Pinky finger phalanx intermediate joint.
      HAND_JOINT_PINKY_FINGER_PHALANX_INTERMEDIATE,
      --  Pinky finger phalanx distal joint.
      HAND_JOINT_PINKY_FINGER_PHALANX_DISTAL,
      --  Pinky finger tip joint.
      HAND_JOINT_PINKY_FINGER_TIP,
      --  Represents the size of the HandJoint enum.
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
   --  The hand joint's orientation data is valid.
   HAND_JOINT_FLAG_ORIENTATION_VALID      : constant HandJointFlags := 1;
   --  The hand joint's orientation is actively tracked. May not be set if tracking has been temporarily lost.
   HAND_JOINT_FLAG_ORIENTATION_TRACKED    : constant HandJointFlags := 2;
   --  The hand joint's position data is valid.
   HAND_JOINT_FLAG_POSITION_VALID         : constant HandJointFlags := 4;
   --  The hand joint's position is actively tracked. May not be set if tracking has been temporarily lost.
   HAND_JOINT_FLAG_POSITION_TRACKED       : constant HandJointFlags := 8;
   --  The hand joint's linear velocity data is valid.
   HAND_JOINT_FLAG_LINEAR_VELOCITY_VALID  : constant HandJointFlags := 16;
   --  The hand joint's angular velocity data is valid.
   HAND_JOINT_FLAG_ANGULAR_VELOCITY_VALID : constant HandJointFlags := 32;

   --  A new XRHandTracker, like XRHandTracker.new () in GDScript.
   function Create return XRHandTracker'Class;

   --  If true, the hand tracking data is valid.
   procedure Set_Has_Tracking_Data (Self : Godot.XRHandTracker.XRHandTracker; Has_Data : Boolean);

   --  If true, the hand tracking data is valid.
   function Get_Has_Tracking_Data (Self : Godot.XRHandTracker.XRHandTracker) return Boolean;

   --  The source of the hand tracking data.
   procedure Set_Hand_Tracking_Source
     (Self   : Godot.XRHandTracker.XRHandTracker;
      Source : Godot.XRHandTracker.HandTrackingSource);

   --  The source of the hand tracking data.
   function Get_Hand_Tracking_Source
     (Self : Godot.XRHandTracker.XRHandTracker) return Godot.XRHandTracker.HandTrackingSource;

   --  Sets flags about the validity of the tracking data for the given hand joint.
   procedure Set_Hand_Joint_Flags
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint;
      Flags : Godot.XRHandTracker.HandJointFlags);

   --  Returns flags about the validity of the tracking data for the given hand joint.
   function Get_Hand_Joint_Flags
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.XRHandTracker.HandJointFlags;

   --  Sets the transform for the given hand joint.
   procedure Set_Hand_Joint_Transform
     (Self      : Godot.XRHandTracker.XRHandTracker;
      Joint     : Godot.XRHandTracker.HandJoint;
      Transform : Godot.Transform3D);

   --  Returns the transform for the given hand joint.
   function Get_Hand_Joint_Transform
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Transform3D;

   --  Sets the radius of the given hand joint.
   procedure Set_Hand_Joint_Radius
     (Self   : Godot.XRHandTracker.XRHandTracker;
      Joint  : Godot.XRHandTracker.HandJoint;
      Radius : Float);

   --  Returns the radius of the given hand joint.
   function Get_Hand_Joint_Radius
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Float;

   --  Sets the linear velocity for the given hand joint.
   procedure Set_Hand_Joint_Linear_Velocity
     (Self            : Godot.XRHandTracker.XRHandTracker;
      Joint           : Godot.XRHandTracker.HandJoint;
      Linear_Velocity : Godot.Vector3);

   --  Returns the linear velocity for the given hand joint.
   function Get_Hand_Joint_Linear_Velocity
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Vector3;

   --  Sets the angular velocity for the given hand joint.
   procedure Set_Hand_Joint_Angular_Velocity
     (Self             : Godot.XRHandTracker.XRHandTracker;
      Joint            : Godot.XRHandTracker.HandJoint;
      Angular_Velocity : Godot.Vector3);

   --  Returns the angular velocity for the given hand joint.
   function Get_Hand_Joint_Angular_Velocity
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Vector3;

   --  Make Extended, an Ada type derived from XRHandTracker, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRHandTracker.XRHandTracker with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "XRHandTracker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRHandTracker;
