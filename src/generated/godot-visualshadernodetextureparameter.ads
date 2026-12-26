--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNodeParameter;

package Godot.VisualShaderNodeTextureParameter is

   type VisualShaderNodeTextureParameter is new Godot.VisualShaderNodeParameter.VisualShaderNodeParameter
     with null record;

   type TextureType is
     (TYPE_DATA,
      TYPE_COLOR,
      TYPE_NORMAL_MAP,
      TYPE_ANISOTROPY,
      TYPE_MAX);
   for TextureType use
     (TYPE_DATA => 0,
      TYPE_COLOR => 1,
      TYPE_NORMAL_MAP => 2,
      TYPE_ANISOTROPY => 3,
      TYPE_MAX => 4);
   for TextureType'Size use 64;

   type ColorDefault is
     (COLOR_DEFAULT_WHITE,
      COLOR_DEFAULT_BLACK,
      COLOR_DEFAULT_TRANSPARENT,
      COLOR_DEFAULT_MAX);
   for ColorDefault use
     (COLOR_DEFAULT_WHITE => 0,
      COLOR_DEFAULT_BLACK => 1,
      COLOR_DEFAULT_TRANSPARENT => 2,
      COLOR_DEFAULT_MAX => 3);
   for ColorDefault'Size use 64;

   type TextureFilter is
     (FILTER_DEFAULT,
      FILTER_NEAREST,
      FILTER_LINEAR,
      FILTER_NEAREST_MIPMAP,
      FILTER_LINEAR_MIPMAP,
      FILTER_NEAREST_MIPMAP_ANISOTROPIC,
      FILTER_LINEAR_MIPMAP_ANISOTROPIC,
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
     (REPEAT_DEFAULT,
      REPEAT_ENABLED,
      REPEAT_DISABLED,
      REPEAT_MAX);
   for TextureRepeat use
     (REPEAT_DEFAULT => 0,
      REPEAT_ENABLED => 1,
      REPEAT_DISABLED => 2,
      REPEAT_MAX => 3);
   for TextureRepeat'Size use 64;

   type TextureSource is
     (SOURCE_NONE,
      SOURCE_SCREEN,
      SOURCE_DEPTH,
      SOURCE_NORMAL_ROUGHNESS,
      SOURCE_MAX);
   for TextureSource use
     (SOURCE_NONE => 0,
      SOURCE_SCREEN => 1,
      SOURCE_DEPTH => 2,
      SOURCE_NORMAL_ROUGHNESS => 3,
      SOURCE_MAX => 4);
   for TextureSource'Size use 64;

   procedure Set_Texture_Type
     (Self       : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Type_Value : Godot.VisualShaderNodeTextureParameter.TextureType);

   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureType;

   procedure Set_Color_Default
     (Self  : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Color : Godot.VisualShaderNodeTextureParameter.ColorDefault);

   function Get_Color_Default
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.ColorDefault;

   procedure Set_Texture_Filter
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Filter : Godot.VisualShaderNodeTextureParameter.TextureFilter);

   function Get_Texture_Filter
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureFilter;

   procedure Set_Texture_Repeat
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Repeat : Godot.VisualShaderNodeTextureParameter.TextureRepeat);

   function Get_Texture_Repeat
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureRepeat;

   procedure Set_Texture_Source
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Source : Godot.VisualShaderNodeTextureParameter.TextureSource);

   function Get_Texture_Source
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureSource;

   --  Make Extended, an Ada type derived from VisualShaderNodeTextureParameter, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNodeTextureParameter;
