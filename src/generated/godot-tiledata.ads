--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.Material;
limited with Godot.NavigationPolygon;
limited with Godot.OccluderPolygon2D;
limited with Godot.TileSet;

package Godot.TileData is

   type TileData is new Godot.Object.Object with null record;

   --  A new TileData, like TileData.new () in GDScript.
   function Create return TileData'Class;

   procedure Set_Flip_H (Self : Godot.TileData.TileData; Flip_H : Boolean);

   function Get_Flip_H (Self : Godot.TileData.TileData) return Boolean;

   procedure Set_Flip_V (Self : Godot.TileData.TileData; Flip_V : Boolean);

   function Get_Flip_V (Self : Godot.TileData.TileData) return Boolean;

   procedure Set_Transpose (Self : Godot.TileData.TileData; Transpose : Boolean);

   function Get_Transpose (Self : Godot.TileData.TileData) return Boolean;

   procedure Set_Material (Self : Godot.TileData.TileData; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.TileData.TileData) return Godot.Material.Material'Class;

   procedure Set_Texture_Origin (Self : Godot.TileData.TileData; Texture_Origin : Godot.Vector2i);

   function Get_Texture_Origin (Self : Godot.TileData.TileData) return Godot.Vector2i;

   procedure Set_Modulate (Self : Godot.TileData.TileData; Modulate : Godot.Color);

   function Get_Modulate (Self : Godot.TileData.TileData) return Godot.Color;

   procedure Set_Z_Index (Self : Godot.TileData.TileData; Z_Index : Integer);

   function Get_Z_Index (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Y_Sort_Origin (Self : Godot.TileData.TileData; Y_Sort_Origin : Integer);

   function Get_Y_Sort_Origin (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Occluder_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer);

   function Get_Occluder_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer;

   procedure Add_Occluder_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer);

   procedure Remove_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer);

   procedure Set_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.OccluderPolygon2D.OccluderPolygon2D'Class);

   function Get_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Flip_H        : Boolean := False;
      Flip_V        : Boolean := False;
      Transpose     : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class;

   procedure Set_Occluder
     (Self             : Godot.TileData.TileData;
      Layer_Id         : Integer;
      Occluder_Polygon : Godot.OccluderPolygon2D.OccluderPolygon2D'Class);

   function Get_Occluder
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class;

   procedure Set_Constant_Linear_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Godot.Vector2);

   function Get_Constant_Linear_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Vector2;

   procedure Set_Constant_Angular_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Float);

   function Get_Constant_Angular_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Float;

   procedure Set_Collision_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer);

   function Get_Collision_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer;

   procedure Add_Collision_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer);

   procedure Remove_Collision_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer);

   procedure Set_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.PackedVector2Array);

   function Get_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Godot.PackedVector2Array;

   procedure Set_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      One_Way       : Boolean);

   function Is_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Boolean;

   procedure Set_Collision_Polygon_One_Way_Margin
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygon_Index  : Integer;
      One_Way_Margin : Float);

   function Get_Collision_Polygon_One_Way_Margin
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Float;

   procedure Set_Terrain_Set (Self : Godot.TileData.TileData; Terrain_Set : Integer);

   function Get_Terrain_Set (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Terrain (Self : Godot.TileData.TileData; Terrain : Integer);

   function Get_Terrain (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor;
      Terrain     : Integer);

   function Get_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Integer;

   function Is_Valid_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Boolean;

   procedure Set_Navigation_Polygon
     (Self               : Godot.TileData.TileData;
      Layer_Id           : Integer;
      Navigation_Polygon : Godot.NavigationPolygon.NavigationPolygon'Class);

   function Get_Navigation_Polygon
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.NavigationPolygon.NavigationPolygon'Class;

   procedure Set_Probability (Self : Godot.TileData.TileData; Probability : Float);

   function Get_Probability (Self : Godot.TileData.TileData) return Float;

   procedure Set_Custom_Data
     (Self       : Godot.TileData.TileData;
      Layer_Name : Godot.GString;
      Value      : Godot.Variant);

   function Get_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Godot.Variant;

   function Has_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Boolean;

   procedure Set_Custom_Data_By_Layer_Id
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Value    : Godot.Variant);

   function Get_Custom_Data_By_Layer_Id (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Variant;

   --  Make Extended, an Ada type derived from TileData, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileData.TileData with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileData;
