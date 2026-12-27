--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Mesh;

package Godot.MultiMesh is

   --  Provides high-performance drawing of a mesh multiple times using GPU instancing.
   --
   --  MultiMesh provides low-level mesh instancing. Drawing thousands of MeshInstance3D nodes can be slow, since
   --  each object is submitted to the GPU then drawn individually.
   --  MultiMesh is much faster as it can draw thousands of instances with a single draw call, resulting in less
   --  API overhead.
   --  As a drawback, if the instances are too far away from each other, performance may be reduced as every
   --  single instance will always render (they are spatially indexed as one, for the whole object).
   --  Since instances may have any behavior, the AABB used for visibility must be provided by the user.
   --  Note: A MultiMesh is a single object, therefore the same maximum lights per object restriction applies.
   --  This means, that once the maximum lights are consumed by one or more instances, the rest of the MultiMesh
   --  instances will not receive any lighting.
   --  Note: Blend Shapes will be ignored if used in a MultiMesh.
   type MultiMesh is new Godot.Resource.Resource with null record;

   type TransformFormat is
      --  Use this when using 2D transforms.
     (TRANSFORM_2D,
      --  Use this when using 3D transforms.
      TRANSFORM_3D);
   for TransformFormat use
     (TRANSFORM_2D => 0,
      TRANSFORM_3D => 1);
   for TransformFormat'Size use 64;

   type PhysicsInterpolationQuality is
      --  Always interpolate using Basis lerping, which can produce warping artifacts in some situations.
     (INTERP_QUALITY_FAST,
      --  Attempt to interpolate using Basis slerping (spherical linear interpolation) where possible,
      --  otherwise fall back to lerping.
      INTERP_QUALITY_HIGH);
   for PhysicsInterpolationQuality use
     (INTERP_QUALITY_FAST => 0,
      INTERP_QUALITY_HIGH => 1);
   for PhysicsInterpolationQuality'Size use 64;

   --  A new MultiMesh, like MultiMesh.new () in GDScript.
   function Create return MultiMesh'Class;

   --  Mesh resource to be instanced.
   --  The looks of the individual instances can be modified using Set_Instance_Color and
   --  Set_Instance_Custom_Data.
   procedure Set_Mesh (Self : Godot.MultiMesh.MultiMesh; Mesh_Value : Godot.Mesh.Mesh'Class);

   --  Mesh resource to be instanced.
   --  The looks of the individual instances can be modified using Set_Instance_Color and
   --  Set_Instance_Custom_Data.
   function Get_Mesh (Self : Godot.MultiMesh.MultiMesh) return Godot.Mesh.Mesh'Class;

   --  If true, the MultiMesh will use color data (see Set_Instance_Color). Can only be set when instance_count
   --  is 0 or less. This means that you need to call this method before setting the instance count, or
   --  temporarily reset it to 0.
   procedure Set_Use_Colors (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean);

   --  If true, the MultiMesh will use color data (see Set_Instance_Color). Can only be set when instance_count
   --  is 0 or less. This means that you need to call this method before setting the instance count, or
   --  temporarily reset it to 0.
   function Is_Using_Colors (Self : Godot.MultiMesh.MultiMesh) return Boolean;

   --  If true, the MultiMesh will use custom data (see Set_Instance_Custom_Data). Can only be set when
   --  instance_count is 0 or less. This means that you need to call this method before setting the instance
   --  count, or temporarily reset it to 0.
   procedure Set_Use_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean);

   --  If true, the MultiMesh will use custom data (see Set_Instance_Custom_Data). Can only be set when
   --  instance_count is 0 or less. This means that you need to call this method before setting the instance
   --  count, or temporarily reset it to 0.
   function Is_Using_Custom_Data (Self : Godot.MultiMesh.MultiMesh) return Boolean;

   --  Format of transform used to transform mesh, either 2D or 3D.
   procedure Set_Transform_Format (Self : Godot.MultiMesh.MultiMesh; Format : Godot.MultiMesh.TransformFormat);

   --  Format of transform used to transform mesh, either 2D or 3D.
   function Get_Transform_Format (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.TransformFormat;

   --  Number of instances that will get drawn. This clears and (re)sizes the buffers. Setting data format or
   --  flags afterwards will have no effect.
   --  By default, all instances are drawn but you can limit this with visible_instance_count.
   procedure Set_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer);

   --  Number of instances that will get drawn. This clears and (re)sizes the buffers. Setting data format or
   --  flags afterwards will have no effect.
   --  By default, all instances are drawn but you can limit this with visible_instance_count.
   function Get_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer;

   --  Limits the number of instances drawn, -1 draws all instances. Changing this does not change the sizes of
   --  the buffers.
   procedure Set_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer);

   --  Limits the number of instances drawn, -1 draws all instances. Changing this does not change the sizes of
   --  the buffers.
   function Get_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer;

   --  Choose whether to use an interpolation method that favors speed or quality.
   --  When using low physics tick rates (typically below 20) or high rates of object rotation, you may get
   --  better results from the high quality setting.
   --  Note: Fast quality does not equate to low quality. Except in the special cases mentioned above, the
   --  quality should be comparable to high quality.
   procedure Set_Physics_Interpolation_Quality
     (Self    : Godot.MultiMesh.MultiMesh;
      Quality : Godot.MultiMesh.PhysicsInterpolationQuality);

   --  Choose whether to use an interpolation method that favors speed or quality.
   --  When using low physics tick rates (typically below 20) or high rates of object rotation, you may get
   --  better results from the high quality setting.
   --  Note: Fast quality does not equate to low quality. Except in the special cases mentioned above, the
   --  quality should be comparable to high quality.
   function Get_Physics_Interpolation_Quality
     (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.PhysicsInterpolationQuality;

   --  Sets the Transform3D for a specific instance.
   procedure Set_Instance_Transform
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform3D);

   --  Sets the Transform2D for a specific instance.
   procedure Set_Instance_Transform_2d
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform2D);

   --  Returns the Transform3D of a specific instance.
   function Get_Instance_Transform (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform3D;

   --  Returns the Transform2D of a specific instance.
   function Get_Instance_Transform_2d (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform2D;

   --  Sets the color of a specific instance by multiplying the mesh's existing vertex colors. This allows for
   --  different color tinting per instance.
   --  Note: Each component is stored in 32 bits in the Forward+ and Mobile rendering methods, but is packed into
   --  16 bits in the Compatibility rendering method.
   --  For the color to take effect, ensure that use_colors is true on the MultiMesh and
   --  BaseMaterial3D.vertex_color_use_as_albedo is true on the material. If you intend to set an absolute color
   --  instead of tinting, make sure the material's albedo color is set to pure white (Color(1, 1, 1)).
   procedure Set_Instance_Color
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Color_Value : Godot.Color);

   --  Gets a specific instance's color multiplier.
   function Get_Instance_Color (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color;

   --  Sets custom data for a specific instance. Custom_Data is a Color type only to contain 4 floating-point
   --  numbers.
   --  Note: Each number is stored in 32 bits in the Forward+ and Mobile rendering methods, but is packed into 16
   --  bits in the Compatibility rendering method.
   --  For the custom data to be used, ensure that use_custom_data is true.
   --  This custom instance data has to be manually accessed in your custom shader using INSTANCE_CUSTOM.
   procedure Set_Instance_Custom_Data
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Custom_Data : Godot.Color);

   --  Returns the custom data that has been set for a specific instance.
   function Get_Instance_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color;

   --  When using physics interpolation, this function allows you to prevent interpolation on an instance in the
   --  current physics tick.
   --  This allows you to move instances instantaneously, and should usually be used when initially placing an
   --  instance such as a bullet to prevent graphical glitches.
   procedure Reset_Instance_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh; Instance : Integer);

   --  When using physics interpolation, this function allows you to prevent interpolation for all instances in
   --  the current physics tick.
   --  This allows you to move all instances instantaneously, and should usually be used when initially placing
   --  instances to prevent graphical glitches.
   procedure Reset_Instances_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh);

   --  Custom AABB for this MultiMesh resource. Setting this manually prevents costly runtime AABB
   --  recalculations.
   procedure Set_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh; Aabb_Value : Godot.AABB);

   --  Custom AABB for this MultiMesh resource. Setting this manually prevents costly runtime AABB
   --  recalculations.
   function Get_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB;

   --  Returns the visibility axis-aligned bounding box in local space.
   function Get_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB;

   function Get_Buffer (Self : Godot.MultiMesh.MultiMesh) return Godot.PackedFloat32Array;

   procedure Set_Buffer (Self : Godot.MultiMesh.MultiMesh; Buffer : Godot.PackedFloat32Array);

   --  An alternative to setting the buffer property, which can be used with physics interpolation. This method
   --  takes two arrays, and can set the data for the current and previous tick in one go. The renderer will
   --  automatically interpolate the data at each frame.
   --  This is useful for situations where the order of instances may change from physics tick to tick, such as
   --  particle systems.
   --  When the order of instances is coherent, the simpler alternative of setting buffer can still be used with
   --  interpolation.
   procedure Set_Buffer_Interpolated
     (Self        : Godot.MultiMesh.MultiMesh;
      Buffer_Curr : Godot.PackedFloat32Array;
      Buffer_Prev : Godot.PackedFloat32Array);

   --  Make Extended, an Ada type derived from MultiMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiMesh.MultiMesh with private;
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
        (Extended, Name, "MultiMesh", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MultiMesh;
