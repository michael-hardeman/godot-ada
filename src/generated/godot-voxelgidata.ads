--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.VoxelGIData is

   --  Contains baked voxel global illumination data for use in a VoxelGI node.
   --
   --  VoxelGIData contains baked voxel global illumination for use in a VoxelGI node. VoxelGIData also offers
   --  several properties to adjust the final appearance of the global illumination. These properties can be
   --  adjusted at run-time without having to bake the VoxelGI node again.
   --  Note: To prevent text-based scene files (.tscn) from growing too much and becoming slow to load and save,
   --  always save VoxelGIData to an external binary resource file (.res) instead of embedding it within the
   --  scene. This can be done by clicking the dropdown arrow next to the VoxelGIData resource, choosing Edit,
   --  clicking the floppy disk icon at the top of the Inspector then choosing Save As....
   type VoxelGIData is new Godot.Resource.Resource with null record;

   --  A new VoxelGIData, like VoxelGIData.new () in GDScript.
   function Create return VoxelGIData'Class;

   --  Initializes this VoxelGIData with the specified data. Octree_Cells must be a multiple of 32. Octree_Cells
   --  must be double the size of Data_Cells. The allocated data can be retrieved later using the various getter
   --  methods.
   procedure Allocate
     (Self           : Godot.VoxelGIData.VoxelGIData;
      To_Cell_Xform  : Godot.Transform3D;
      Aabb_Value     : Godot.AABB;
      Octree_Size    : Godot.Vector3;
      Octree_Cells   : Godot.PackedByteArray;
      Data_Cells     : Godot.PackedByteArray;
      Distance_Field : Godot.PackedByteArray;
      Level_Counts   : Godot.PackedInt32Array);

   --  Returns the bounds of the baked voxel data as an AABB, which should match VoxelGI.size after being baked
   --  (which only contains the size as a Vector3).
   --  Note: If the size was modified without baking the VoxelGI data, then the value of Get_Bounds and
   --  VoxelGI.size will not match.
   function Get_Bounds (Self : Godot.VoxelGIData.VoxelGIData) return Godot.AABB;

   --  Returns the baked octree size for this VoxelGIData, which corresponds to the number of subdivisions per
   --  axis. This can be viewed in the editor by hovering the Bake VoxelGI button at the top of the 3D editor
   --  viewport when a VoxelGI node is selected and looking at the Subdivisions field in the tooltip.
   function Get_Octree_Size (Self : Godot.VoxelGIData.VoxelGIData) return Godot.Vector3;

   --  Returns the baked cell transform for this VoxelGIData.
   function Get_To_Cell_Xform (Self : Godot.VoxelGIData.VoxelGIData) return Godot.Transform3D;

   --  Returns the baked octree cell data for this VoxelGIData.
   function Get_Octree_Cells (Self : Godot.VoxelGIData.VoxelGIData) return Godot.PackedByteArray;

   --  Returns the baked cell data for this VoxelGIData.
   function Get_Data_Cells (Self : Godot.VoxelGIData.VoxelGIData) return Godot.PackedByteArray;

   --  Returns the baked level counts for this VoxelGIData.
   function Get_Level_Counts (Self : Godot.VoxelGIData.VoxelGIData) return Godot.PackedInt32Array;

   --  The dynamic range to use (1.0 represents a low dynamic range scene brightness). Higher values can be used
   --  to provide brighter indirect lighting, at the cost of more visible color banding in dark areas (both in
   --  indirect lighting and reflections). To avoid color banding, it's recommended to use the lowest value that
   --  does not result in visible light clipping.
   procedure Set_Dynamic_Range (Self : Godot.VoxelGIData.VoxelGIData; Dynamic_Range : Float);

   --  The dynamic range to use (1.0 represents a low dynamic range scene brightness). Higher values can be used
   --  to provide brighter indirect lighting, at the cost of more visible color banding in dark areas (both in
   --  indirect lighting and reflections). To avoid color banding, it's recommended to use the lowest value that
   --  does not result in visible light clipping.
   function Get_Dynamic_Range (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   --  The energy of the indirect lighting and reflections produced by the VoxelGI node. Higher values result in
   --  brighter indirect lighting. If indirect lighting looks too flat, try decreasing propagation while
   --  increasing energy at the same time. See also use_two_bounces which influences the indirect lighting's
   --  effective brightness.
   procedure Set_Energy (Self : Godot.VoxelGIData.VoxelGIData; Energy : Float);

   --  The energy of the indirect lighting and reflections produced by the VoxelGI node. Higher values result in
   --  brighter indirect lighting. If indirect lighting looks too flat, try decreasing propagation while
   --  increasing energy at the same time. See also use_two_bounces which influences the indirect lighting's
   --  effective brightness.
   function Get_Energy (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   --  The normal bias to use for indirect lighting and reflections. Higher values reduce self-reflections
   --  visible in non-rough materials, at the cost of more visible light leaking and flatter-looking indirect
   --  lighting. To prioritize hiding self-reflections over lighting quality, set bias to 0.0 and normal_bias to
   --  a value between 1.0 and 2.0.
   procedure Set_Bias (Self : Godot.VoxelGIData.VoxelGIData; Bias : Float);

   --  The normal bias to use for indirect lighting and reflections. Higher values reduce self-reflections
   --  visible in non-rough materials, at the cost of more visible light leaking and flatter-looking indirect
   --  lighting. To prioritize hiding self-reflections over lighting quality, set bias to 0.0 and normal_bias to
   --  a value between 1.0 and 2.0.
   function Get_Bias (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   --  The normal bias to use for indirect lighting and reflections. Higher values reduce self-reflections
   --  visible in non-rough materials, at the cost of more visible light leaking and flatter-looking indirect
   --  lighting. See also bias. To prioritize hiding self-reflections over lighting quality, set bias to 0.0 and
   --  normal_bias to a value between 1.0 and 2.0.
   procedure Set_Normal_Bias (Self : Godot.VoxelGIData.VoxelGIData; Bias : Float);

   --  The normal bias to use for indirect lighting and reflections. Higher values reduce self-reflections
   --  visible in non-rough materials, at the cost of more visible light leaking and flatter-looking indirect
   --  lighting. See also bias. To prioritize hiding self-reflections over lighting quality, set bias to 0.0 and
   --  normal_bias to a value between 1.0 and 2.0.
   function Get_Normal_Bias (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   --  The multiplier to use when light bounces off a surface. Higher values result in brighter indirect
   --  lighting. If indirect lighting looks too flat, try decreasing propagation while increasing energy at the
   --  same time. See also use_two_bounces which influences the indirect lighting's effective brightness.
   procedure Set_Propagation (Self : Godot.VoxelGIData.VoxelGIData; Propagation : Float);

   --  The multiplier to use when light bounces off a surface. Higher values result in brighter indirect
   --  lighting. If indirect lighting looks too flat, try decreasing propagation while increasing energy at the
   --  same time. See also use_two_bounces which influences the indirect lighting's effective brightness.
   function Get_Propagation (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   --  If true, Environment lighting is ignored by the VoxelGI node. If false, Environment lighting is taken into
   --  account by the VoxelGI node. Environment lighting updates in real-time, which means it can be changed
   --  without having to bake the VoxelGI node again.
   procedure Set_Interior (Self : Godot.VoxelGIData.VoxelGIData; Interior : Boolean);

   --  If true, Environment lighting is ignored by the VoxelGI node. If false, Environment lighting is taken into
   --  account by the VoxelGI node. Environment lighting updates in real-time, which means it can be changed
   --  without having to bake the VoxelGI node again.
   function Is_Interior (Self : Godot.VoxelGIData.VoxelGIData) return Boolean;

   --  If true, performs two bounces of indirect lighting instead of one. This makes indirect lighting look more
   --  natural and brighter at a small performance cost. The second bounce is also visible in reflections. If the
   --  scene appears too bright after enabling use_two_bounces, adjust propagation and energy.
   procedure Set_Use_Two_Bounces (Self : Godot.VoxelGIData.VoxelGIData; Enable : Boolean);

   --  If true, performs two bounces of indirect lighting instead of one. This makes indirect lighting look more
   --  natural and brighter at a small performance cost. The second bounce is also visible in reflections. If the
   --  scene appears too bright after enabling use_two_bounces, adjust propagation and energy.
   function Is_Using_Two_Bounces (Self : Godot.VoxelGIData.VoxelGIData) return Boolean;

   --  Make Extended, an Ada type derived from VoxelGIData, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VoxelGIData.VoxelGIData with private;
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
        (Extended, Name, "VoxelGIData", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.VoxelGIData;
