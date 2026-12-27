--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.ImageTextureLayered;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.Image;

package Godot.Cubemap is

   --  Six square textures representing the faces of a cube. Commonly used as a skybox.
   --
   --  A cubemap is made of 6 textures organized in layers. They are typically used for faking reflections in 3D
   --  rendering (see ReflectionProbe). It can be used to make an object look as if it's reflecting its
   --  surroundings. This usually delivers much better performance than other reflection methods.
   --  This resource is typically used as a uniform in custom shaders. Few core Godot methods make use of Cubemap
   --  resources.
   --  To create such a texture file yourself, reimport your image files using the Godot Editor import presets.
   --  To create a Cubemap from code, use ImageTextureLayered.Create_From_Images on an instance of the Cubemap
   --  class.
   --  The expected image order is X+, X-, Y+, Y-, Z+, Z- (in Godot's coordinate system, so Y+ is "up" and Z- is
   --  "forward"). You can use one of the following templates as a base:
   --  - 2x3 cubemap template (default layout option) (https://raw.githubusercontent.com/godotengine/godot-docs/m
   --  aster/tutorials/assets_pipeline/img/cubemap_template_2x3.webp)
   --  - 3x2 cubemap template (https://raw.githubusercontent.com/godotengine/godot-docs/master/tutorials/assets_p
   --  ipeline/img/cubemap_template_3x2.webp)
   --  - 1x6 cubemap template (https://raw.githubusercontent.com/godotengine/godot-docs/master/tutorials/assets_p
   --  ipeline/img/cubemap_template_1x6.webp)
   --  - 6x1 cubemap template (https://raw.githubusercontent.com/godotengine/godot-docs/master/tutorials/assets_p
   --  ipeline/img/cubemap_template_6x1.webp)
   --  Note: Godot doesn't support using cubemaps in a PanoramaSkyMaterial. To use a cubemap as a skybox, convert
   --  the default PanoramaSkyMaterial to a ShaderMaterial using the Convert to ShaderMaterial resource dropdown
   --  option, then replace its code with the following:
   --
   --    shader_type sky;
   --
   --    uniform samplerCube source_panorama : filter_linear, source_color, hint_default_black;
   --    uniform float exposure : hint_range(0, 128) = 1.0;
   --
   --    void sky() {
   --        // If importing a cubemap from another engine, you may need to flip one of the `EYEDIR` components below
   --        // by replacing it with `-EYEDIR`.
   --        vec3 eyedir = vec3(EYEDIR.x, EYEDIR.y, EYEDIR.z);
   --        COLOR = texture(source_panorama, eyedir).rgb * exposure;
   --    }
   --
   --  After replacing the shader code and saving, specify the imported Cubemap resource in the Shader Parameters
   --  section of the ShaderMaterial in the inspector.
   --  Alternatively, you can use this tool
   --  (https://danilw.github.io/GLSL-howto/cubemap_to_panorama_js/cubemap_to_panorama.html) to convert a cubemap
   --  to an equirectangular sky map and use PanoramaSkyMaterial as usual.
   type Cubemap is new Godot.ImageTextureLayered.ImageTextureLayered with null record;

   --  A new Cubemap, like Cubemap.new () in GDScript.
   function Create return Cubemap'Class;

   --  Creates a placeholder version of this resource (PlaceholderCubemap).
   function Create_Placeholder (Self : Godot.Cubemap.Cubemap) return Godot.Resource.Resource'Class;

   --  Make Extended, an Ada type derived from Cubemap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Cubemap.Cubemap with private;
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
      --  Called when the TextureLayered's format is queried. (Godot's _get_format; in full:
      --  Godot.TextureLayered.Extension)
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      --  Called when the layers' type in the TextureLayered is queried. (Godot's _get_layered_type; in full:
      --  Godot.TextureLayered.Extension)
      Get_Layered_Type :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      --  Called when the TextureLayered's width queried. (Godot's _get_width; in full:
      --  Godot.TextureLayered.Extension)
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the TextureLayered's height is queried. (Godot's _get_height; in full:
      --  Godot.TextureLayered.Extension)
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the number of layers in the TextureLayered is queried. (Godot's _get_layers; in full:
      --  Godot.TextureLayered.Extension)
      Get_Layers :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the presence of mipmaps in the TextureLayered is queried. (Godot's _has_mipmaps; in
      --  full: Godot.TextureLayered.Extension)
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when the data for a layer in the TextureLayered is queried. (Godot's _get_layer_data; in
      --  full: Godot.TextureLayered.Extension)
      Get_Layer_Data :
        access function
          (Self        : in out Extended;
           Layer_Index : Integer)
          return Godot.Image.Image'Class := null;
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
        (Extended, Name, "Cubemap", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Cubemap;
