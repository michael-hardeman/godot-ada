--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Sky;
limited with Godot.Texture;

package Godot.Environment is

   type Environment is new Godot.Resource.Resource with null record;

   type BGMode is
     (BG_CLEAR_COLOR,
      BG_COLOR,
      BG_SKY,
      BG_CANVAS,
      BG_KEEP,
      BG_CAMERA_FEED,
      BG_MAX);
   for BGMode use
     (BG_CLEAR_COLOR => 0,
      BG_COLOR => 1,
      BG_SKY => 2,
      BG_CANVAS => 3,
      BG_KEEP => 4,
      BG_CAMERA_FEED => 5,
      BG_MAX => 6);
   for BGMode'Size use 64;

   type AmbientSource is
     (AMBIENT_SOURCE_BG,
      AMBIENT_SOURCE_DISABLED,
      AMBIENT_SOURCE_COLOR,
      AMBIENT_SOURCE_SKY);
   for AmbientSource use
     (AMBIENT_SOURCE_BG => 0,
      AMBIENT_SOURCE_DISABLED => 1,
      AMBIENT_SOURCE_COLOR => 2,
      AMBIENT_SOURCE_SKY => 3);
   for AmbientSource'Size use 64;

   type ReflectionSource is
     (REFLECTION_SOURCE_BG,
      REFLECTION_SOURCE_DISABLED,
      REFLECTION_SOURCE_SKY);
   for ReflectionSource use
     (REFLECTION_SOURCE_BG => 0,
      REFLECTION_SOURCE_DISABLED => 1,
      REFLECTION_SOURCE_SKY => 2);
   for ReflectionSource'Size use 64;

   type ToneMapper is
     (TONE_MAPPER_LINEAR,
      TONE_MAPPER_REINHARDT,
      TONE_MAPPER_FILMIC,
      TONE_MAPPER_ACES,
      TONE_MAPPER_AGX);
   for ToneMapper use
     (TONE_MAPPER_LINEAR => 0,
      TONE_MAPPER_REINHARDT => 1,
      TONE_MAPPER_FILMIC => 2,
      TONE_MAPPER_ACES => 3,
      TONE_MAPPER_AGX => 4);
   for ToneMapper'Size use 64;

   type GlowBlendMode is
     (GLOW_BLEND_MODE_ADDITIVE,
      GLOW_BLEND_MODE_SCREEN,
      GLOW_BLEND_MODE_SOFTLIGHT,
      GLOW_BLEND_MODE_REPLACE,
      GLOW_BLEND_MODE_MIX);
   for GlowBlendMode use
     (GLOW_BLEND_MODE_ADDITIVE => 0,
      GLOW_BLEND_MODE_SCREEN => 1,
      GLOW_BLEND_MODE_SOFTLIGHT => 2,
      GLOW_BLEND_MODE_REPLACE => 3,
      GLOW_BLEND_MODE_MIX => 4);
   for GlowBlendMode'Size use 64;

   type FogMode is
     (FOG_MODE_EXPONENTIAL,
      FOG_MODE_DEPTH);
   for FogMode use
     (FOG_MODE_EXPONENTIAL => 0,
      FOG_MODE_DEPTH => 1);
   for FogMode'Size use 64;

   type SDFGIYScale is
     (SDFGI_Y_SCALE_50_PERCENT,
      SDFGI_Y_SCALE_75_PERCENT,
      SDFGI_Y_SCALE_100_PERCENT);
   for SDFGIYScale use
     (SDFGI_Y_SCALE_50_PERCENT => 0,
      SDFGI_Y_SCALE_75_PERCENT => 1,
      SDFGI_Y_SCALE_100_PERCENT => 2);
   for SDFGIYScale'Size use 64;

   --  A new Environment, like Environment.new () in GDScript.
   function Create return Environment'Class;

   procedure Set_Background (Self : Godot.Environment.Environment; Mode : Godot.Environment.BGMode);

   function Get_Background (Self : Godot.Environment.Environment) return Godot.Environment.BGMode;

   procedure Set_Sky (Self : Godot.Environment.Environment; Sky_Value : Godot.Sky.Sky'Class);

   function Get_Sky (Self : Godot.Environment.Environment) return Godot.Sky.Sky'Class;

   procedure Set_Sky_Custom_Fov (Self : Godot.Environment.Environment; Scale : Float);

   function Get_Sky_Custom_Fov (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sky_Rotation (Self : Godot.Environment.Environment; Euler_Radians : Godot.Vector3);

   function Get_Sky_Rotation (Self : Godot.Environment.Environment) return Godot.Vector3;

   procedure Set_Bg_Color (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   function Get_Bg_Color (Self : Godot.Environment.Environment) return Godot.Color;

   procedure Set_Bg_Energy_Multiplier (Self : Godot.Environment.Environment; Energy : Float);

   function Get_Bg_Energy_Multiplier (Self : Godot.Environment.Environment) return Float;

   procedure Set_Bg_Intensity (Self : Godot.Environment.Environment; Energy : Float);

   function Get_Bg_Intensity (Self : Godot.Environment.Environment) return Float;

   procedure Set_Canvas_Max_Layer (Self : Godot.Environment.Environment; Layer : Integer);

   function Get_Canvas_Max_Layer (Self : Godot.Environment.Environment) return Integer;

   procedure Set_Camera_Feed_Id (Self : Godot.Environment.Environment; Id : Integer);

   function Get_Camera_Feed_Id (Self : Godot.Environment.Environment) return Integer;

   procedure Set_Ambient_Light_Color (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   function Get_Ambient_Light_Color (Self : Godot.Environment.Environment) return Godot.Color;

   procedure Set_Ambient_Source (Self : Godot.Environment.Environment; Source : Godot.Environment.AmbientSource);

   function Get_Ambient_Source (Self : Godot.Environment.Environment) return Godot.Environment.AmbientSource;

   procedure Set_Ambient_Light_Energy (Self : Godot.Environment.Environment; Energy : Float);

   function Get_Ambient_Light_Energy (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ambient_Light_Sky_Contribution (Self : Godot.Environment.Environment; Ratio : Float);

   function Get_Ambient_Light_Sky_Contribution (Self : Godot.Environment.Environment) return Float;

   procedure Set_Reflection_Source
     (Self   : Godot.Environment.Environment;
      Source : Godot.Environment.ReflectionSource);

   function Get_Reflection_Source (Self : Godot.Environment.Environment) return Godot.Environment.ReflectionSource;

   procedure Set_Tonemapper (Self : Godot.Environment.Environment; Mode : Godot.Environment.ToneMapper);

   function Get_Tonemapper (Self : Godot.Environment.Environment) return Godot.Environment.ToneMapper;

   procedure Set_Tonemap_Exposure (Self : Godot.Environment.Environment; Exposure : Float);

   function Get_Tonemap_Exposure (Self : Godot.Environment.Environment) return Float;

   procedure Set_Tonemap_White (Self : Godot.Environment.Environment; White : Float);

   function Get_Tonemap_White (Self : Godot.Environment.Environment) return Float;

   procedure Set_Tonemap_Agx_White (Self : Godot.Environment.Environment; White : Float);

   function Get_Tonemap_Agx_White (Self : Godot.Environment.Environment) return Float;

   procedure Set_Tonemap_Agx_Contrast (Self : Godot.Environment.Environment; Contrast : Float);

   function Get_Tonemap_Agx_Contrast (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssr_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Ssr_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Ssr_Max_Steps (Self : Godot.Environment.Environment; Max_Steps : Integer);

   function Get_Ssr_Max_Steps (Self : Godot.Environment.Environment) return Integer;

   procedure Set_Ssr_Fade_In (Self : Godot.Environment.Environment; Fade_In : Float);

   function Get_Ssr_Fade_In (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssr_Fade_Out (Self : Godot.Environment.Environment; Fade_Out : Float);

   function Get_Ssr_Fade_Out (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssr_Depth_Tolerance (Self : Godot.Environment.Environment; Depth_Tolerance : Float);

   function Get_Ssr_Depth_Tolerance (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Ssao_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Ssao_Radius (Self : Godot.Environment.Environment; Radius : Float);

   function Get_Ssao_Radius (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Intensity (Self : Godot.Environment.Environment; Intensity : Float);

   function Get_Ssao_Intensity (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Power (Self : Godot.Environment.Environment; Power : Float);

   function Get_Ssao_Power (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Detail (Self : Godot.Environment.Environment; Detail : Float);

   function Get_Ssao_Detail (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Horizon (Self : Godot.Environment.Environment; Horizon : Float);

   function Get_Ssao_Horizon (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Sharpness (Self : Godot.Environment.Environment; Sharpness : Float);

   function Get_Ssao_Sharpness (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Direct_Light_Affect (Self : Godot.Environment.Environment; Amount : Float);

   function Get_Ssao_Direct_Light_Affect (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssao_Ao_Channel_Affect (Self : Godot.Environment.Environment; Amount : Float);

   function Get_Ssao_Ao_Channel_Affect (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssil_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Ssil_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Ssil_Radius (Self : Godot.Environment.Environment; Radius : Float);

   function Get_Ssil_Radius (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssil_Intensity (Self : Godot.Environment.Environment; Intensity : Float);

   function Get_Ssil_Intensity (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssil_Sharpness (Self : Godot.Environment.Environment; Sharpness : Float);

   function Get_Ssil_Sharpness (Self : Godot.Environment.Environment) return Float;

   procedure Set_Ssil_Normal_Rejection (Self : Godot.Environment.Environment; Normal_Rejection : Float);

   function Get_Ssil_Normal_Rejection (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sdfgi_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Sdfgi_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Sdfgi_Cascades (Self : Godot.Environment.Environment; Amount : Integer);

   function Get_Sdfgi_Cascades (Self : Godot.Environment.Environment) return Integer;

   procedure Set_Sdfgi_Min_Cell_Size (Self : Godot.Environment.Environment; Size : Float);

   function Get_Sdfgi_Min_Cell_Size (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sdfgi_Max_Distance (Self : Godot.Environment.Environment; Distance : Float);

   function Get_Sdfgi_Max_Distance (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sdfgi_Cascade_0_Distance (Self : Godot.Environment.Environment; Distance : Float);

   function Get_Sdfgi_Cascade_0_Distance (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sdfgi_Y_Scale (Self : Godot.Environment.Environment; Scale : Godot.Environment.SDFGIYScale);

   function Get_Sdfgi_Y_Scale (Self : Godot.Environment.Environment) return Godot.Environment.SDFGIYScale;

   procedure Set_Sdfgi_Use_Occlusion (Self : Godot.Environment.Environment; Enable : Boolean);

   function Is_Sdfgi_Using_Occlusion (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Sdfgi_Bounce_Feedback (Self : Godot.Environment.Environment; Amount : Float);

   function Get_Sdfgi_Bounce_Feedback (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sdfgi_Read_Sky_Light (Self : Godot.Environment.Environment; Enable : Boolean);

   function Is_Sdfgi_Reading_Sky_Light (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Sdfgi_Energy (Self : Godot.Environment.Environment; Amount : Float);

   function Get_Sdfgi_Energy (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sdfgi_Normal_Bias (Self : Godot.Environment.Environment; Bias : Float);

   function Get_Sdfgi_Normal_Bias (Self : Godot.Environment.Environment) return Float;

   procedure Set_Sdfgi_Probe_Bias (Self : Godot.Environment.Environment; Bias : Float);

   function Get_Sdfgi_Probe_Bias (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Glow_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Glow_Level
     (Self      : Godot.Environment.Environment;
      Idx       : Integer;
      Intensity : Float);

   function Get_Glow_Level (Self : Godot.Environment.Environment; Idx : Integer) return Float;

   procedure Set_Glow_Normalized (Self : Godot.Environment.Environment; Normalize : Boolean);

   function Is_Glow_Normalized (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Glow_Intensity (Self : Godot.Environment.Environment; Intensity : Float);

   function Get_Glow_Intensity (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Strength (Self : Godot.Environment.Environment; Strength : Float);

   function Get_Glow_Strength (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Mix (Self : Godot.Environment.Environment; Mix : Float);

   function Get_Glow_Mix (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Bloom (Self : Godot.Environment.Environment; Amount : Float);

   function Get_Glow_Bloom (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Blend_Mode (Self : Godot.Environment.Environment; Mode : Godot.Environment.GlowBlendMode);

   function Get_Glow_Blend_Mode (Self : Godot.Environment.Environment) return Godot.Environment.GlowBlendMode;

   procedure Set_Glow_Hdr_Bleed_Threshold (Self : Godot.Environment.Environment; Threshold : Float);

   function Get_Glow_Hdr_Bleed_Threshold (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Hdr_Bleed_Scale (Self : Godot.Environment.Environment; Scale : Float);

   function Get_Glow_Hdr_Bleed_Scale (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Hdr_Luminance_Cap (Self : Godot.Environment.Environment; Amount : Float);

   function Get_Glow_Hdr_Luminance_Cap (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Map_Strength (Self : Godot.Environment.Environment; Strength : Float);

   function Get_Glow_Map_Strength (Self : Godot.Environment.Environment) return Float;

   procedure Set_Glow_Map (Self : Godot.Environment.Environment; Mode : Godot.Texture.Texture'Class);

   function Get_Glow_Map (Self : Godot.Environment.Environment) return Godot.Texture.Texture'Class;

   procedure Set_Fog_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Fog_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Fog_Mode (Self : Godot.Environment.Environment; Mode : Godot.Environment.FogMode);

   function Get_Fog_Mode (Self : Godot.Environment.Environment) return Godot.Environment.FogMode;

   procedure Set_Fog_Light_Color (Self : Godot.Environment.Environment; Light_Color : Godot.Color);

   function Get_Fog_Light_Color (Self : Godot.Environment.Environment) return Godot.Color;

   procedure Set_Fog_Light_Energy (Self : Godot.Environment.Environment; Light_Energy : Float);

   function Get_Fog_Light_Energy (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Sun_Scatter (Self : Godot.Environment.Environment; Sun_Scatter : Float);

   function Get_Fog_Sun_Scatter (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Density (Self : Godot.Environment.Environment; Density : Float);

   function Get_Fog_Density (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Height (Self : Godot.Environment.Environment; Height : Float);

   function Get_Fog_Height (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Height_Density (Self : Godot.Environment.Environment; Height_Density : Float);

   function Get_Fog_Height_Density (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Aerial_Perspective (Self : Godot.Environment.Environment; Aerial_Perspective : Float);

   function Get_Fog_Aerial_Perspective (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Sky_Affect (Self : Godot.Environment.Environment; Sky_Affect : Float);

   function Get_Fog_Sky_Affect (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Depth_Curve (Self : Godot.Environment.Environment; Curve : Float);

   function Get_Fog_Depth_Curve (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Depth_Begin (Self : Godot.Environment.Environment; Begin_Value : Float);

   function Get_Fog_Depth_Begin (Self : Godot.Environment.Environment) return Float;

   procedure Set_Fog_Depth_End (Self : Godot.Environment.Environment; End_Value : Float);

   function Get_Fog_Depth_End (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Volumetric_Fog_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Volumetric_Fog_Emission (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   function Get_Volumetric_Fog_Emission (Self : Godot.Environment.Environment) return Godot.Color;

   procedure Set_Volumetric_Fog_Albedo (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   function Get_Volumetric_Fog_Albedo (Self : Godot.Environment.Environment) return Godot.Color;

   procedure Set_Volumetric_Fog_Density (Self : Godot.Environment.Environment; Density : Float);

   function Get_Volumetric_Fog_Density (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Emission_Energy (Self : Godot.Environment.Environment; Begin_Value : Float);

   function Get_Volumetric_Fog_Emission_Energy (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Anisotropy (Self : Godot.Environment.Environment; Anisotropy : Float);

   function Get_Volumetric_Fog_Anisotropy (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Length (Self : Godot.Environment.Environment; Length : Float);

   function Get_Volumetric_Fog_Length (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Detail_Spread (Self : Godot.Environment.Environment; Detail_Spread : Float);

   function Get_Volumetric_Fog_Detail_Spread (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Gi_Inject (Self : Godot.Environment.Environment; Gi_Inject : Float);

   function Get_Volumetric_Fog_Gi_Inject (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Ambient_Inject (Self : Godot.Environment.Environment; Enabled : Float);

   function Get_Volumetric_Fog_Ambient_Inject (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Sky_Affect (Self : Godot.Environment.Environment; Sky_Affect : Float);

   function Get_Volumetric_Fog_Sky_Affect (Self : Godot.Environment.Environment) return Float;

   procedure Set_Volumetric_Fog_Temporal_Reprojection_Enabled
     (Self    : Godot.Environment.Environment;
      Enabled : Boolean);

   function Is_Volumetric_Fog_Temporal_Reprojection_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Volumetric_Fog_Temporal_Reprojection_Amount
     (Self                         : Godot.Environment.Environment;
      Temporal_Reprojection_Amount : Float);

   function Get_Volumetric_Fog_Temporal_Reprojection_Amount (Self : Godot.Environment.Environment) return Float;

   procedure Set_Adjustment_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   function Is_Adjustment_Enabled (Self : Godot.Environment.Environment) return Boolean;

   procedure Set_Adjustment_Brightness (Self : Godot.Environment.Environment; Brightness : Float);

   function Get_Adjustment_Brightness (Self : Godot.Environment.Environment) return Float;

   procedure Set_Adjustment_Contrast (Self : Godot.Environment.Environment; Contrast : Float);

   function Get_Adjustment_Contrast (Self : Godot.Environment.Environment) return Float;

   procedure Set_Adjustment_Saturation (Self : Godot.Environment.Environment; Saturation : Float);

   function Get_Adjustment_Saturation (Self : Godot.Environment.Environment) return Float;

   procedure Set_Adjustment_Color_Correction
     (Self             : Godot.Environment.Environment;
      Color_Correction : Godot.Texture.Texture'Class);

   function Get_Adjustment_Color_Correction (Self : Godot.Environment.Environment) return Godot.Texture.Texture'Class;

   --  Make Extended, an Ada type derived from Environment, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Environment.Environment with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Environment;
