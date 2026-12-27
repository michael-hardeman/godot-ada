--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Shape3D;
with Godot.Signals;
limited with Godot.Image;

package Godot.HeightMapShape3D is

   --  A 3D heightmap shape used for physics collision.
   --
   --  A 3D heightmap shape, intended for use in physics to provide a shape for a CollisionShape3D. This type is
   --  most commonly used for terrain with vertices placed in a fixed-width grid.
   --  The heightmap is represented as a 2D grid of height values, which represent the position of grid points on
   --  the Y axis. Grid points are spaced 1 unit apart on the X and Z axes, and the grid is centered on the
   --  origin of the CollisionShape3D node. Internally, each grid square is divided into two triangles.
   --  Due to the nature of the heightmap, it cannot be used to model overhangs or caves, which would require
   --  multiple vertices at the same vertical location. Holes can be punched through the collision by assigning
   --  @GDScript.NAN to the height of the desired vertices. You could then insert meshes with their own separate
   --  collision to provide overhangs, caves, and so on.
   --  Performance: HeightMapShape3D is faster to check collisions against than ConcavePolygonShape3D, but it is
   --  significantly slower than primitive shapes like BoxShape3D.
   --  A heightmap collision shape can also be built by using an Image reference:
   --
   --    var heightmap_texture = ResourceLoader.load("res://heightmap_image.exr")
   --    var heightmap_image = heightmap_texture.get_image()
   --    heightmap_image.convert(Image.FORMAT_RF)
   --
   --    var height_min = 0.0
   --    var height_max = 10.0
   --
   --    update_map_data_from_image(heightmap_image, height_min, height_max)
   --
   --  Note: If you need to use a spacing different than 1 unit, you can adjust the Node3D.scale of the shape.
   --  However, keep in mind that GodotPhysics3D does not support non-uniform scaling: you'll need to scale the Y
   --  axis by the same amount as the X and Z axes, which means the values in map_data will need to be pre-scaled
   --  by the inverse of that scale. Also note that GodotPhysics3D does not support scaling at all for dynamic
   --  bodies (that is, non-frozen RigidBody3D nodes); to use a scaled HeightMapShape3D with those, you will need
   --  to use Jolt Physics.
   type HeightMapShape3D is new Godot.Shape3D.Shape3D with null record;

   --  A new HeightMapShape3D, like HeightMapShape3D.new () in GDScript.
   function Create return HeightMapShape3D'Class;

   --  Number of vertices in the width of the heightmap. Changing this will resize the map_data.
   procedure Set_Map_Width (Self : Godot.HeightMapShape3D.HeightMapShape3D; Width : Integer);

   --  Number of vertices in the width of the heightmap. Changing this will resize the map_data.
   function Get_Map_Width (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Integer;

   --  Number of vertices in the depth of the heightmap. Changing this will resize the map_data.
   procedure Set_Map_Depth (Self : Godot.HeightMapShape3D.HeightMapShape3D; Height : Integer);

   --  Number of vertices in the depth of the heightmap. Changing this will resize the map_data.
   function Get_Map_Depth (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Integer;

   --  Heightmap data. The array's size must be equal to map_width multiplied by map_depth.
   procedure Set_Map_Data (Self : Godot.HeightMapShape3D.HeightMapShape3D; Data : Godot.PackedFloat32Array);

   --  Heightmap data. The array's size must be equal to map_width multiplied by map_depth.
   function Get_Map_Data (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Godot.PackedFloat32Array;

   --  Returns the smallest height value found in map_data. Recalculates only when map_data changes.
   function Get_Min_Height (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Float;

   --  Returns the largest height value found in map_data. Recalculates only when map_data changes.
   function Get_Max_Height (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Float;

   --  Updates map_data with data read from an Image reference. Automatically resizes heightmap map_width and
   --  map_depth to fit the full image width and height.
   --  The image needs to be in either Image.FORMAT_RF (32 bit), Image.FORMAT_RH (16 bit), or Image.FORMAT_R8 (8
   --  bit).
   --  Each image pixel is read in as a float on the range from 0.0 (black pixel) to 1.0 (white pixel). This
   --  range value gets remapped to Height_Min and Height_Max to form the final height value.
   --  Note: Using a heightmap with 16-bit or 32-bit data, stored in EXR or HDR format is recommended. Using
   --  8-bit height data, or a format like PNG that Godot imports as 8-bit, will result in a terraced terrain.
   procedure Update_Map_Data_From_Image
     (Self        : Godot.HeightMapShape3D.HeightMapShape3D;
      Image_Value : Godot.Image.Image'Class;
      Height_Min  : Float;
      Height_Max  : Float);

   --  Make Extended, an Ada type derived from HeightMapShape3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.HeightMapShape3D.HeightMapShape3D with private;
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
        (Extended, Name, "HeightMapShape3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.HeightMapShape3D;
