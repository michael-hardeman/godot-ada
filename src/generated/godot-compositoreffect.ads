--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.RenderData;

package Godot.CompositorEffect is

   --  This resource allows for creating a custom rendering effect.
   --
   --  This resource defines a custom rendering effect that can be applied to Viewports through the viewports'
   --  Environment. You can implement a callback that is called during rendering at a given stage of the
   --  rendering pipeline and allows you to insert additional passes. Note that this callback happens on the
   --  rendering thread. CompositorEffect is an abstract base class and must be extended to implement specific
   --  rendering logic.
   type CompositorEffect is new Godot.Resource.Resource with null record;

   type EffectCallbackType is
      --  The callback is called before our opaque rendering pass, but after depth prepass (if applicable).
     (EFFECT_CALLBACK_TYPE_PRE_OPAQUE,
      --  The callback is called after our opaque rendering pass, but before our sky is rendered.
      EFFECT_CALLBACK_TYPE_POST_OPAQUE,
      --  The callback is called after our sky is rendered, but before our back buffers are created (and if
      --  enabled, before subsurface scattering and/or screen space reflections).
      EFFECT_CALLBACK_TYPE_POST_SKY,
      --  The callback is called before our transparent rendering pass, but after our sky is rendered and
      --  we've created our back buffers.
      EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT,
      --  The callback is called after our transparent rendering pass, but before any built-in post-processing
      --  effects and output to our render target.
      EFFECT_CALLBACK_TYPE_POST_TRANSPARENT,
      --  Represents the size of the EffectCallbackType enum.
      EFFECT_CALLBACK_TYPE_MAX);
   for EffectCallbackType use
     (EFFECT_CALLBACK_TYPE_PRE_OPAQUE => 0,
      EFFECT_CALLBACK_TYPE_POST_OPAQUE => 1,
      EFFECT_CALLBACK_TYPE_POST_SKY => 2,
      EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT => 3,
      EFFECT_CALLBACK_TYPE_POST_TRANSPARENT => 4,
      EFFECT_CALLBACK_TYPE_MAX => 5);
   for EffectCallbackType'Size use 64;

   --  A new CompositorEffect, like CompositorEffect.new () in GDScript.
   function Create return CompositorEffect'Class;

   --  If true this rendering effect is applied to any viewport it is added to.
   procedure Set_Enabled (Self : Godot.CompositorEffect.CompositorEffect; Enabled : Boolean);

   --  If true this rendering effect is applied to any viewport it is added to.
   function Get_Enabled (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   --  The type of effect that is implemented, determines at what stage of rendering the callback is called.
   procedure Set_Effect_Callback_Type
     (Self                 : Godot.CompositorEffect.CompositorEffect;
      Effect_Callback_Type : Godot.CompositorEffect.EffectCallbackType);

   --  The type of effect that is implemented, determines at what stage of rendering the callback is called.
   function Get_Effect_Callback_Type
     (Self : Godot.CompositorEffect.CompositorEffect) return Godot.CompositorEffect.EffectCallbackType;

   --  If true and MSAA is enabled, this will trigger a color buffer resolve before the effect is run.
   --  Note: In Render_Callback, to access the resolved buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var color_buffer = render_scene_buffers.get_texture("render_buffers", "color")
   procedure Set_Access_Resolved_Color (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   --  If true and MSAA is enabled, this will trigger a color buffer resolve before the effect is run.
   --  Note: In Render_Callback, to access the resolved buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var color_buffer = render_scene_buffers.get_texture("render_buffers", "color")
   function Get_Access_Resolved_Color (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   --  If true and MSAA is enabled, this will trigger a depth buffer resolve before the effect is run.
   --  Note: In Render_Callback, to access the resolved buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var depth_buffer = render_scene_buffers.get_texture("render_buffers", "depth")
   procedure Set_Access_Resolved_Depth (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   --  If true and MSAA is enabled, this will trigger a depth buffer resolve before the effect is run.
   --  Note: In Render_Callback, to access the resolved buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var depth_buffer = render_scene_buffers.get_texture("render_buffers", "depth")
   function Get_Access_Resolved_Depth (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   --  If true this triggers motion vectors being calculated during the opaque render state.
   --  Note: In Render_Callback, to access the motion vector buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var motion_buffer = render_scene_buffers.get_velocity_texture()
   procedure Set_Needs_Motion_Vectors (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   --  If true this triggers motion vectors being calculated during the opaque render state.
   --  Note: In Render_Callback, to access the motion vector buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var motion_buffer = render_scene_buffers.get_velocity_texture()
   function Get_Needs_Motion_Vectors (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   --  If true this triggers normal and roughness data to be output during our depth pre-pass, only applicable
   --  for the Forward+ renderer.
   --  Note: In Render_Callback, to access the roughness buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var roughness_buffer = render_scene_buffers.get_texture("forward_clustered", "normal_roughness")
   --
   --  The raw normal and roughness buffer is stored in an optimized format, different than the one available in
   --  Spatial shaders. When sampling the buffer, a conversion function must be applied. Use this function,
   --  copied from here (https://github.com/godotengine/godot/blob/da5f39889f155658cef7f7ec3cc1abb94e17d815/serve
   --  rs/rendering/renderer_rd/shaders/forward_clustered/scene_forward_clustered_inc.glsl#L334-L341):
   --
   --    vec4 normal_roughness_compatibility(vec4 p_normal_roughness) {
   --        float roughness = p_normal_roughness.w;
   --        if (roughness > 0.5) {
   --            roughness = 1.0 - roughness;
   --        }
   --        roughness /= (127.0 / 255.0);
   --        return vec4(normalize(p_normal_roughness.xyz * 2.0 - 1.0) * 0.5 + 0.5, roughness);
   --    }
   procedure Set_Needs_Normal_Roughness (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   --  If true this triggers normal and roughness data to be output during our depth pre-pass, only applicable
   --  for the Forward+ renderer.
   --  Note: In Render_Callback, to access the roughness buffer use:
   --
   --    var render_scene_buffers = render_data.get_render_scene_buffers()
   --    var roughness_buffer = render_scene_buffers.get_texture("forward_clustered", "normal_roughness")
   --
   --  The raw normal and roughness buffer is stored in an optimized format, different than the one available in
   --  Spatial shaders. When sampling the buffer, a conversion function must be applied. Use this function,
   --  copied from here (https://github.com/godotengine/godot/blob/da5f39889f155658cef7f7ec3cc1abb94e17d815/serve
   --  rs/rendering/renderer_rd/shaders/forward_clustered/scene_forward_clustered_inc.glsl#L334-L341):
   --
   --    vec4 normal_roughness_compatibility(vec4 p_normal_roughness) {
   --        float roughness = p_normal_roughness.w;
   --        if (roughness > 0.5) {
   --            roughness = 1.0 - roughness;
   --        }
   --        roughness /= (127.0 / 255.0);
   --        return vec4(normalize(p_normal_roughness.xyz * 2.0 - 1.0) * 0.5 + 0.5, roughness);
   --    }
   function Get_Needs_Normal_Roughness (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   --  If true this triggers specular data being rendered to a separate buffer and combined after effects have
   --  been applied, only applicable for the Forward+ renderer.
   procedure Set_Needs_Separate_Specular (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   --  If true this triggers specular data being rendered to a separate buffer and combined after effects have
   --  been applied, only applicable for the Forward+ renderer.
   function Get_Needs_Separate_Specular (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   --  Make Extended, an Ada type derived from CompositorEffect, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CompositorEffect.CompositorEffect with private;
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
      --  Implement this function with your custom rendering code. Effect_Callback_Type should always match
      --  the effect callback type you've specified in effect_callback_type. Render_Data provides access to
      --  the rendering state, it is only valid during rendering and should not be stored.
      Render_Callback :
        access procedure
          (Self                 : in out Extended;
           Effect_Callback_Type : Integer;
           Render_Data          : Godot.RenderData.RenderData'Class) := null;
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
        (Extended, Name, "CompositorEffect", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CompositorEffect;
