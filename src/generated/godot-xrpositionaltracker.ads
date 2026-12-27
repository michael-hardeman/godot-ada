--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRTracker;
limited with Godot.XRPose;

package Godot.XRPositionalTracker is

   --  A tracked object.
   --
   --  An instance of this object represents a device that is tracked, such as a controller or anchor point. HMDs
   --  aren't represented here as they are handled internally.
   --  As controllers are turned on and the XRInterface detects them, instances of this object are automatically
   --  added to this list of active tracking objects accessible through the XRServer.
   --  The XRNode3D and XRAnchor3D both consume objects of this type and should be used in your project. The
   --  positional trackers are just under-the-hood objects that make this all work. These are mostly exposed so
   --  that GDExtension-based interfaces can interact with them.
   type XRPositionalTracker is new Godot.XRTracker.XRTracker with null record;

   type TrackerHand is
      --  The hand this tracker is held in is unknown or not applicable.
     (TRACKER_HAND_UNKNOWN,
      --  This tracker is the left hand controller.
      TRACKER_HAND_LEFT,
      --  This tracker is the right hand controller.
      TRACKER_HAND_RIGHT,
      --  Represents the size of the TrackerHand enum.
      TRACKER_HAND_MAX);
   for TrackerHand use
     (TRACKER_HAND_UNKNOWN => 0,
      TRACKER_HAND_LEFT => 1,
      TRACKER_HAND_RIGHT => 2,
      TRACKER_HAND_MAX => 3);
   for TrackerHand'Size use 64;

   --  A new XRPositionalTracker, like XRPositionalTracker.new () in GDScript.
   function Create return XRPositionalTracker'Class;

   --  The profile associated with this tracker, interface dependent but will indicate the type of controller
   --  being tracked.
   function Get_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.GString;

   --  The profile associated with this tracker, interface dependent but will indicate the type of controller
   --  being tracked.
   procedure Set_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker; Profile : Godot.GString);

   --  Defines which hand this tracker relates to.
   function Get_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.XRPositionalTracker.TrackerHand;

   --  Defines which hand this tracker relates to.
   procedure Set_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Hand : Godot.XRPositionalTracker.TrackerHand);

   --  Returns true if the tracker is available and is currently tracking the bound Name pose.
   function Has_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName) return Boolean;

   --  Returns the current XRPose state object for the bound Name pose.
   function Get_Pose
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.XRPose.XRPose'Class;

   --  Marks this pose as invalid, we don't clear the last reported state but it allows users to decide if
   --  trackers need to be hidden if we lose tracking or just remain at their last known position.
   procedure Invalidate_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName);

   --  Sets the transform, linear velocity, angular velocity and tracking confidence for the given pose. This
   --  method is called by an XRInterface implementation and should not be used directly.
   procedure Set_Pose
     (Self                : Godot.XRPositionalTracker.XRPositionalTracker;
      Name                : Godot.StringName;
      Transform           : Godot.Transform3D;
      Linear_Velocity     : Godot.Vector3;
      Angular_Velocity    : Godot.Vector3;
      Tracking_Confidence : Godot.XRPose.TrackingConfidence);

   --  Returns an input for this tracker. It can return a boolean, float or Vector2 value depending on whether
   --  the input is a button, trigger or thumbstick/thumbpad.
   function Get_Input
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.Variant;

   --  Changes the value for the given input. This method is called by an XRInterface implementation and should
   --  not be used directly.
   procedure Set_Input
     (Self  : Godot.XRPositionalTracker.XRPositionalTracker;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Make Extended, an Ada type derived from XRPositionalTracker, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRPositionalTracker.XRPositionalTracker with private;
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
        (Extended, Name, "XRPositionalTracker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.XRPositionalTracker;
