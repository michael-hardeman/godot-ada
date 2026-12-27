--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualInstance3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Decal is

   --  Node that projects a texture onto a MeshInstance3D.
   --
   --  Decals are used to project a texture onto a Mesh in the scene. Use Decals to add detail to a scene without
   --  affecting the underlying Mesh. They are often used to add weathering to building, add dirt or mud to the
   --  ground, or add variety to props. Decals can be moved at any time, making them suitable for things like
   --  blob shadows or laser sight dots.
   --  They are made of an AABB and a group of Texture2Ds specifying Color, normal, ORM (ambient occlusion,
   --  roughness, metallic), and emission. Decals are projected within their AABB so altering the orientation of
   --  the Decal affects the direction in which they are projected. By default, Decals are projected down (i.e.
   --  from positive Y to negative Y).
   --  The Texture2Ds associated with the Decal are automatically stored in a texture atlas which is used for
   --  drawing the decals so all decals can be drawn at once. Godot uses clustered decals, meaning they are
   --  stored in cluster data and drawn when the mesh is drawn, they are not drawn as a post-processing effect
   --  after.
   --  Note: Decals cannot affect an underlying material's transparency, regardless of its transparency mode
   --  (alpha blend, alpha scissor, alpha hash, opaque pre-pass). This means translucent or transparent areas of
   --  a material will remain translucent or transparent even if an opaque decal is applied on them.
   --  Note: Decals are only supported in the Forward+ and Mobile rendering methods, not Compatibility. When
   --  using the Mobile rendering method, only 8 decals can be displayed on each mesh resource. Attempting to
   --  display more than 8 decals on a single mesh resource will result in decals flickering in and out as the
   --  camera moves.
   --  Note: When using the Mobile rendering method, decals will only correctly affect meshes whose visibility
   --  AABB intersects with the decal's AABB. If using a shader to deform the mesh in a way that makes it go
   --  outside its AABB, GeometryInstance3D.extra_cull_margin must be increased on the mesh. Otherwise, the decal
   --  may not be visible on the mesh.
   type Decal is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type DecalTexture is
      --  Texture2D corresponding to texture_albedo.
     (TEXTURE_ALBEDO,
      --  Texture2D corresponding to texture_normal.
      TEXTURE_NORMAL,
      --  Texture2D corresponding to texture_orm.
      TEXTURE_ORM,
      --  Texture2D corresponding to texture_emission.
      TEXTURE_EMISSION,
      --  Max size of DecalTexture enum.
      TEXTURE_MAX);
   for DecalTexture use
     (TEXTURE_ALBEDO => 0,
      TEXTURE_NORMAL => 1,
      TEXTURE_ORM => 2,
      TEXTURE_EMISSION => 3,
      TEXTURE_MAX => 4);
   for DecalTexture'Size use 64;

   --  A new Decal, like Decal.new () in GDScript.
   function Create return Decal'Class;

   --  Sets the size of the AABB used by the decal. All dimensions must be set to a value greater than zero (they
   --  will be clamped to 0.001 if this is not the case). The AABB goes from -size/2 to size/2.
   --  Note: To improve culling efficiency of "hard surface" decals, set their upper_fade and lower_fade to 0.0
   --  and set the Y component of the size as low as possible. This will reduce the decals' AABB size without
   --  affecting their appearance.
   procedure Set_Size (Self : Godot.Decal.Decal; Size : Godot.Vector3);

   --  Sets the size of the AABB used by the decal. All dimensions must be set to a value greater than zero (they
   --  will be clamped to 0.001 if this is not the case). The AABB goes from -size/2 to size/2.
   --  Note: To improve culling efficiency of "hard surface" decals, set their upper_fade and lower_fade to 0.0
   --  and set the Y component of the size as low as possible. This will reduce the decals' AABB size without
   --  affecting their appearance.
   function Get_Size (Self : Godot.Decal.Decal) return Godot.Vector3;

   --  Sets the Texture2D associated with the specified DecalTexture. This is a convenience method, in most cases
   --  you should access the texture directly.
   --  For example, instead of $Decal.set_texture(Decal.TEXTURE_ALBEDO, albedo_tex), use $Decal.texture_albedo =
   --  albedo_tex.
   --  One case where this is better than accessing the texture directly is when you want to copy one Decal's
   --  textures to another. For example:
   --
   --    for i in Decal.TEXTURE_MAX:
   --        $NewDecal.set_texture(i, $OldDecal.get_texture(i))
   procedure Set_Texture
     (Self       : Godot.Decal.Decal;
      Type_Value : Godot.Decal.DecalTexture;
      Texture    : Godot.Texture2D.Texture2D'Class);

   --  Returns the Texture2D associated with the specified DecalTexture. This is a convenience method, in most
   --  cases you should access the texture directly.
   --  For example, instead of albedo_tex = $Decal.get_texture(Decal.TEXTURE_ALBEDO), use albedo_tex =
   --  $Decal.texture_albedo.
   --  One case where this is better than accessing the texture directly is when you want to copy one Decal's
   --  textures to another. For example:
   --
   --    for i in Decal.TEXTURE_MAX:
   --        $NewDecal.set_texture(i, $OldDecal.get_texture(i))
   function Get_Texture
     (Self       : Godot.Decal.Decal;
      Type_Value : Godot.Decal.DecalTexture) return Godot.Texture2D.Texture2D'Class;

   --  Energy multiplier for the emission texture. This will make the decal emit light at a higher or lower
   --  intensity, independently of the albedo color. See also modulate.
   procedure Set_Emission_Energy (Self : Godot.Decal.Decal; Energy : Float);

   --  Energy multiplier for the emission texture. This will make the decal emit light at a higher or lower
   --  intensity, independently of the albedo color. See also modulate.
   function Get_Emission_Energy (Self : Godot.Decal.Decal) return Float;

   --  Blends the albedo Color of the decal with albedo Color of the underlying mesh. This can be set to 0.0 to
   --  create a decal that only affects normal or ORM. In this case, an albedo texture is still required as its
   --  alpha channel will determine where the normal and ORM will be overridden. See also modulate.
   procedure Set_Albedo_Mix (Self : Godot.Decal.Decal; Energy : Float);

   --  Blends the albedo Color of the decal with albedo Color of the underlying mesh. This can be set to 0.0 to
   --  create a decal that only affects normal or ORM. In this case, an albedo texture is still required as its
   --  alpha channel will determine where the normal and ORM will be overridden. See also modulate.
   function Get_Albedo_Mix (Self : Godot.Decal.Decal) return Float;

   --  Changes the Color of the Decal by multiplying the albedo and emission colors with this value. The alpha
   --  component is only taken into account when multiplying the albedo color, not the emission color. See also
   --  emission_energy and albedo_mix to change the emission and albedo intensity independently of each other.
   procedure Set_Modulate (Self : Godot.Decal.Decal; Color_Value : Godot.Color);

   --  Changes the Color of the Decal by multiplying the albedo and emission colors with this value. The alpha
   --  component is only taken into account when multiplying the albedo color, not the emission color. See also
   --  emission_energy and albedo_mix to change the emission and albedo intensity independently of each other.
   function Get_Modulate (Self : Godot.Decal.Decal) return Godot.Color;

   --  Sets the curve over which the decal will fade as the surface gets further from the center of the AABB.
   --  Only positive values are valid (negative values will be clamped to 0.0). See also lower_fade.
   procedure Set_Upper_Fade (Self : Godot.Decal.Decal; Fade : Float);

   --  Sets the curve over which the decal will fade as the surface gets further from the center of the AABB.
   --  Only positive values are valid (negative values will be clamped to 0.0). See also lower_fade.
   function Get_Upper_Fade (Self : Godot.Decal.Decal) return Float;

   --  Sets the curve over which the decal will fade as the surface gets further from the center of the AABB.
   --  Only positive values are valid (negative values will be clamped to 0.0). See also upper_fade.
   procedure Set_Lower_Fade (Self : Godot.Decal.Decal; Fade : Float);

   --  Sets the curve over which the decal will fade as the surface gets further from the center of the AABB.
   --  Only positive values are valid (negative values will be clamped to 0.0). See also upper_fade.
   function Get_Lower_Fade (Self : Godot.Decal.Decal) return Float;

   --  Fades the Decal if the angle between the Decal's AABB and the target surface becomes too large. A value of
   --  0 projects the Decal regardless of angle, a value of 1 limits the Decal to surfaces that are nearly
   --  perpendicular.
   --  Note: Setting normal_fade to a value greater than 0.0 has a small performance cost due to the added normal
   --  angle computations.
   procedure Set_Normal_Fade (Self : Godot.Decal.Decal; Fade : Float);

   --  Fades the Decal if the angle between the Decal's AABB and the target surface becomes too large. A value of
   --  0 projects the Decal regardless of angle, a value of 1 limits the Decal to surfaces that are nearly
   --  perpendicular.
   --  Note: Setting normal_fade to a value greater than 0.0 has a small performance cost due to the added normal
   --  angle computations.
   function Get_Normal_Fade (Self : Godot.Decal.Decal) return Float;

   --  If true, decals will smoothly fade away when far from the active Camera3D starting at distance_fade_begin.
   --  The Decal will fade out over distance_fade_begin + distance_fade_length, after which it will be culled and
   --  not sent to the shader at all. Use this to reduce the number of active Decals in a scene and thus improve
   --  performance.
   procedure Set_Enable_Distance_Fade (Self : Godot.Decal.Decal; Enable : Boolean);

   --  If true, decals will smoothly fade away when far from the active Camera3D starting at distance_fade_begin.
   --  The Decal will fade out over distance_fade_begin + distance_fade_length, after which it will be culled and
   --  not sent to the shader at all. Use this to reduce the number of active Decals in a scene and thus improve
   --  performance.
   function Is_Distance_Fade_Enabled (Self : Godot.Decal.Decal) return Boolean;

   --  The distance from the camera at which the Decal begins to fade away (in 3D units).
   procedure Set_Distance_Fade_Begin (Self : Godot.Decal.Decal; Distance : Float);

   --  The distance from the camera at which the Decal begins to fade away (in 3D units).
   function Get_Distance_Fade_Begin (Self : Godot.Decal.Decal) return Float;

   --  The distance over which the Decal fades (in 3D units). The Decal becomes slowly more transparent over this
   --  distance and is completely invisible at the end. Higher values result in a smoother fade-out transition,
   --  which is more suited when the camera moves fast.
   procedure Set_Distance_Fade_Length (Self : Godot.Decal.Decal; Distance : Float);

   --  The distance over which the Decal fades (in 3D units). The Decal becomes slowly more transparent over this
   --  distance and is completely invisible at the end. Higher values result in a smoother fade-out transition,
   --  which is more suited when the camera moves fast.
   function Get_Distance_Fade_Length (Self : Godot.Decal.Decal) return Float;

   --  Specifies which VisualInstance3D.layers this decal will project on. By default, Decals affect all layers.
   --  This is used so you can specify which types of objects receive the Decal and which do not. This is
   --  especially useful so you can ensure that dynamic objects don't accidentally receive a Decal intended for
   --  the terrain under them.
   procedure Set_Cull_Mask (Self : Godot.Decal.Decal; Mask : Interfaces.Unsigned_32);

   --  Specifies which VisualInstance3D.layers this decal will project on. By default, Decals affect all layers.
   --  This is used so you can specify which types of objects receive the Decal and which do not. This is
   --  especially useful so you can ensure that dynamic objects don't accidentally receive a Decal intended for
   --  the terrain under them.
   function Get_Cull_Mask (Self : Godot.Decal.Decal) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from Decal, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Decal.Decal with private;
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
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Decal", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Decal;
