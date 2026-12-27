--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.OpenXRAction;

package Godot.OpenXRInteractionProfileMetadata is

   --  Meta class registering supported devices in OpenXR.
   --
   --  This class allows OpenXR core and extensions to register metadata relating to supported interaction
   --  devices such as controllers, trackers, haptic devices, etc. It is primarily used by the action map editor
   --  and to sanitize any action map by removing extension-dependent entries when applicable.
   type OpenXRInteractionProfileMetadata is new Godot.Object.Object with null record;

   --  A new OpenXRInteractionProfileMetadata, like OpenXRInteractionProfileMetadata.new () in GDScript.
   function Create return OpenXRInteractionProfileMetadata'Class;

   --  Allows for renaming old interaction profile paths to new paths in order to load and process older action
   --  maps.
   procedure Register_Profile_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString);

   --  Allows for renaming old input/output paths to new paths in order to load and process older action maps.
   procedure Register_Path_Rename
     (Self     : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Old_Name : Godot.GString;
      New_Name : Godot.GString);

   --  Registers a top level path to which profiles can be bound. For instance /user/hand/left refers to the bind
   --  point for the player's left hand. Extensions can register additional top level paths, for instance a
   --  haptic vest extension might register /user/body/vest.
   --  Display_Name is the name shown to the user. Openxr_Path is the top level path being registered.
   --  Openxr_Extension_Names is optional and ensures the top level path is only used if the specified extension
   --  is available/enabled.
   --  When a top level path ends up being bound by OpenXR, an XRPositionalTracker is instantiated to manage the
   --  state of the device.
   procedure Register_Top_Level_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString);

   --  Registers an interaction profile using its OpenXR designation (e.g.
   --  /interaction_profiles/khr/simple_controller is the profile for OpenXR's simple controller profile).
   --  Display_Name is the description shown to the user. Openxr_Path is the interaction profile path being
   --  registered. Openxr_Extension_Names optionally restricts this profile to the given extension being
   --  enabled/available. If the extension is not available, the profile and all related entries used in an
   --  action map are filtered out.
   procedure Register_Interaction_Profile
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Display_Name           : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString);

   --  Registers an input/output path for the given Interaction_Profile. The profile should previously have been
   --  registered using Register_Interaction_Profile. Display_Name is the description shown to the user.
   --  Toplevel_Path specifies the bind path this input/output can be bound to (e.g. /user/hand/left or
   --  /user/hand/right). Openxr_Path is the action input/output being registered (e.g.
   --  /user/hand/left/input/aim/pose). Openxr_Extension_Names restricts this input/output to an
   --  enabled/available extension, this doesn't need to repeat the extension on the profile but relates to
   --  overlapping extension (e.g. XR_EXT_palm_pose that introduces .../input/palm_ext/pose input paths).
   --  Action_Type defines the type of input or output provided by OpenXR.
   procedure Register_Io_Path
     (Self                   : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata;
      Interaction_Profile    : Godot.GString;
      Display_Name           : Godot.GString;
      Toplevel_Path          : Godot.GString;
      Openxr_Path            : Godot.GString;
      Openxr_Extension_Names : Godot.GString;
      Action_Type            : Godot.OpenXRAction.ActionType);

   --  Make Extended, an Ada type derived from OpenXRInteractionProfileMetadata, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata with private;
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
        (Extended, Name, "OpenXRInteractionProfileMetadata", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
          Icon, Image,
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

end Godot.OpenXRInteractionProfileMetadata;
