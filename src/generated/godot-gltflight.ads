--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Light3D;

package Godot.GLTFLight is

   --  Represents a glTF light.
   --
   --  Represents a light as defined by the KHR_lights_punctual glTF extension.
   type GLTFLight is new Godot.Resource.Resource with null record;

   --  A new GLTFLight, like GLTFLight.new () in GDScript.
   function Create return GLTFLight'Class;

   --  Create a new GLTFLight instance from the given Godot Light3D node.
   function From_Node (Light_Node : Godot.Light3D.Light3D'Class) return Godot.GLTFLight.GLTFLight'Class;

   --  Converts this GLTFLight instance into a Godot Light3D node.
   function To_Node (Self : Godot.GLTFLight.GLTFLight) return Godot.Light3D.Light3D'Class;

   --  Creates a new GLTFLight instance by parsing the given Dictionary.
   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFLight.GLTFLight'Class;

   --  Serializes this GLTFLight instance into a Dictionary.
   function To_Dictionary (Self : Godot.GLTFLight.GLTFLight) return Godot.Dictionary;

   --  The Color of the light in linear space. Defaults to white. A black color causes the light to have no
   --  effect.
   --  This value is linear to match glTF, but will be converted to nonlinear sRGB when creating a Godot Light3D
   --  node upon import, or converted to linear when exporting a Godot Light3D to glTF.
   function Get_Color (Self : Godot.GLTFLight.GLTFLight) return Godot.Color;

   --  The Color of the light in linear space. Defaults to white. A black color causes the light to have no
   --  effect.
   --  This value is linear to match glTF, but will be converted to nonlinear sRGB when creating a Godot Light3D
   --  node upon import, or converted to linear when exporting a Godot Light3D to glTF.
   procedure Set_Color (Self : Godot.GLTFLight.GLTFLight; Color_Value : Godot.Color);

   --  The intensity of the light. This is expressed in candelas (lumens per steradian) for point and spot
   --  lights, and lux (lumens per m2) for directional lights. When creating a Godot light, this value is
   --  converted to a unitless multiplier.
   function Get_Intensity (Self : Godot.GLTFLight.GLTFLight) return Float;

   --  The intensity of the light. This is expressed in candelas (lumens per steradian) for point and spot
   --  lights, and lux (lumens per m2) for directional lights. When creating a Godot light, this value is
   --  converted to a unitless multiplier.
   procedure Set_Intensity (Self : Godot.GLTFLight.GLTFLight; Intensity : Float);

   --  The type of the light. The values accepted by Godot are "point", "spot", and "directional", which
   --  correspond to Godot's OmniLight3D, SpotLight3D, and DirectionalLight3D respectively.
   function Get_Light_Type (Self : Godot.GLTFLight.GLTFLight) return Godot.GString;

   --  The type of the light. The values accepted by Godot are "point", "spot", and "directional", which
   --  correspond to Godot's OmniLight3D, SpotLight3D, and DirectionalLight3D respectively.
   procedure Set_Light_Type (Self : Godot.GLTFLight.GLTFLight; Light_Type : Godot.GString);

   --  The range of the light, beyond which the light has no effect. glTF lights with no range defined behave
   --  like physical lights (which have infinite range). When creating a Godot light, the range is clamped to
   --  4096.0.
   function Get_Range (Self : Godot.GLTFLight.GLTFLight) return Float;

   --  The range of the light, beyond which the light has no effect. glTF lights with no range defined behave
   --  like physical lights (which have infinite range). When creating a Godot light, the range is clamped to
   --  4096.0.
   procedure Set_Range (Self : Godot.GLTFLight.GLTFLight; Range_Value : Float);

   --  The inner angle of the cone in a spotlight. Must be less than or equal to the outer cone angle.
   --  Within this angle, the light is at full brightness. Between the inner and outer cone angles, there is a
   --  transition from full brightness to zero brightness. When creating a Godot SpotLight3D, the ratio between
   --  the inner and outer cone angles is used to calculate the attenuation of the light.
   function Get_Inner_Cone_Angle (Self : Godot.GLTFLight.GLTFLight) return Float;

   --  The inner angle of the cone in a spotlight. Must be less than or equal to the outer cone angle.
   --  Within this angle, the light is at full brightness. Between the inner and outer cone angles, there is a
   --  transition from full brightness to zero brightness. When creating a Godot SpotLight3D, the ratio between
   --  the inner and outer cone angles is used to calculate the attenuation of the light.
   procedure Set_Inner_Cone_Angle (Self : Godot.GLTFLight.GLTFLight; Inner_Cone_Angle : Float);

   --  The outer angle of the cone in a spotlight. Must be greater than or equal to the inner angle.
   --  At this angle, the light drops off to zero brightness. Between the inner and outer cone angles, there is a
   --  transition from full brightness to zero brightness. If this angle is a half turn, then the spotlight emits
   --  in all directions. When creating a Godot SpotLight3D, the outer cone angle is used as the angle of the
   --  spotlight.
   function Get_Outer_Cone_Angle (Self : Godot.GLTFLight.GLTFLight) return Float;

   --  The outer angle of the cone in a spotlight. Must be greater than or equal to the inner angle.
   --  At this angle, the light drops off to zero brightness. Between the inner and outer cone angles, there is a
   --  transition from full brightness to zero brightness. If this angle is a half turn, then the spotlight emits
   --  in all directions. When creating a Godot SpotLight3D, the outer cone angle is used as the angle of the
   --  spotlight.
   procedure Set_Outer_Cone_Angle (Self : Godot.GLTFLight.GLTFLight; Outer_Cone_Angle : Float);

   function Get_Additional_Data
     (Self           : Godot.GLTFLight.GLTFLight;
      Extension_Name : Godot.StringName) return Godot.Variant;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFLight.GLTFLight;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant);

   --  Make Extended, an Ada type derived from GLTFLight, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFLight.GLTFLight with private;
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
        (Extended, Name, "GLTFLight", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GLTFLight;
