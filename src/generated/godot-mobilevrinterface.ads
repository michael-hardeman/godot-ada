--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRInterface;

package Godot.MobileVRInterface is

   --  Generic mobile VR implementation.
   --
   --  This is a generic mobile VR implementation where you need to provide details about the phone and HMD used.
   --  It does not rely on any existing framework. This is the most basic interface we have. For the best effect,
   --  you need a mobile phone with a gyroscope and accelerometer.
   --  Note that even though there is no positional tracking, the camera will assume the headset is at a height
   --  of 1.85 meters. You can change this by setting eye_height.
   --  You can initialize this interface as follows:
   --
   --    var interface = XRServer.find_interface("Native mobile")
   --    if interface and interface.initialize():
   --        get_viewport().use_xr = true
   --
   --  Note: For Android, ProjectSettings.input_devices/sensors/enable_accelerometer,
   --  ProjectSettings.input_devices/sensors/enable_gravity,
   --  ProjectSettings.input_devices/sensors/enable_gyroscope and
   --  ProjectSettings.input_devices/sensors/enable_magnetometer must be enabled.
   type MobileVRInterface is new Godot.XRInterface.XRInterface with null record;

   --  A new MobileVRInterface, like MobileVRInterface.new () in GDScript.
   function Create return MobileVRInterface'Class;

   --  The height at which the camera is placed in relation to the ground (i.e. XROrigin3D node).
   procedure Set_Eye_Height (Self : Godot.MobileVRInterface.MobileVRInterface; Eye_Height : Long_Float);

   --  The height at which the camera is placed in relation to the ground (i.e. XROrigin3D node).
   function Get_Eye_Height (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   --  The interocular distance, also known as the interpupillary distance. The distance between the pupils of
   --  the left and right eye.
   procedure Set_Iod (Self : Godot.MobileVRInterface.MobileVRInterface; Iod : Long_Float);

   --  The interocular distance, also known as the interpupillary distance. The distance between the pupils of
   --  the left and right eye.
   function Get_Iod (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   --  The width of the display in centimeters.
   procedure Set_Display_Width (Self : Godot.MobileVRInterface.MobileVRInterface; Display_Width : Long_Float);

   --  The width of the display in centimeters.
   function Get_Display_Width (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   --  The distance between the display and the lenses inside of the device in centimeters.
   procedure Set_Display_To_Lens (Self : Godot.MobileVRInterface.MobileVRInterface; Display_To_Lens : Long_Float);

   --  The distance between the display and the lenses inside of the device in centimeters.
   function Get_Display_To_Lens (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   --  Set the offset rect relative to the area being rendered. A length of 1 represents the whole rendering area
   --  on that axis.
   procedure Set_Offset_Rect (Self : Godot.MobileVRInterface.MobileVRInterface; Offset_Rect : Godot.Rect2);

   --  Set the offset rect relative to the area being rendered. A length of 1 represents the whole rendering area
   --  on that axis.
   function Get_Offset_Rect (Self : Godot.MobileVRInterface.MobileVRInterface) return Godot.Rect2;

   --  The oversample setting. Because of the lens distortion we have to render our buffers at a higher
   --  resolution then the screen can natively handle. A value between 1.5 and 2.0 often provides good results
   --  but at the cost of performance.
   procedure Set_Oversample (Self : Godot.MobileVRInterface.MobileVRInterface; Oversample : Long_Float);

   --  The oversample setting. Because of the lens distortion we have to render our buffers at a higher
   --  resolution then the screen can natively handle. A value between 1.5 and 2.0 often provides good results
   --  but at the cost of performance.
   function Get_Oversample (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   --  The k1 lens factor is one of the two constants that define the strength of the lens used and directly
   --  influences the lens distortion effect.
   procedure Set_K_1 (Self : Godot.MobileVRInterface.MobileVRInterface; K : Long_Float);

   --  The k1 lens factor is one of the two constants that define the strength of the lens used and directly
   --  influences the lens distortion effect.
   function Get_K_1 (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   --  The k2 lens factor, see k1.
   procedure Set_K_2 (Self : Godot.MobileVRInterface.MobileVRInterface; K : Long_Float);

   --  The k2 lens factor, see k1.
   function Get_K_2 (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   --  The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage
   --  of screen size.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   function Get_Vrs_Min_Radius (Self : Godot.MobileVRInterface.MobileVRInterface) return Float;

   --  The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage
   --  of screen size.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   procedure Set_Vrs_Min_Radius (Self : Godot.MobileVRInterface.MobileVRInterface; Radius : Float);

   --  The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is.
   --  This improves performance at the cost of quality.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   function Get_Vrs_Strength (Self : Godot.MobileVRInterface.MobileVRInterface) return Float;

   --  The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is.
   --  This improves performance at the cost of quality.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   procedure Set_Vrs_Strength (Self : Godot.MobileVRInterface.MobileVRInterface; Strength : Float);

   --  Make Extended, an Ada type derived from MobileVRInterface, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MobileVRInterface.MobileVRInterface with private;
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
        (Extended, Name, "MobileVRInterface", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MobileVRInterface;
