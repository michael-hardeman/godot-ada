--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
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
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "XRPositionalTracker", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRPositionalTracker;
