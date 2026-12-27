--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.Texture2D;
limited with Godot.Image;
limited with Godot.Material;

package Godot.DrawableTexture2D is

   --  A 2D texture that supports drawing to itself via Blit calls.
   --
   --  A 2D texture that can be modified via blit calls, copying from a target texture to itself. Primarily
   --  intended to be managed in code, a user must call Setup to initialize the state before drawing. Each
   --  Blit_Rect call takes at least a rectangle, the area to draw to, and another texture, what to be drawn. The
   --  draw calls use a Texture_Blit Shader to process and calculate the result, pixel by pixel. Users can supply
   --  their own ShaderMaterial with custom Texture_Blit shaders for more complex behaviors.
   type DrawableTexture2D is new Godot.Texture2D.Texture2D with null record;

   type DrawableFormat is
      --  OpenGL texture format RGBA with four components, each with a bitdepth of 8.
     (DRAWABLE_FORMAT_RGBA8,
      --  OpenGL texture format RGBA with four components, each with a bitdepth of 8.
      --  When drawn to, a linear to sRGB color encoding conversion is performed.
      DRAWABLE_FORMAT_RGBA8_SRGB,
      --  OpenGL texture format GL_RGBA16F where there are four components, each a 16-bit "half-precision"
      --  floating-point value.
      DRAWABLE_FORMAT_RGBAH,
      --  OpenGL texture format GL_RGBA32F where there are four components, each a 32-bit floating-point
      --  value.
      DRAWABLE_FORMAT_RGBAF);
   for DrawableFormat use
     (DRAWABLE_FORMAT_RGBA8 => 0,
      DRAWABLE_FORMAT_RGBA8_SRGB => 1,
      DRAWABLE_FORMAT_RGBAH => 2,
      DRAWABLE_FORMAT_RGBAF => 3);
   for DrawableFormat'Size use 64;

   --  A new DrawableTexture2D, like DrawableTexture2D.new () in GDScript.
   function Create return DrawableTexture2D'Class;

   --  Sets the format of this DrawableTexture.
   procedure Set_Format
     (Self   : Godot.DrawableTexture2D.DrawableTexture2D;
      Format : Godot.DrawableTexture2D.DrawableFormat);

   --  Sets if mipmaps should be used on this DrawableTexture.
   procedure Set_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D; Mipmaps : Boolean);

   --  Returns true if mipmaps are set to be used on this DrawableTexture.
   function Get_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D) return Boolean;

   --  Initializes the DrawableTexture to a White texture of the given Width, Height, and Format.
   procedure Setup
     (Self        : Godot.DrawableTexture2D.DrawableTexture2D;
      Width       : Integer;
      Height      : Integer;
      Format      : Godot.DrawableTexture2D.DrawableFormat;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Use_Mipmaps : Boolean := False);

   --  Draws to given Rect on this texture by copying from the given Source. A Modulate color can be passed in
   --  for the shader to use, but defaults to White. The Mipmap value can specify a draw to a lower mipmap level.
   --  The Material parameter can take a ShaderMaterial with a TextureBlit Shader for custom drawing behavior.
   procedure Blit_Rect
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Source         : Godot.Texture2D.Texture2D'Class;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class);

   --  Blit_Rect with Material_Value at its default.
   procedure Blit_Rect
     (Self     : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect     : Godot.Rect2i;
      Source   : Godot.Texture2D.Texture2D'Class;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap   : Integer := 0);

   --  Draws to the given Rect on this texture, as well as on up to 3 DrawableTexture Extra_Targets. All
   --  Extra_Targets must be the same size and DrawableFormat as the original target, otherwise the Shader may
   --  fail. Expects up to 4 Texture Sources, but will replace missing Sources with default Black Textures.
   --  Godot types: Sources is Array[Texture2D]; Extra_Targets is Array[DrawableTexture2D].
   procedure Blit_Rect_Multi
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Sources        : Godot.GArray;
      Extra_Targets  : Godot.GArray;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class);

   --  Blit_Rect_Multi with Material_Value at its default.
   procedure Blit_Rect_Multi
     (Self          : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect          : Godot.Rect2i;
      Sources       : Godot.GArray;
      Extra_Targets : Godot.GArray;
      Modulate      : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap        : Integer := 0);

   --  Re-calculates the mipmaps for this texture on demand.
   procedure Generate_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D);

   --  Make Extended, an Ada type derived from DrawableTexture2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DrawableTexture2D.DrawableTexture2D with private;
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
      --  Called when Get_Image is called. (Godot's _get_image; in full: Godot.Texture2D.Extension)
      Get_Image :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := null;
      --  Called when Get_Format is called. (Godot's _get_format; in full: Godot.Texture2D.Extension)
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      --  Called when Get_Mipmap_Count is called. (Godot's _get_mipmap_count; in full:
      --  Godot.Texture2D.Extension)
      Get_Mipmap_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the Texture2D's width is queried. (Godot's _get_width; in full:
      --  Godot.Texture2D.Extension)
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the Texture2D's height is queried. (Godot's _get_height; in full:
      --  Godot.Texture2D.Extension)
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when a pixel's opaque state in the Texture2D is queried at the specified (x, y) position.
      --  (Godot's _is_pixel_opaque; in full: Godot.Texture2D.Extension)
      Is_Pixel_Opaque :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := null;
      --  Called when the presence of an alpha channel in the Texture2D is queried. (Godot's _has_alpha; in
      --  full: Godot.Texture2D.Extension)
      Has_Alpha :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when Has_Mipmaps is called. (Godot's _has_mipmaps; in full: Godot.Texture2D.Extension)
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when the entire Texture2D is requested to be drawn over a CanvasItem, with the top-left
      --  offset specified in Pos. Modulate specifies a multiplier for the colors being drawn, while Transpose
      --  specifies whether drawing should be performed in column-major order instead of row-major order
      --  (resulting in 90-degree clockwise rotation). (Godot's _draw; in full: Godot.Texture2D.Extension)
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      --  Called when the Texture2D is requested to be drawn onto CanvasItem's specified Rect. Modulate
      --  specifies a multiplier for the colors being drawn, while Transpose specifies whether drawing should
      --  be performed in column-major order instead of row-major order (resulting in 90-degree clockwise
      --  rotation). (Godot's _draw_rect; in full: Godot.Texture2D.Extension)
      Draw_Rect :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      --  Called when a part of the Texture2D specified by Src_Rect's coordinates is requested to be drawn
      --  onto CanvasItem's specified Rect. Modulate specifies a multiplier for the colors being drawn, while
      --  Transpose specifies whether drawing should be performed in column-major order instead of row-major
      --  order (resulting in 90-degree clockwise rotation). (Godot's _draw_rect_region; in full:
      --  Godot.Texture2D.Extension)
      Draw_Rect_Region :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := null;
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
        (Extended, Name, "DrawableTexture2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.DrawableTexture2D;
