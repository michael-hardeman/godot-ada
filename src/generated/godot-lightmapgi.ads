--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.VisualInstance3D;
limited with Godot.CameraAttributes;
limited with Godot.InputEvent;
limited with Godot.LightmapGIData;
limited with Godot.Sky;

package Godot.LightmapGI is

   type LightmapGI is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type BakeQuality is
     (BAKE_QUALITY_LOW,
      BAKE_QUALITY_MEDIUM,
      BAKE_QUALITY_HIGH,
      BAKE_QUALITY_ULTRA);
   for BakeQuality use
     (BAKE_QUALITY_LOW => 0,
      BAKE_QUALITY_MEDIUM => 1,
      BAKE_QUALITY_HIGH => 2,
      BAKE_QUALITY_ULTRA => 3);
   for BakeQuality'Size use 64;

   type GenerateProbes is
     (GENERATE_PROBES_DISABLED,
      GENERATE_PROBES_SUBDIV_4,
      GENERATE_PROBES_SUBDIV_8,
      GENERATE_PROBES_SUBDIV_16,
      GENERATE_PROBES_SUBDIV_32);
   for GenerateProbes use
     (GENERATE_PROBES_DISABLED => 0,
      GENERATE_PROBES_SUBDIV_4 => 1,
      GENERATE_PROBES_SUBDIV_8 => 2,
      GENERATE_PROBES_SUBDIV_16 => 3,
      GENERATE_PROBES_SUBDIV_32 => 4);
   for GenerateProbes'Size use 64;

   type BakeError is
     (BAKE_ERROR_OK,
      BAKE_ERROR_NO_SCENE_ROOT,
      BAKE_ERROR_FOREIGN_DATA,
      BAKE_ERROR_NO_LIGHTMAPPER,
      BAKE_ERROR_NO_SAVE_PATH,
      BAKE_ERROR_NO_MESHES,
      BAKE_ERROR_MESHES_INVALID,
      BAKE_ERROR_CANT_CREATE_IMAGE,
      BAKE_ERROR_USER_ABORTED,
      BAKE_ERROR_TEXTURE_SIZE_TOO_SMALL,
      BAKE_ERROR_LIGHTMAP_TOO_SMALL,
      BAKE_ERROR_ATLAS_TOO_SMALL,
      BAKE_ERROR_TEXTURE_EXCEEDS_DEVICE_LIMIT);
   for BakeError use
     (BAKE_ERROR_OK => 0,
      BAKE_ERROR_NO_SCENE_ROOT => 1,
      BAKE_ERROR_FOREIGN_DATA => 2,
      BAKE_ERROR_NO_LIGHTMAPPER => 3,
      BAKE_ERROR_NO_SAVE_PATH => 4,
      BAKE_ERROR_NO_MESHES => 5,
      BAKE_ERROR_MESHES_INVALID => 6,
      BAKE_ERROR_CANT_CREATE_IMAGE => 7,
      BAKE_ERROR_USER_ABORTED => 8,
      BAKE_ERROR_TEXTURE_SIZE_TOO_SMALL => 9,
      BAKE_ERROR_LIGHTMAP_TOO_SMALL => 10,
      BAKE_ERROR_ATLAS_TOO_SMALL => 11,
      BAKE_ERROR_TEXTURE_EXCEEDS_DEVICE_LIMIT => 12);
   for BakeError'Size use 64;

   type EnvironmentMode is
     (ENVIRONMENT_MODE_DISABLED,
      ENVIRONMENT_MODE_SCENE,
      ENVIRONMENT_MODE_CUSTOM_SKY,
      ENVIRONMENT_MODE_CUSTOM_COLOR);
   for EnvironmentMode use
     (ENVIRONMENT_MODE_DISABLED => 0,
      ENVIRONMENT_MODE_SCENE => 1,
      ENVIRONMENT_MODE_CUSTOM_SKY => 2,
      ENVIRONMENT_MODE_CUSTOM_COLOR => 3);
   for EnvironmentMode'Size use 64;

   --  A new LightmapGI, like LightmapGI.new () in GDScript.
   function Create return LightmapGI'Class;

   procedure Set_Light_Data (Self : Godot.LightmapGI.LightmapGI; Data : Godot.LightmapGIData.LightmapGIData'Class);

   function Get_Light_Data (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGIData.LightmapGIData'Class;

   procedure Set_Bake_Quality (Self : Godot.LightmapGI.LightmapGI; Bake_Quality : Godot.LightmapGI.BakeQuality);

   function Get_Bake_Quality (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.BakeQuality;

   procedure Set_Bounces (Self : Godot.LightmapGI.LightmapGI; Bounces : Integer);

   function Get_Bounces (Self : Godot.LightmapGI.LightmapGI) return Integer;

   procedure Set_Bounce_Indirect_Energy (Self : Godot.LightmapGI.LightmapGI; Bounce_Indirect_Energy : Float);

   function Get_Bounce_Indirect_Energy (Self : Godot.LightmapGI.LightmapGI) return Float;

   procedure Set_Generate_Probes (Self : Godot.LightmapGI.LightmapGI; Subdivision : Godot.LightmapGI.GenerateProbes);

   function Get_Generate_Probes (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.GenerateProbes;

   procedure Set_Bias (Self : Godot.LightmapGI.LightmapGI; Bias : Float);

   function Get_Bias (Self : Godot.LightmapGI.LightmapGI) return Float;

   procedure Set_Environment_Mode (Self : Godot.LightmapGI.LightmapGI; Mode : Godot.LightmapGI.EnvironmentMode);

   function Get_Environment_Mode (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.EnvironmentMode;

   procedure Set_Environment_Custom_Sky (Self : Godot.LightmapGI.LightmapGI; Sky_Value : Godot.Sky.Sky'Class);

   function Get_Environment_Custom_Sky (Self : Godot.LightmapGI.LightmapGI) return Godot.Sky.Sky'Class;

   procedure Set_Environment_Custom_Color (Self : Godot.LightmapGI.LightmapGI; Color_Value : Godot.Color);

   function Get_Environment_Custom_Color (Self : Godot.LightmapGI.LightmapGI) return Godot.Color;

   procedure Set_Environment_Custom_Energy (Self : Godot.LightmapGI.LightmapGI; Energy : Float);

   function Get_Environment_Custom_Energy (Self : Godot.LightmapGI.LightmapGI) return Float;

   procedure Set_Texel_Scale (Self : Godot.LightmapGI.LightmapGI; Texel_Scale : Float);

   function Get_Texel_Scale (Self : Godot.LightmapGI.LightmapGI) return Float;

   procedure Set_Max_Texture_Size (Self : Godot.LightmapGI.LightmapGI; Max_Texture_Size : Integer);

   function Get_Max_Texture_Size (Self : Godot.LightmapGI.LightmapGI) return Integer;

   procedure Set_Supersampling_Enabled (Self : Godot.LightmapGI.LightmapGI; Enable : Boolean);

   function Is_Supersampling_Enabled (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   procedure Set_Supersampling_Factor (Self : Godot.LightmapGI.LightmapGI; Factor : Float);

   function Get_Supersampling_Factor (Self : Godot.LightmapGI.LightmapGI) return Float;

   procedure Set_Use_Denoiser (Self : Godot.LightmapGI.LightmapGI; Use_Denoiser : Boolean);

   function Is_Using_Denoiser (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   procedure Set_Denoiser_Strength (Self : Godot.LightmapGI.LightmapGI; Denoiser_Strength : Float);

   function Get_Denoiser_Strength (Self : Godot.LightmapGI.LightmapGI) return Float;

   procedure Set_Denoiser_Range (Self : Godot.LightmapGI.LightmapGI; Denoiser_Range : Integer);

   function Get_Denoiser_Range (Self : Godot.LightmapGI.LightmapGI) return Integer;

   procedure Set_Interior (Self : Godot.LightmapGI.LightmapGI; Enable : Boolean);

   function Is_Interior (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   procedure Set_Directional (Self : Godot.LightmapGI.LightmapGI; Directional : Boolean);

   function Is_Directional (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   procedure Set_Shadowmask_Mode (Self : Godot.LightmapGI.LightmapGI; Mode : Godot.LightmapGIData.ShadowmaskMode);

   function Get_Shadowmask_Mode (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGIData.ShadowmaskMode;

   procedure Set_Use_Texture_For_Bounces (Self : Godot.LightmapGI.LightmapGI; Use_Texture_For_Bounces : Boolean);

   function Is_Using_Texture_For_Bounces (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   procedure Set_Camera_Attributes
     (Self              : Godot.LightmapGI.LightmapGI;
      Camera_Attributes : Godot.CameraAttributes.CameraAttributes'Class);

   function Get_Camera_Attributes
     (Self : Godot.LightmapGI.LightmapGI) return Godot.CameraAttributes.CameraAttributes'Class;

   procedure Set_Specular_Intensity (Self : Godot.LightmapGI.LightmapGI; Specular_Intensity : Float);

   function Get_Specular_Intensity (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  Make Extended, an Ada type derived from LightmapGI, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LightmapGI.LightmapGI with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "LightmapGI", Runs_In_Editor, Notification);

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

end Godot.LightmapGI;
