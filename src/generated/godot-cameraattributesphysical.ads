--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.CameraAttributes;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;

package Godot.CameraAttributesPhysical is

   --  Physically-based camera settings.
   --
   --  CameraAttributesPhysical is used to set rendering settings based on a physically-based camera's settings.
   --  It is responsible for exposure, auto-exposure, and depth of field.
   --  When used in a WorldEnvironment, it provides default settings for exposure, auto-exposure, and depth of
   --  field that will be used by all cameras without their own CameraAttributes, including the editor camera.
   --  When used in a Camera3D, it will override any CameraAttributes set in the WorldEnvironment and will
   --  override the Camera3D's Camera3D.far, Camera3D.near, Camera3D.fov, and Camera3D.keep_aspect properties.
   --  When used in VoxelGI or LightmapGI, only the exposure settings will be used.
   --  The default values are intended for use in an outdoor environment; tips for values to use in an indoor
   --  environment can be found in each setting's documentation.
   --  Note: Depth of field blur is only supported in the Forward+ and Mobile rendering methods, not
   --  Compatibility.
   --  Note: Auto-exposure is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   type CameraAttributesPhysical is new Godot.CameraAttributes.CameraAttributes with null record;

   --  A new CameraAttributesPhysical, like CameraAttributesPhysical.new () in GDScript.
   function Create return CameraAttributesPhysical'Class;

   --  Size of the aperture of the camera, measured in f-stops. An f-stop is a unitless ratio between the focal
   --  length of the camera and the diameter of the aperture. A high aperture setting will result in a smaller
   --  aperture which leads to a dimmer image and sharper focus. A low aperture results in a wide aperture which
   --  lets in more light resulting in a brighter, less-focused image. Default is appropriate for outdoors at
   --  daytime (i.e. for use with a default DirectionalLight3D), for indoor lighting, a value between 2 and 4 is
   --  more appropriate.
   --  Only available when ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled.
   procedure Set_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Aperture : Float);

   --  Size of the aperture of the camera, measured in f-stops. An f-stop is a unitless ratio between the focal
   --  length of the camera and the diameter of the aperture. A high aperture setting will result in a smaller
   --  aperture which leads to a dimmer image and sharper focus. A low aperture results in a wide aperture which
   --  lets in more light resulting in a brighter, less-focused image. Default is appropriate for outdoors at
   --  daytime (i.e. for use with a default DirectionalLight3D), for indoor lighting, a value between 2 and 4 is
   --  more appropriate.
   --  Only available when ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled.
   function Get_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Time for shutter to open and close, evaluated as 1 / shutter_speed seconds. A higher value will allow less
   --  light (leading to a darker image), while a lower value will allow more light (leading to a brighter
   --  image).
   --  Only available when ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled.
   procedure Set_Shutter_Speed
     (Self          : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Shutter_Speed : Float);

   --  Time for shutter to open and close, evaluated as 1 / shutter_speed seconds. A higher value will allow less
   --  light (leading to a darker image), while a lower value will allow more light (leading to a brighter
   --  image).
   --  Only available when ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled.
   function Get_Shutter_Speed (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Distance between camera lens and camera aperture, measured in millimeters. Controls field of view and
   --  depth of field. A larger focal length will result in a smaller field of view and a narrower depth of field
   --  meaning fewer objects will be in focus. A smaller focal length will result in a wider field of view and a
   --  larger depth of field meaning more objects will be in focus. When attached to a Camera3D as its
   --  Camera3D.attributes, it will override the Camera3D.fov property and the Camera3D.keep_aspect property.
   procedure Set_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Focal_Length : Float);

   --  Distance between camera lens and camera aperture, measured in millimeters. Controls field of view and
   --  depth of field. A larger focal length will result in a smaller field of view and a narrower depth of field
   --  meaning fewer objects will be in focus. A smaller focal length will result in a wider field of view and a
   --  larger depth of field meaning more objects will be in focus. When attached to a Camera3D as its
   --  Camera3D.attributes, it will override the Camera3D.fov property and the Camera3D.keep_aspect property.
   function Get_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Distance from camera of object that will be in focus, measured in meters. Internally this will be clamped
   --  to be at least 1 millimeter larger than frustum_focal_length.
   procedure Set_Focus_Distance
     (Self           : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Focus_Distance : Float);

   --  Distance from camera of object that will be in focus, measured in meters. Internally this will be clamped
   --  to be at least 1 millimeter larger than frustum_focal_length.
   function Get_Focus_Distance (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Override value for Camera3D.near. Used internally when calculating depth of field. When attached to a
   --  Camera3D as its Camera3D.attributes, it will override the Camera3D.near property.
   procedure Set_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Near : Float);

   --  Override value for Camera3D.near. Used internally when calculating depth of field. When attached to a
   --  Camera3D as its Camera3D.attributes, it will override the Camera3D.near property.
   function Get_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Override value for Camera3D.far. Used internally when calculating depth of field. When attached to a
   --  Camera3D as its Camera3D.attributes, it will override the Camera3D.far property.
   procedure Set_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Far : Float);

   --  Override value for Camera3D.far. Used internally when calculating depth of field. When attached to a
   --  Camera3D as its Camera3D.attributes, it will override the Camera3D.far property.
   function Get_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Returns the vertical field of view that corresponds to the frustum_focal_length. This value is calculated
   --  internally whenever frustum_focal_length is changed.
   function Get_Fov (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  The maximum luminance (in EV100) used when calculating auto exposure. When calculating scene average
   --  luminance, color values will be clamped to at least this value. This limits the auto-exposure from
   --  exposing below a certain brightness, resulting in a cut off point where the scene will remain bright.
   procedure Set_Auto_Exposure_Max_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Max : Float);

   --  The maximum luminance (in EV100) used when calculating auto exposure. When calculating scene average
   --  luminance, color values will be clamped to at least this value. This limits the auto-exposure from
   --  exposing below a certain brightness, resulting in a cut off point where the scene will remain bright.
   function Get_Auto_Exposure_Max_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  The minimum luminance (in EV100) used when calculating auto exposure. When calculating scene average
   --  luminance, color values will be clamped to at least this value. This limits the auto-exposure from
   --  exposing above a certain brightness, resulting in a cut off point where the scene will remain dark.
   procedure Set_Auto_Exposure_Min_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Min : Float);

   --  The minimum luminance (in EV100) used when calculating auto exposure. When calculating scene average
   --  luminance, color values will be clamped to at least this value. This limits the auto-exposure from
   --  exposing above a certain brightness, resulting in a cut off point where the scene will remain dark.
   function Get_Auto_Exposure_Min_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Make Extended, an Ada type derived from CameraAttributesPhysical, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraAttributesPhysical.CameraAttributesPhysical with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "CameraAttributesPhysical", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CameraAttributesPhysical;
