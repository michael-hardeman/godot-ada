--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.TileMapPattern is

   type TileMapPattern is new Godot.Resource.Resource with null record;

   --  A new TileMapPattern, like TileMapPattern.new () in GDScript.
   function Create return TileMapPattern'Class;

   procedure Set_Cell
     (Self             : Godot.TileMapPattern.TileMapPattern;
      Coords           : Godot.Vector2i;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := -1);

   function Has_Cell (Self : Godot.TileMapPattern.TileMapPattern; Coords : Godot.Vector2i) return Boolean;

   procedure Remove_Cell
     (Self        : Godot.TileMapPattern.TileMapPattern;
      Coords      : Godot.Vector2i;
      Update_Size : Boolean);

   function Get_Cell_Source_Id (Self : Godot.TileMapPattern.TileMapPattern; Coords : Godot.Vector2i) return Integer;

   function Get_Cell_Atlas_Coords
     (Self   : Godot.TileMapPattern.TileMapPattern;
      Coords : Godot.Vector2i) return Godot.Vector2i;

   function Get_Cell_Alternative_Tile
     (Self   : Godot.TileMapPattern.TileMapPattern;
      Coords : Godot.Vector2i) return Integer;

   function Get_Used_Cells (Self : Godot.TileMapPattern.TileMapPattern) return Godot.GArray;

   function Get_Size (Self : Godot.TileMapPattern.TileMapPattern) return Godot.Vector2i;

   procedure Set_Size (Self : Godot.TileMapPattern.TileMapPattern; Size : Godot.Vector2i);

   function Is_Empty (Self : Godot.TileMapPattern.TileMapPattern) return Boolean;

   --  Make Extended, an Ada type derived from TileMapPattern, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileMapPattern.TileMapPattern with private;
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

end Godot.TileMapPattern;
