--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.OpenXRSpatialCapabilityConfigurationBaseHeader;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.OpenXRSpatialCapabilityConfigurationAruco is

   --  Configuration header for ArUco markers.
   --
   --  Configuration header for ArUco markers. Pass this to OpenXRSpatialEntityExtension.Create_Spatial_Context
   --  to create a spatial context that can detect ArUco markers.
   type OpenXRSpatialCapabilityConfigurationAruco
     is new Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader
     with null record;

   type ArucoDict is
      --  4 by 4 pixel ArUco marker dictionary with 50 IDs.
     (ARUCO_DICT_4X4_50,
      --  4 by 4 pixel ArUco marker dictionary with 100 IDs.
      ARUCO_DICT_4X4_100,
      --  4 by 4 pixel ArUco marker dictionary with 250 IDs.
      ARUCO_DICT_4X4_250,
      --  4 by 4 pixel ArUco marker dictionary with 1000 IDs.
      ARUCO_DICT_4X4_1000,
      --  5 by 5 pixel ArUco marker dictionary with 50 IDs.
      ARUCO_DICT_5X5_50,
      --  5 by 5 pixel ArUco marker dictionary with 100 IDs.
      ARUCO_DICT_5X5_100,
      --  5 by 5 pixel ArUco marker dictionary with 250 IDs.
      ARUCO_DICT_5X5_250,
      --  5 by 5 pixel ArUco marker dictionary with 1000 IDs.
      ARUCO_DICT_5X5_1000,
      --  6 by 6 pixel ArUco marker dictionary with 50 IDs.
      ARUCO_DICT_6X6_50,
      --  6 by 6 pixel ArUco marker dictionary with 100 IDs.
      ARUCO_DICT_6X6_100,
      --  6 by 6 pixel ArUco marker dictionary with 250 IDs.
      ARUCO_DICT_6X6_250,
      --  6 by 6 pixel ArUco marker dictionary with 1000 IDs.
      ARUCO_DICT_6X6_1000,
      --  7 by 7 pixel ArUco marker dictionary with 50 IDs.
      ARUCO_DICT_7X7_50,
      --  7 by 7 pixel ArUco marker dictionary with 100 IDs.
      ARUCO_DICT_7X7_100,
      --  7 by 7 pixel ArUco marker dictionary with 250 IDs.
      ARUCO_DICT_7X7_250,
      --  7 by 7 pixel ArUco marker dictionary with 1000 IDs.
      ARUCO_DICT_7X7_1000);
   for ArucoDict use
     (ARUCO_DICT_4X4_50 => 1,
      ARUCO_DICT_4X4_100 => 2,
      ARUCO_DICT_4X4_250 => 3,
      ARUCO_DICT_4X4_1000 => 4,
      ARUCO_DICT_5X5_50 => 5,
      ARUCO_DICT_5X5_100 => 6,
      ARUCO_DICT_5X5_250 => 7,
      ARUCO_DICT_5X5_1000 => 8,
      ARUCO_DICT_6X6_50 => 9,
      ARUCO_DICT_6X6_100 => 10,
      ARUCO_DICT_6X6_250 => 11,
      ARUCO_DICT_6X6_1000 => 12,
      ARUCO_DICT_7X7_50 => 13,
      ARUCO_DICT_7X7_100 => 14,
      ARUCO_DICT_7X7_250 => 15,
      ARUCO_DICT_7X7_1000 => 16);
   for ArucoDict'Size use 64;

   --  A new OpenXRSpatialCapabilityConfigurationAruco, like OpenXRSpatialCapabilityConfigurationAruco.new () in
   --  GDScript.
   function Create return OpenXRSpatialCapabilityConfigurationAruco'Class;

   --  Returns the components enabled by this configuration.
   --  Note: Only valid after this configuration was used to create a spatial context.
   function Get_Enabled_Components
     (Self : Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco)
     return Godot.PackedInt64Array;

   --  Dictionary to use to decode ArUco markers.
   --  Note: Must be set before using this configuration to create a spatial context.
   procedure Set_Aruco_Dict
     (Self       : Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco;
      Aruco_Dict : Godot.OpenXRSpatialCapabilityConfigurationAruco.ArucoDict);

   --  Dictionary to use to decode ArUco markers.
   --  Note: Must be set before using this configuration to create a spatial context.
   function Get_Aruco_Dict
     (Self : Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco)
     return Godot.OpenXRSpatialCapabilityConfigurationAruco.ArucoDict;

   --  Make Extended, an Ada type derived from OpenXRSpatialCapabilityConfigurationAruco, a new Godot class named
   --  Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out
   --  the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended
        is new Godot.OpenXRSpatialCapabilityConfigurationAruco.OpenXRSpatialCapabilityConfigurationAruco with private;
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
      --  Return true if this object contains a valid configuration that can be retrieved when calling
      --  Get_Configuration. (Godot's _has_valid_configuration; in full:
      --  Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.Extension)
      Has_Valid_Configuration :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Return a pointer (encoded as an int64_t) to a struct holding the spatial capability configuration
      --  data. The memory for this struct should remain accessible as long as this object remains
      --  instantiated. (Godot's _get_configuration; in full:
      --  Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.Extension)
      Get_Configuration :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "OpenXRSpatialCapabilityConfigurationAruco", Runs_In_Editor, Notification, Is_Abstract,
          Is_Virtual, Icon, Image,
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

end Godot.OpenXRSpatialCapabilityConfigurationAruco;
