--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRPositionalTracker;
limited with Godot.OpenXRStructureBase;

package Godot.OpenXRSpatialEntityTracker is

   --  Base class for Positional trackers managed by OpenXR's spatial entity extensions.
   --
   --  These are trackers created and managed by OpenXR's spatial entity extensions that give access to specific
   --  data related to OpenXR's spatial entities. They will always be of type TRACKER_ANCHOR.
   type OpenXRSpatialEntityTracker is new Godot.XRPositionalTracker.XRPositionalTracker with null record;

   type EntityTrackingState is
      --  This anchor has stopped tracking.
     (ENTITY_TRACKING_STATE_STOPPED,
      --  Tracking is currently paused.
      ENTITY_TRACKING_STATE_PAUSED,
      --  This anchor is currently being tracked.
      ENTITY_TRACKING_STATE_TRACKING);
   for EntityTrackingState use
     (ENTITY_TRACKING_STATE_STOPPED => 1,
      ENTITY_TRACKING_STATE_PAUSED => 2,
      ENTITY_TRACKING_STATE_TRACKING => 3);
   for EntityTrackingState'Size use 64;

   --  A new OpenXRSpatialEntityTracker, like OpenXRSpatialEntityTracker.new () in GDScript.
   function Create return OpenXRSpatialEntityTracker'Class;

   --  Sets the spatial context used to create this tracker.
   procedure Set_Spatial_Context
     (Self            : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Spatial_Context : Godot.RID);

   --  Gets the spatial context used to create this OpenXRSpatialEntityTracker.
   function Get_Spatial_Context (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker) return Godot.RID;

   --  The spatial entity associated with this tracker.
   procedure Set_Entity (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker; Entity : Godot.RID);

   --  The spatial entity associated with this tracker.
   function Get_Entity (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker) return Godot.RID;

   --  The spatial tracking state for this tracker.
   procedure Set_Spatial_Tracking_State
     (Self                   : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Spatial_Tracking_State : Godot.OpenXRSpatialEntityTracker.EntityTrackingState);

   --  The spatial tracking state for this tracker.
   function Get_Spatial_Tracking_State
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker)
     return Godot.OpenXRSpatialEntityTracker.EntityTrackingState;

   --  Gets the head OpenXRStructureBase in the next-chain.
   --  See also Add_Next and Remove_Next.
   function Get_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker)
     return Godot.OpenXRStructureBase.OpenXRStructureBase'Class;

   --  Adds a new OpenXRStructureBase to the next-chain.
   --  Get_Next will return this Next until either Add_Next is called again or it's removed in Remove_Next.
   procedure Add_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Next : Godot.OpenXRStructureBase.OpenXRStructureBase'Class);

   --  Removes a Next object previously added in Add_Next from the next-chain.
   procedure Remove_Next
     (Self : Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker;
      Next : Godot.OpenXRStructureBase.OpenXRStructureBase'Class);

   --  Make Extended, an Ada type derived from OpenXRSpatialEntityTracker, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker with private;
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
        (Extended, Name, "OpenXRSpatialEntityTracker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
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

end Godot.OpenXRSpatialEntityTracker;
