--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Material;
limited with Godot.NavigationPolygon;
limited with Godot.OccluderPolygon2D;
limited with Godot.TileSet;

package Godot.TileData is

   --  Settings for a single tile in a TileSet.
   --
   --  TileData object represents a single tile in a TileSet. It is usually edited using the tileset editor, but
   --  it can be modified at runtime using TileMapLayer.Tile_Data_Runtime_Update.
   type TileData is new Godot.Object.Object with null record;

   --  A new TileData, like TileData.new () in GDScript.
   function Create return TileData'Class;

   --  If true, the tile will have its texture flipped horizontally.
   procedure Set_Flip_H (Self : Godot.TileData.TileData; Flip_H : Boolean);

   --  If true, the tile will have its texture flipped horizontally.
   function Get_Flip_H (Self : Godot.TileData.TileData) return Boolean;

   --  If true, the tile will have its texture flipped vertically.
   procedure Set_Flip_V (Self : Godot.TileData.TileData; Flip_V : Boolean);

   --  If true, the tile will have its texture flipped vertically.
   function Get_Flip_V (Self : Godot.TileData.TileData) return Boolean;

   --  If true, the tile will display transposed, i.e. with horizontal and vertical texture UVs swapped.
   procedure Set_Transpose (Self : Godot.TileData.TileData; Transpose : Boolean);

   --  If true, the tile will display transposed, i.e. with horizontal and vertical texture UVs swapped.
   function Get_Transpose (Self : Godot.TileData.TileData) return Boolean;

   --  The Material to use for this TileData. This can be a CanvasItemMaterial to use the default shader, or a
   --  ShaderMaterial to use a custom shader.
   procedure Set_Material (Self : Godot.TileData.TileData; Material_Value : Godot.Material.Material'Class);

   --  The Material to use for this TileData. This can be a CanvasItemMaterial to use the default shader, or a
   --  ShaderMaterial to use a custom shader.
   function Get_Material (Self : Godot.TileData.TileData) return Godot.Material.Material'Class;

   --  Offsets the position of where the tile is drawn.
   procedure Set_Texture_Origin (Self : Godot.TileData.TileData; Texture_Origin : Godot.Vector2i);

   --  Offsets the position of where the tile is drawn.
   function Get_Texture_Origin (Self : Godot.TileData.TileData) return Godot.Vector2i;

   --  Color modulation of the tile.
   procedure Set_Modulate (Self : Godot.TileData.TileData; Modulate : Godot.Color);

   --  Color modulation of the tile.
   function Get_Modulate (Self : Godot.TileData.TileData) return Godot.Color;

   --  Ordering index of this tile, relative to TileMapLayer.
   procedure Set_Z_Index (Self : Godot.TileData.TileData; Z_Index : Integer);

   --  Ordering index of this tile, relative to TileMapLayer.
   function Get_Z_Index (Self : Godot.TileData.TileData) return Integer;

   --  Vertical point of the tile used for determining y-sorted order.
   procedure Set_Y_Sort_Origin (Self : Godot.TileData.TileData; Y_Sort_Origin : Integer);

   --  Vertical point of the tile used for determining y-sorted order.
   function Get_Y_Sort_Origin (Self : Godot.TileData.TileData) return Integer;

   --  Sets the occluder polygon count in the TileSet occlusion layer with index Layer_Id.
   procedure Set_Occluder_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer);

   --  Returns the number of occluder polygons of the tile in the TileSet occlusion layer with index Layer_Id.
   function Get_Occluder_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer;

   --  Adds an occlusion polygon to the tile on the TileSet occlusion layer with index Layer_Id.
   procedure Add_Occluder_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer);

   --  Removes the polygon at index Polygon_Index for TileSet occlusion layer with index Layer_Id.
   procedure Remove_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer);

   --  Sets the occluder for polygon with index Polygon_Index in the TileSet occlusion layer with index Layer_Id.
   procedure Set_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.OccluderPolygon2D.OccluderPolygon2D'Class);

   --  Returns the occluder polygon at index Polygon_Index from the TileSet occlusion layer with index Layer_Id.
   --  The Flip_H, Flip_V, and Transpose parameters can be true to transform the returned polygon.
   function Get_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Flip_H        : Boolean := False;
      Flip_V        : Boolean := False;
      Transpose     : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class;

   --  Sets the occluder for the TileSet occlusion layer with index Layer_Id.
   procedure Set_Occluder
     (Self             : Godot.TileData.TileData;
      Layer_Id         : Integer;
      Occluder_Polygon : Godot.OccluderPolygon2D.OccluderPolygon2D'Class);

   --  Returns the occluder polygon of the tile for the TileSet occlusion layer with index Layer_Id.
   --  Flip_H, Flip_V, and Transpose allow transforming the returned polygon.
   function Get_Occluder
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class;

   --  Sets the constant linear velocity. This does not move the tile. This linear velocity is applied to objects
   --  colliding with this tile. This is useful to create conveyor belts.
   procedure Set_Constant_Linear_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Godot.Vector2);

   --  Returns the constant linear velocity applied to objects colliding with this tile.
   function Get_Constant_Linear_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Vector2;

   --  Sets the constant angular velocity. This does not rotate the tile. This angular velocity is applied to
   --  objects colliding with this tile.
   procedure Set_Constant_Angular_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Float);

   --  Returns the constant angular velocity applied to objects colliding with this tile.
   function Get_Constant_Angular_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Float;

   --  Sets the polygons count for TileSet physics layer with index Layer_Id.
   procedure Set_Collision_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer);

   --  Returns how many polygons the tile has for TileSet physics layer with index Layer_Id.
   function Get_Collision_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer;

   --  Adds a collision polygon to the tile on the given TileSet physics layer.
   procedure Add_Collision_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer);

   --  Removes the polygon at index Polygon_Index for TileSet physics layer with index Layer_Id.
   procedure Remove_Collision_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer);

   --  Sets the points of the polygon at index Polygon_Index for TileSet physics layer with index Layer_Id.
   procedure Set_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.PackedVector2Array);

   --  Returns the points of the polygon at index Polygon_Index for TileSet physics layer with index Layer_Id.
   function Get_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Godot.PackedVector2Array;

   --  Enables/disables one-way collisions on the polygon at index Polygon_Index for TileSet physics layer with
   --  index Layer_Id.
   procedure Set_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      One_Way       : Boolean);

   --  Returns whether one-way collisions are enabled for the polygon at index Polygon_Index for TileSet physics
   --  layer with index Layer_Id.
   function Is_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Boolean;

   --  Sets the one-way margin (for one-way platforms) of the polygon at index Polygon_Index for TileSet physics
   --  layer with index Layer_Id.
   procedure Set_Collision_Polygon_One_Way_Margin
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygon_Index  : Integer;
      One_Way_Margin : Float);

   --  Returns the one-way margin (for one-way platforms) of the polygon at index Polygon_Index for TileSet
   --  physics layer with index Layer_Id.
   function Get_Collision_Polygon_One_Way_Margin
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Float;

   --  ID of the terrain set that the tile uses.
   procedure Set_Terrain_Set (Self : Godot.TileData.TileData; Terrain_Set : Integer);

   --  ID of the terrain set that the tile uses.
   function Get_Terrain_Set (Self : Godot.TileData.TileData) return Integer;

   --  ID of the terrain from the terrain set that the tile uses.
   procedure Set_Terrain (Self : Godot.TileData.TileData; Terrain : Integer);

   --  ID of the terrain from the terrain set that the tile uses.
   function Get_Terrain (Self : Godot.TileData.TileData) return Integer;

   --  Sets the tile's terrain bit for the given Peering_Bit direction. To check that a direction is valid, use
   --  Is_Valid_Terrain_Peering_Bit.
   procedure Set_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor;
      Terrain     : Integer);

   --  Returns the tile's terrain bit for the given Peering_Bit direction. To check that a direction is valid,
   --  use Is_Valid_Terrain_Peering_Bit.
   function Get_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Integer;

   --  Returns whether the given Peering_Bit direction is valid for this tile.
   function Is_Valid_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Boolean;

   --  Sets the navigation polygon for the TileSet navigation layer with index Layer_Id.
   procedure Set_Navigation_Polygon
     (Self               : Godot.TileData.TileData;
      Layer_Id           : Integer;
      Navigation_Polygon : Godot.NavigationPolygon.NavigationPolygon'Class);

   --  Returns the navigation polygon of the tile for the TileSet navigation layer with index Layer_Id.
   --  Flip_H, Flip_V, and Transpose allow transforming the returned polygon.
   function Get_Navigation_Polygon
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.NavigationPolygon.NavigationPolygon'Class;

   --  Relative probability of this tile being selected when drawing a pattern of random tiles.
   procedure Set_Probability (Self : Godot.TileData.TileData; Probability : Float);

   --  Relative probability of this tile being selected when drawing a pattern of random tiles.
   function Get_Probability (Self : Godot.TileData.TileData) return Float;

   --  Sets the tile's custom data value for the TileSet custom data layer with name Layer_Name.
   procedure Set_Custom_Data
     (Self       : Godot.TileData.TileData;
      Layer_Name : Godot.GString;
      Value      : Godot.Variant);

   --  Returns the custom data value for custom data layer named Layer_Name. To check if a custom data layer
   --  exists, use Has_Custom_Data.
   function Get_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Godot.Variant;

   --  Returns whether there exists a custom data layer named Layer_Name.
   function Has_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Boolean;

   --  Sets the tile's custom data value for the TileSet custom data layer with index Layer_Id.
   procedure Set_Custom_Data_By_Layer_Id
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Value    : Godot.Variant);

   --  Returns the custom data value for custom data layer with index Layer_Id.
   function Get_Custom_Data_By_Layer_Id (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Variant;

   --  Make Extended, an Ada type derived from TileData, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileData.TileData with private;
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
        (Extended, Name, "TileData", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TileData;
