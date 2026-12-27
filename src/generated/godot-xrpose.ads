--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.XRPose is

   --  This object contains all data related to a pose on a tracked object.
   --
   --  XR runtimes often identify multiple locations on devices such as controllers that are spatially tracked.
   --  Orientation, location, linear velocity and angular velocity are all provided for each pose by the XR
   --  runtime. This object contains this state of a pose.
   type XRPose is new Godot.RefCounted.RefCounted with null record;

   type TrackingConfidence is
      --  No tracking information is available for this pose.
     (XR_TRACKING_CONFIDENCE_NONE,
      --  Tracking information may be inaccurate or estimated. For example, with inside out tracking this
      --  would indicate a controller may be (partially) obscured.
      XR_TRACKING_CONFIDENCE_LOW,
      --  Tracking information is considered accurate and up to date.
      XR_TRACKING_CONFIDENCE_HIGH);
   for TrackingConfidence use
     (XR_TRACKING_CONFIDENCE_NONE => 0,
      XR_TRACKING_CONFIDENCE_LOW => 1,
      XR_TRACKING_CONFIDENCE_HIGH => 2);
   for TrackingConfidence'Size use 64;

   --  A new XRPose, like XRPose.new () in GDScript.
   function Create return XRPose'Class;

   --  If true our tracking data is up to date. If false we're no longer receiving new tracking data and our
   --  state is whatever that last valid state was.
   procedure Set_Has_Tracking_Data (Self : Godot.XRPose.XRPose; Has_Tracking_Data : Boolean);

   --  If true our tracking data is up to date. If false we're no longer receiving new tracking data and our
   --  state is whatever that last valid state was.
   function Get_Has_Tracking_Data (Self : Godot.XRPose.XRPose) return Boolean;

   --  The name of this pose. Usually, this name is derived from an action map set up by the user. Godot also
   --  suggests some pose names that XRInterface objects are expected to implement:
   --  - root is the root location, often used for tracked objects that do not have further nodes.
   --  - aim is the tip of a controller with its orientation pointing outwards, often used for raycasts.
   --  - grip is the location where the user grips the controller.
   --  - skeleton is the root location for a hand mesh, when using hand tracking and an animated skeleton is
   --  supplied by the XR runtime.
   procedure Set_Name (Self : Godot.XRPose.XRPose; Name : Godot.StringName);

   --  The name of this pose. Usually, this name is derived from an action map set up by the user. Godot also
   --  suggests some pose names that XRInterface objects are expected to implement:
   --  - root is the root location, often used for tracked objects that do not have further nodes.
   --  - aim is the tip of a controller with its orientation pointing outwards, often used for raycasts.
   --  - grip is the location where the user grips the controller.
   --  - skeleton is the root location for a hand mesh, when using hand tracking and an animated skeleton is
   --  supplied by the XR runtime.
   function Get_Name (Self : Godot.XRPose.XRPose) return Godot.StringName;

   --  The transform containing the original and transform as reported by the XR runtime.
   procedure Set_Transform (Self : Godot.XRPose.XRPose; Transform : Godot.Transform3D);

   --  The transform containing the original and transform as reported by the XR runtime.
   function Get_Transform (Self : Godot.XRPose.XRPose) return Godot.Transform3D;

   --  Returns the transform with world scale and our reference frame applied. This is the transform used to
   --  position XRNode3D objects.
   function Get_Adjusted_Transform (Self : Godot.XRPose.XRPose) return Godot.Transform3D;

   --  The linear velocity of this pose.
   procedure Set_Linear_Velocity (Self : Godot.XRPose.XRPose; Velocity : Godot.Vector3);

   --  The linear velocity of this pose.
   function Get_Linear_Velocity (Self : Godot.XRPose.XRPose) return Godot.Vector3;

   --  The angular velocity for this pose.
   procedure Set_Angular_Velocity (Self : Godot.XRPose.XRPose; Velocity : Godot.Vector3);

   --  The angular velocity for this pose.
   function Get_Angular_Velocity (Self : Godot.XRPose.XRPose) return Godot.Vector3;

   --  The tracking confidence for this pose, provides insight on how accurate the spatial positioning of this
   --  record is.
   procedure Set_Tracking_Confidence
     (Self                : Godot.XRPose.XRPose;
      Tracking_Confidence : Godot.XRPose.TrackingConfidence);

   --  The tracking confidence for this pose, provides insight on how accurate the spatial positioning of this
   --  record is.
   function Get_Tracking_Confidence (Self : Godot.XRPose.XRPose) return Godot.XRPose.TrackingConfidence;

   --  Make Extended, an Ada type derived from XRPose, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRPose.XRPose with private;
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
        (Extended, Name, "XRPose", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.XRPose;
