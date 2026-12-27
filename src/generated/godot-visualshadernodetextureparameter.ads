--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualShaderNodeParameter;

package Godot.VisualShaderNodeTextureParameter is

   --  Performs a uniform texture lookup within the visual shader graph.
   --
   --  Performs a lookup operation on the texture provided as a uniform for the shader.
   type VisualShaderNodeTextureParameter is new Godot.VisualShaderNodeParameter.VisualShaderNodeParameter
     with null record;

   type TextureType is
      --  No hints are added to the uniform declaration.
     (TYPE_DATA,
      --  Adds source_color as hint to the uniform declaration for proper conversion from nonlinear sRGB
      --  encoding to linear encoding.
      TYPE_COLOR,
      --  Adds hint_normal as hint to the uniform declaration, which internally converts the texture for
      --  proper usage as normal map.
      TYPE_NORMAL_MAP,
      --  Adds hint_anisotropy as hint to the uniform declaration to use for a flowmap.
      TYPE_ANISOTROPY,
      --  Represents the size of the TextureType enum.
      TYPE_MAX);
   for TextureType use
     (TYPE_DATA => 0,
      TYPE_COLOR => 1,
      TYPE_NORMAL_MAP => 2,
      TYPE_ANISOTROPY => 3,
      TYPE_MAX => 4);
   for TextureType'Size use 64;

   type ColorDefault is
      --  Defaults to fully opaque white color.
     (COLOR_DEFAULT_WHITE,
      --  Defaults to fully opaque black color.
      COLOR_DEFAULT_BLACK,
      --  Defaults to fully transparent black color.
      COLOR_DEFAULT_TRANSPARENT,
      --  Represents the size of the ColorDefault enum.
      COLOR_DEFAULT_MAX);
   for ColorDefault use
     (COLOR_DEFAULT_WHITE => 0,
      COLOR_DEFAULT_BLACK => 1,
      COLOR_DEFAULT_TRANSPARENT => 2,
      COLOR_DEFAULT_MAX => 3);
   for ColorDefault'Size use 64;

   type TextureFilter is
      --  Sample the texture using the filter determined by the node this shader is attached to.
     (FILTER_DEFAULT,
      --  The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      FILTER_NEAREST,
      --  The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      FILTER_LINEAR,
      --  The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look pixelated from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      FILTER_NEAREST_MIPMAP,
      --  The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look smooth from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      FILTER_LINEAR_MIPMAP,
      --  The texture filter reads from the nearest pixel and blends between 2 mipmaps (or uses the nearest
      --  mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is true)
      --  based on the angle between the surface and the camera view. This makes the texture look pixelated
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      --  Note: This texture filter is rarely useful in 2D projects. FILTER_NEAREST_MIPMAP is usually more
      --  appropriate in this case.
      FILTER_NEAREST_MIPMAP_ANISOTROPIC,
      --  The texture filter blends between the nearest 4 pixels and blends between 2 mipmaps (or uses the
      --  nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is
      --  true) based on the angle between the surface and the camera view. This makes the texture look smooth
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      --  Note: This texture filter is rarely useful in 2D projects. FILTER_LINEAR_MIPMAP is usually more
      --  appropriate in this case.
      FILTER_LINEAR_MIPMAP_ANISOTROPIC,
      --  Represents the size of the TextureFilter enum.
      FILTER_MAX);
   for TextureFilter use
     (FILTER_DEFAULT => 0,
      FILTER_NEAREST => 1,
      FILTER_LINEAR => 2,
      FILTER_NEAREST_MIPMAP => 3,
      FILTER_LINEAR_MIPMAP => 4,
      FILTER_NEAREST_MIPMAP_ANISOTROPIC => 5,
      FILTER_LINEAR_MIPMAP_ANISOTROPIC => 6,
      FILTER_MAX => 7);
   for TextureFilter'Size use 64;

   type TextureRepeat is
      --  Sample the texture using the repeat mode determined by the node this shader is attached to.
     (REPEAT_DEFAULT,
      --  Texture will repeat normally.
      REPEAT_ENABLED,
      --  Texture will not repeat.
      REPEAT_DISABLED,
      --  Represents the size of the TextureRepeat enum.
      REPEAT_MAX);
   for TextureRepeat use
     (REPEAT_DEFAULT => 0,
      REPEAT_ENABLED => 1,
      REPEAT_DISABLED => 2,
      REPEAT_MAX => 3);
   for TextureRepeat'Size use 64;

   type TextureSource is
      --  The texture source is not specified in the shader.
     (SOURCE_NONE,
      --  The texture source is the screen texture which captures all opaque objects drawn this frame.
      SOURCE_SCREEN,
      --  The texture source is the depth texture from the depth prepass.
      SOURCE_DEPTH,
      --  The texture source is the normal-roughness buffer from the depth prepass.
      SOURCE_NORMAL_ROUGHNESS,
      --  Represents the size of the TextureSource enum.
      SOURCE_MAX);
   for TextureSource use
     (SOURCE_NONE => 0,
      SOURCE_SCREEN => 1,
      SOURCE_DEPTH => 2,
      SOURCE_NORMAL_ROUGHNESS => 3,
      SOURCE_MAX => 4);
   for TextureSource'Size use 64;

   --  Defines the type of data provided by the source texture.
   procedure Set_Texture_Type
     (Self       : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Type_Value : Godot.VisualShaderNodeTextureParameter.TextureType);

   --  Defines the type of data provided by the source texture.
   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureType;

   --  Sets the default color if no texture is assigned to the uniform.
   procedure Set_Color_Default
     (Self  : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Color : Godot.VisualShaderNodeTextureParameter.ColorDefault);

   --  Sets the default color if no texture is assigned to the uniform.
   function Get_Color_Default
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.ColorDefault;

   --  Sets the texture filtering mode.
   procedure Set_Texture_Filter
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Filter : Godot.VisualShaderNodeTextureParameter.TextureFilter);

   --  Sets the texture filtering mode.
   function Get_Texture_Filter
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureFilter;

   --  Sets the texture repeating mode.
   procedure Set_Texture_Repeat
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Repeat : Godot.VisualShaderNodeTextureParameter.TextureRepeat);

   --  Sets the texture repeating mode.
   function Get_Texture_Repeat
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureRepeat;

   --  Sets the texture source mode. Used for reading from the screen, depth, or normal_roughness texture.
   procedure Set_Texture_Source
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Source : Godot.VisualShaderNodeTextureParameter.TextureSource);

   --  Sets the texture source mode. Used for reading from the screen, depth, or normal_roughness texture.
   function Get_Texture_Source
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureSource;

   --  Make Extended, an Ada type derived from VisualShaderNodeTextureParameter, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter with private;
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
        (Extended, Name, "VisualShaderNodeTextureParameter", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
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

end Godot.VisualShaderNodeTextureParameter;
