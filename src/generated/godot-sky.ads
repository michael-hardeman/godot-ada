--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Material;

package Godot.Sky is

   --  Defines a 3D environment's background by using a Material.
   --
   --  The Sky class uses a Material to render a 3D environment's background and the light it emits by updating
   --  the reflection/radiance cubemaps.
   type Sky is new Godot.Resource.Resource with null record;

   type RadianceSize is
      --  Radiance texture size is 32x32 pixels.
     (RADIANCE_SIZE_32,
      --  Radiance texture size is 64x64 pixels.
      RADIANCE_SIZE_64,
      --  Radiance texture size is 128x128 pixels.
      RADIANCE_SIZE_128,
      --  Radiance texture size is 256x256 pixels.
      RADIANCE_SIZE_256,
      --  Radiance texture size is 512x512 pixels.
      RADIANCE_SIZE_512,
      --  Radiance texture size is 1024x1024 pixels.
      RADIANCE_SIZE_1024,
      --  Radiance texture size is 2048x2048 pixels.
      RADIANCE_SIZE_2048,
      --  Represents the size of the RadianceSize enum.
      RADIANCE_SIZE_MAX);
   for RadianceSize use
     (RADIANCE_SIZE_32 => 0,
      RADIANCE_SIZE_64 => 1,
      RADIANCE_SIZE_128 => 2,
      RADIANCE_SIZE_256 => 3,
      RADIANCE_SIZE_512 => 4,
      RADIANCE_SIZE_1024 => 5,
      RADIANCE_SIZE_2048 => 6,
      RADIANCE_SIZE_MAX => 7);
   for RadianceSize'Size use 64;

   type ProcessMode is
      --  Automatically selects the appropriate process mode based on your sky shader. If your shader uses
      --  TIME or POSITION, this will use PROCESS_MODE_REALTIME. If your shader uses any of the LIGHT_*
      --  variables or any custom uniforms, this uses PROCESS_MODE_INCREMENTAL. Otherwise, this defaults to
      --  PROCESS_MODE_QUALITY.
     (PROCESS_MODE_AUTOMATIC,
      --  Uses high quality importance sampling to process the radiance map. In general, this results in much
      --  higher quality than PROCESS_MODE_REALTIME but takes much longer to generate. This should not be used
      --  if you plan on changing the sky at runtime. If you are finding that the reflection is not blurry
      --  enough and is showing sparkles or fireflies, try increasing
      --  ProjectSettings.rendering/reflections/sky_reflections/ggx_samples.
      PROCESS_MODE_QUALITY,
      --  Uses the same high quality importance sampling to process the radiance map as PROCESS_MODE_QUALITY,
      --  but updates over several frames. The number of frames is determined by
      --  ProjectSettings.rendering/reflections/sky_reflections/roughness_layers. Use this when you need
      --  highest quality radiance maps, but have a sky that updates slowly.
      PROCESS_MODE_INCREMENTAL,
      --  Uses the fast filtering algorithm to process the radiance map. In general this results in lower
      --  quality, but substantially faster run times. If you need better quality, but still need to update
      --  the sky every frame, consider turning on
      --  ProjectSettings.rendering/reflections/sky_reflections/fast_filter_high_quality.
      --  Note: The fast filtering algorithm is limited to 256x256 cubemaps, so radiance_size must be set to
      --  RADIANCE_SIZE_256. Otherwise, a warning is printed and the overridden radiance size is ignored.
      PROCESS_MODE_REALTIME);
   for ProcessMode use
     (PROCESS_MODE_AUTOMATIC => 0,
      PROCESS_MODE_QUALITY => 1,
      PROCESS_MODE_INCREMENTAL => 2,
      PROCESS_MODE_REALTIME => 3);
   for ProcessMode'Size use 64;

   --  A new Sky, like Sky.new () in GDScript.
   function Create return Sky'Class;

   --  The Sky's radiance map size. The higher the radiance map size, the more detailed the lighting from the Sky
   --  will be.
   --  Note: Some hardware will have trouble with higher radiance sizes, especially RADIANCE_SIZE_512 and above.
   --  Only use such high values on high-end hardware.
   procedure Set_Radiance_Size (Self : Godot.Sky.Sky; Size : Godot.Sky.RadianceSize);

   --  The Sky's radiance map size. The higher the radiance map size, the more detailed the lighting from the Sky
   --  will be.
   --  Note: Some hardware will have trouble with higher radiance sizes, especially RADIANCE_SIZE_512 and above.
   --  Only use such high values on high-end hardware.
   function Get_Radiance_Size (Self : Godot.Sky.Sky) return Godot.Sky.RadianceSize;

   --  The method for generating the radiance map from the sky. The radiance map is a cubemap with increasingly
   --  blurry versions of the sky corresponding to different levels of roughness. Radiance maps can be expensive
   --  to calculate.
   procedure Set_Process_Mode (Self : Godot.Sky.Sky; Mode : Godot.Sky.ProcessMode);

   --  The method for generating the radiance map from the sky. The radiance map is a cubemap with increasingly
   --  blurry versions of the sky corresponding to different levels of roughness. Radiance maps can be expensive
   --  to calculate.
   function Get_Process_Mode (Self : Godot.Sky.Sky) return Godot.Sky.ProcessMode;

   --  Material used to draw the background. Can be PanoramaSkyMaterial, ProceduralSkyMaterial,
   --  PhysicalSkyMaterial, or even a ShaderMaterial if you want to use your own custom shader.
   procedure Set_Material (Self : Godot.Sky.Sky; Material_Value : Godot.Material.Material'Class);

   --  Material used to draw the background. Can be PanoramaSkyMaterial, ProceduralSkyMaterial,
   --  PhysicalSkyMaterial, or even a ShaderMaterial if you want to use your own custom shader.
   function Get_Material (Self : Godot.Sky.Sky) return Godot.Material.Material'Class;

   --  Make Extended, an Ada type derived from Sky, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Sky.Sky with private;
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
        (Extended, Name, "Sky", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Sky;
