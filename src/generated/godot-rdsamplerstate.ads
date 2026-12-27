--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.RenderingDevice;

package Godot.RDSamplerState is

   --  Sampler state (used by RenderingDevice).
   --
   --  This object is used by RenderingDevice.
   type RDSamplerState is new Godot.RefCounted.RefCounted with null record;

   --  A new RDSamplerState, like RDSamplerState.new () in GDScript.
   function Create return RDSamplerState'Class;

   --  The sampler's magnification filter. It is the filtering method used when sampling texels that appear
   --  bigger than on-screen pixels.
   procedure Set_Mag_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter);

   --  The sampler's magnification filter. It is the filtering method used when sampling texels that appear
   --  bigger than on-screen pixels.
   function Get_Mag_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter;

   --  The sampler's minification filter. It is the filtering method used when sampling texels that appear
   --  smaller than on-screen pixels.
   procedure Set_Min_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter);

   --  The sampler's minification filter. It is the filtering method used when sampling texels that appear
   --  smaller than on-screen pixels.
   function Get_Min_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter;

   --  The filtering method to use for mipmaps.
   procedure Set_Mip_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter);

   --  The filtering method to use for mipmaps.
   function Get_Mip_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter;

   --  The repeat mode to use along the U axis of UV coordinates. This affects the returned values if sampling
   --  outside the UV bounds.
   procedure Set_Repeat_U
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode);

   --  The repeat mode to use along the U axis of UV coordinates. This affects the returned values if sampling
   --  outside the UV bounds.
   function Get_Repeat_U (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode;

   --  The repeat mode to use along the V axis of UV coordinates. This affects the returned values if sampling
   --  outside the UV bounds.
   procedure Set_Repeat_V
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode);

   --  The repeat mode to use along the V axis of UV coordinates. This affects the returned values if sampling
   --  outside the UV bounds.
   function Get_Repeat_V (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode;

   --  The repeat mode to use along the W axis of UV coordinates. This affects the returned values if sampling
   --  outside the UV bounds. Only effective for 3D samplers.
   procedure Set_Repeat_W
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode);

   --  The repeat mode to use along the W axis of UV coordinates. This affects the returned values if sampling
   --  outside the UV bounds. Only effective for 3D samplers.
   function Get_Repeat_W (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode;

   --  The mipmap LOD bias to use. Positive values will make the sampler blurrier at a given distance, while
   --  negative values will make the sampler sharper at a given distance (at the risk of looking grainy).
   --  Recommended values are between -0.5 and 0.0. Only effective if the sampler has mipmaps available.
   procedure Set_Lod_Bias (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   --  The mipmap LOD bias to use. Positive values will make the sampler blurrier at a given distance, while
   --  negative values will make the sampler sharper at a given distance (at the risk of looking grainy).
   --  Recommended values are between -0.5 and 0.0. Only effective if the sampler has mipmaps available.
   function Get_Lod_Bias (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   --  If true, perform anisotropic sampling. See anisotropy_max.
   procedure Set_Use_Anisotropy (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean);

   --  If true, perform anisotropic sampling. See anisotropy_max.
   function Get_Use_Anisotropy (Self : Godot.RDSamplerState.RDSamplerState) return Boolean;

   --  Maximum anisotropy that can be used when sampling. Only effective if use_anisotropy is true. Higher values
   --  result in a sharper sampler at oblique angles, at the cost of performance (due to memory bandwidth). This
   --  value may be limited by the graphics hardware in use. Most graphics hardware only supports values up to
   --  16.0.
   --  If anisotropy_max is 1.0, forcibly disables anisotropy even if use_anisotropy is true.
   procedure Set_Anisotropy_Max (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   --  Maximum anisotropy that can be used when sampling. Only effective if use_anisotropy is true. Higher values
   --  result in a sharper sampler at oblique angles, at the cost of performance (due to memory bandwidth). This
   --  value may be limited by the graphics hardware in use. Most graphics hardware only supports values up to
   --  16.0.
   --  If anisotropy_max is 1.0, forcibly disables anisotropy even if use_anisotropy is true.
   function Get_Anisotropy_Max (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   --  If true, returned values will be based on the comparison operation defined in compare_op. This is a
   --  hardware-based approach and is therefore faster than performing this manually in a shader. For example,
   --  compare operations are used for shadow map rendering by comparing depth values from a shadow sampler.
   procedure Set_Enable_Compare (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean);

   --  If true, returned values will be based on the comparison operation defined in compare_op. This is a
   --  hardware-based approach and is therefore faster than performing this manually in a shader. For example,
   --  compare operations are used for shadow map rendering by comparing depth values from a shadow sampler.
   function Get_Enable_Compare (Self : Godot.RDSamplerState.RDSamplerState) return Boolean;

   --  The compare operation to use. Only effective if enable_compare is true.
   procedure Set_Compare_Op
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.CompareOperator);

   --  The compare operation to use. Only effective if enable_compare is true.
   function Get_Compare_Op (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.CompareOperator;

   --  The minimum mipmap LOD bias to display (highest resolution). Only effective if the sampler has mipmaps
   --  available.
   procedure Set_Min_Lod (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   --  The minimum mipmap LOD bias to display (highest resolution). Only effective if the sampler has mipmaps
   --  available.
   function Get_Min_Lod (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   --  The maximum mipmap LOD bias to display (lowest resolution). Only effective if the sampler has mipmaps
   --  available.
   procedure Set_Max_Lod (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   --  The maximum mipmap LOD bias to display (lowest resolution). Only effective if the sampler has mipmaps
   --  available.
   function Get_Max_Lod (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   --  The border color that will be returned when sampling outside the sampler's bounds and the repeat_u,
   --  repeat_v or repeat_w modes have repeating disabled.
   procedure Set_Border_Color
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerBorderColor);

   --  The border color that will be returned when sampling outside the sampler's bounds and the repeat_u,
   --  repeat_v or repeat_w modes have repeating disabled.
   function Get_Border_Color
     (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerBorderColor;

   --  If true, the texture will be sampled with coordinates ranging from 0 to the texture's resolution.
   --  Otherwise, the coordinates will be normalized and range from 0 to 1.
   procedure Set_Unnormalized_Uvw (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean);

   --  If true, the texture will be sampled with coordinates ranging from 0 to the texture's resolution.
   --  Otherwise, the coordinates will be normalized and range from 0 to 1.
   function Get_Unnormalized_Uvw (Self : Godot.RDSamplerState.RDSamplerState) return Boolean;

   --  Make Extended, an Ada type derived from RDSamplerState, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDSamplerState.RDSamplerState with private;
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
        (Extended, Name, "RDSamplerState", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RDSamplerState;
