with Ada.Real_Time;
with Interfaces;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Object_Values;
with Colony_Economy; use Colony_Economy;

package body Colony.Node is

   use Godot;
   use Colony_World;
   use Ada.Strings.Unbounded;

   TILE : constant Float := 16.0;  --  pixels per cell

   type Coins_Array is array (Positive range <>) of Coins;

   GOOD_COLORS : constant array (Good) of Color :=
     [Log => (0.55, 0.35, 0.17, 1.0), Ore => (0.45, 0.45, 0.52, 1.0), Plank => (0.93, 0.76, 0.45, 1.0),
      Iron => (0.75, 0.82, 0.9, 1.0), Tool => (1.0, 0.84, 0.2, 1.0)];

   function Money_Image (C : Coins) return String is
      S : constant String := Coins'Image (C);
   begin
      return (if S (S'First) = ' ' then S (S'First + 1 .. S'Last) else S);
   end Money_Image;

   function Center (X, Y : Float) return Vector2 is ((X * TILE + TILE / 2.0, Y * TILE + TILE / 2.0));

   --  The tile map's look of one cell: ground in the first layer, then a road, belt or building on top.
   --  The atlas main.gd builds has the terrains in row 0, road and the four belts in row 1, the buildings in row 2.
   procedure Draw_Cell (Self : Colony_Node; P : Point) is
      Where : constant Vector2i := (P.X, P.Y);
      Kind  : constant Structure := Built (Self.World.all, P);
   begin
      Self.Ground.Set_Cell (Where, 0, (Terrain'Pos (Ground (Self.World.all, P)), 0));
      case Kind is
         when Nothing =>
            Self.Buildings.Erase_Cell (Where);
         when Road =>
            Self.Buildings.Set_Cell (Where, 0, (0, 1));
         when Belt =>
            Self.Buildings.Set_Cell (Where, 0, (1 + Direction'Pos (Facing (Self.World.all, P)), 1));
         when Building_Kind =>
            Self.Buildings.Set_Cell (Where, 0, (Structure'Pos (Kind) - Structure'Pos (Building_Kind'First), 2));
      end case;
   end Draw_Cell;

   procedure Sync_Tiles (Self : in out Colony_Node) is
   begin
      if Self.World = null or else Self.Ground.Is_Null then
         return;
      end if;
      for P of Take_Changes (Self.World.all) loop
         Draw_Cell (Self, P);
      end loop;
   end Sync_Tiles;

   package Tools_Sold is new Colony_Class.Signal_1 (Long_Long_Integer, "tools_sold", "count");

   procedure Report (Self : in out Colony_Node) is
      Tools : constant Natural := Sold (Self.World.all) (Tool);
   begin
      Sync_Tiles (Self);
      Self.Queue_Redraw;
      if Tools /= Self.Tools_Sold then
         Self.Tools_Sold := Tools;
         Tools_Sold.Emit (Self, Long_Long_Integer (Tools));
      end if;
   end Report;

   procedure Run (Self : in out Colony_Node; Ticks : Natural) is
      use Ada.Real_Time;
      Start : constant Time := Clock;
   begin
      for Unused in 1 .. Ticks loop
         Step (Self.World.all);
      end loop;
      Self.Step_Usec := Long_Long_Integer (To_Duration (Clock - Start) * 1_000_000);
      Report (Self);
   end Run;

   procedure Physics_Process (Self : in out Colony_Node; Delta_Value : Long_Float) is
      pragma Unreferenced (Delta_Value);  --  a fixed number of ticks per physics frame keeps the colony frame-rate free
   begin
      if Self.World /= null and then Self.Speed > 0 then
         Run (Self, Self.Speed);
      end if;
   end Physics_Process;

   procedure Draw (Self : in out Colony_Node) is
      X, Y   : Float;
      Loaded : Boolean;
      Cargo  : Good;
      Item   : Good;
   begin
      if Self.World = null then
         return;
      end if;
      for CY in 0 .. HEIGHT - 1 loop
         for CX in 0 .. WIDTH - 1 loop
            if Has_Item (Self.World.all, (CX, CY), Item) then
               Self.Draw_Rect (((Float (CX) * TILE + 5.0, Float (CY) * TILE + 5.0), (6.0, 6.0)), GOOD_COLORS (Item));
            end if;
            declare
               Done : constant Float := Progress (Self.World.all, (CX, CY));
            begin
               if Done > 0.0 then
                  Self.Draw_Rect (((Float (CX) * TILE + 1.0, Float (CY) * TILE + 13.0), (14.0 * Done, 2.0)),
                                  (0.4, 1.0, 0.4, 0.9));
               end if;
            end;
         end loop;
      end loop;
      for I in 1 .. Worker_Count (Self.World.all) loop
         Worker (Self.World.all, I, X, Y, Loaded, Cargo);
         Self.Draw_Circle (Center (X, Y), 4.0, (0.1, 0.1, 0.12, 1.0));
         Self.Draw_Circle (Center (X, Y), 3.0, (0.95, 0.55, 0.35, 1.0));
         if Loaded then
            Self.Draw_Rect (((X * TILE + 9.0, Y * TILE + 1.0), (6.0, 6.0)), GOOD_COLORS (Cargo));
         end if;
      end loop;
   end Draw;

   procedure New_Colony (Self : in out Colony_Node; Seed : Long_Long_Integer) is
   begin
      Free (Self.World);
      Self.World := New_World (Interfaces.Unsigned_32 (Seed mod 2 ** 32));
      Self.Tools_Sold := 0;
      Report (Self);
   end New_Colony;

   procedure Ready (Self : in out Colony_Node) is
   begin
      if Self.World = null then
         New_Colony (Self, 1);
      end if;
   end Ready;

   procedure Notification (Self : in out Colony_Node; What : Integer) is
   begin
      if What = Object.NOTIFICATION_PREDELETE then
         Free (Self.World);
      end if;
   end Notification;

   -------------
   -- Methods --
   -------------

   package Layers is new Godot.Object_Values (TileMapLayer.TileMapLayer);
   use Layers;

   --  attach (ground: TileMapLayer, buildings: TileMapLayer): the layers to draw the colony on.
   procedure Attach (Self : in out Colony_Node; Ground, Buildings : TileMapLayer.TileMapLayer) is
   begin
      Self.Ground := Ground;
      Self.Buildings := Buildings;
      Self.Ground.Clear;
      Self.Buildings.Clear;
      for Y in 0 .. HEIGHT - 1 loop
         for X in 0 .. WIDTH - 1 loop
            Draw_Cell (Self, (X, Y));
         end loop;
      end loop;
      declare
         Unused : constant Cell_List := Take_Changes (Self.World.all);
      begin
         null;
      end;
   end Attach;

   package Attach_Method is new Colony_Class.Procedure_2
     (TileMapLayer.TileMapLayer, TileMapLayer.TileMapLayer, Attach, "attach", "ground", "buildings")
     with Unreferenced;

   package New_Colony_Method is new Colony_Class.Procedure_1 (Long_Long_Integer, New_Colony, "new_colony", "seed")
     with Unreferenced;

   function Kind_Named (Name : String; Kind : out Structure) return Boolean is
   begin
      Kind := Structure'Value (Name);
      return Kind /= Nothing;
   exception
      when Constraint_Error =>
         return False;
   end Kind_Named;

   --  build (kind: String, cell: Vector2i, facing: int) -> String: "" if built, or why not.
   function Build_Here (Self : in out Colony_Node; Kind_Name : String; Cell : Vector2i; Facing : Long_Long_Integer)
     return String
   is
      Kind : Structure;
   begin
      if not Kind_Named (Kind_Name, Kind) then
         return "unknown building";
      end if;
      return Result : constant String :=
        (case Build (Self.World.all, Kind, (Cell.X, Cell.Y), Direction'Val (Facing mod 4)) is
            when Built         => "",
            when No_Money      => "not enough money",
            when Occupied      => "something is already there",
            when Out_Of_Bounds => "off the map",
            when Wrong_Ground  => (if Kind = Mine then "mines go on ore" else "needs open ground"),
            when No_Access     => "nowhere to walk to it from")
      do
         Report (Self);
      end return;
   end Build_Here;

   package Build_Method is new Colony_Class.Function_3
     (String, Vector2i, Long_Long_Integer, String, Build_Here, "build", "kind", "cell", "facing") with Unreferenced;

   --  demolish (cell: Vector2i) -> bool
   function Demolish_Here (Self : in out Colony_Node; Cell : Vector2i) return Boolean is
      Done : constant Boolean := Demolish (Self.World.all, (Cell.X, Cell.Y));
   begin
      Report (Self);
      return Done;
   end Demolish_Here;

   package Demolish_Method is new Colony_Class.Function_1 (Vector2i, Boolean, Demolish_Here, "demolish", "cell")
     with Unreferenced;

   --  describe (cell: Vector2i) -> String
   function Describe_Cell (Self : in out Colony_Node; Cell : Vector2i) return String is
     (if In_Map ((Cell.X, Cell.Y)) then Describe (Self.World.all, (Cell.X, Cell.Y)) else "");

   package Describe_Method is new Colony_Class.Function_1 (Vector2i, String, Describe_Cell, "describe", "cell")
     with Unreferenced;

   --  cost (kind: String) -> String, such as "60.00"
   function Cost_Of (Self : in out Colony_Node; Kind_Name : String) return String is
      pragma Unreferenced (Self);
      Kind : Structure;
   begin
      return (if Kind_Named (Kind_Name, Kind) then Money_Image (COSTS (Kind)) else "");
   end Cost_Of;

   package Cost_Method is new Colony_Class.Function_1 (String, String, Cost_Of, "cost", "kind") with Unreferenced;

   --  step_ticks (count: int): run the colony by hand, for the self-test, faster than real time.
   procedure Step_Ticks (Self : in out Colony_Node; Count : Long_Long_Integer) is
   begin
      Run (Self, Natural (Long_Long_Integer'Max (0, Long_Long_Integer'Min (1_000_000, Count))));
   end Step_Ticks;

   package Step_Method is new Colony_Class.Procedure_1 (Long_Long_Integer, Step_Ticks, "step_ticks", "count")
     with Unreferenced;

   function To_Packed (C : Counts) return PackedInt64Array is
      Result : PackedInt64Array;
   begin
      for N of C loop
         Append (Result, Long_Long_Integer (N));
      end loop;
      return Result;
   end To_Packed;

   function Cents (C : Coins) return Long_Long_Integer is (Long_Long_Integer (C * 100));

   --  goods (which: String) -> PackedInt64Array, one count per good (log, ore, plank, iron, tool): "produced",
   --  "consumed", "sold", "lost" or "in_world".
   function Goods (Self : in out Colony_Node; Which : String) return PackedInt64Array is
     (To_Packed (if Which = "produced" then Produced (Self.World.all)
                 elsif Which = "consumed" then Consumed (Self.World.all)
                 elsif Which = "sold" then Sold (Self.World.all)
                 elsif Which = "lost" then Lost (Self.World.all)
                 else In_World (Self.World.all)));

   package Goods_Method is new Colony_Class.Function_1 (String, PackedInt64Array, Goods, "goods", "which")
     with Unreferenced;

   --  ledger () -> PackedInt64Array of cents: spent, income, wages, refunds.
   function Ledger_Of (Self : in out Colony_Node) return PackedInt64Array is
      Books  : constant Ledger := Accounts (Self.World.all);
      Result : PackedInt64Array;
   begin
      for C of Coins_Array'[Books.Spent, Books.Income, Books.Wages, Books.Refunds] loop
         Append (Result, Cents (C));
      end loop;
      return Result;
   end Ledger_Of;

   package Ledger_Method is new Colony_Class.Function_0 (PackedInt64Array, Ledger_Of, "ledger") with Unreferenced;

   --  prices () -> PackedStringArray, the market's price for each good.
   function Prices_Of (Self : in out Colony_Node) return PackedStringArray is
      Result : PackedStringArray;
   begin
      for P of Prices (Self.World.all) loop
         Append (Result, +Money_Image (P));
      end loop;
      return Result;
   end Prices_Of;

   package Prices_Method is new Colony_Class.Function_0 (PackedStringArray, Prices_Of, "prices") with Unreferenced;

   ----------------
   -- Properties --
   ----------------

   function Money_Of (Self : Colony_Node) return String is
     (if Self.World = null then "" else Money_Image (Money (Self.World.all)));
   function Money_Cents_Of (Self : Colony_Node) return Long_Long_Integer is
     (if Self.World = null then 0 else Cents (Money (Self.World.all)));
   function Tick_Of (Self : Colony_Node) return Long_Long_Integer is
     (if Self.World = null then 0 else Long_Long_Integer (Tick (Self.World.all)));
   function Workers_Of (Self : Colony_Node) return Long_Long_Integer is
     (if Self.World = null then 0 else Long_Long_Integer (Worker_Count (Self.World.all)));
   function Belt_Of (Self : Colony_Node) return Long_Long_Integer is
     (if Self.World = null then 0 else Long_Long_Integer (Belt_Deliveries (Self.World.all)));
   function Usec_Of (Self : Colony_Node) return Long_Long_Integer is (Self.Step_Usec);
   function Error_Of (Self : Colony_Node) return String is (To_String (Self.Last_Error));

   package Money_Property is new Colony_Class.Read_Only_Property (String, Money_Of, "money") with Unreferenced;
   package Money_Cents_Property is new Colony_Class.Read_Only_Property
     (Long_Long_Integer, Money_Cents_Of, "money_cents") with Unreferenced;
   package Tick_Property is new Colony_Class.Read_Only_Property (Long_Long_Integer, Tick_Of, "tick")
     with Unreferenced;
   package Workers_Property is new Colony_Class.Read_Only_Property (Long_Long_Integer, Workers_Of, "workers")
     with Unreferenced;
   package Belt_Property is new Colony_Class.Read_Only_Property (Long_Long_Integer, Belt_Of, "belt_deliveries")
     with Unreferenced;
   package Usec_Property is new Colony_Class.Read_Only_Property (Long_Long_Integer, Usec_Of, "step_usec")
     with Unreferenced;
   package Error_Property is new Colony_Class.Read_Only_Property (String, Error_Of, "last_error") with Unreferenced;

   --  map_size: the colony's size in cells.
   function Map_Size_Of (Self : Colony_Node) return Vector2i is
      pragma Unreferenced (Self);
   begin
      return (WIDTH, HEIGHT);
   end Map_Size_Of;

   package Map_Size_Property is new Colony_Class.Read_Only_Property (Vector2i, Map_Size_Of, "map_size")
     with Unreferenced;

   --  speed: ticks per physics frame, 0 (paused) to 16.
   function Speed_Of (Self : Colony_Node) return Long_Long_Integer is (Long_Long_Integer (Self.Speed));

   procedure Set_Speed (Self : in out Colony_Node; Value : Long_Long_Integer) is
   begin
      Self.Speed := Natural (Long_Long_Integer'Max (0, Long_Long_Integer'Min (16, Value)));
   end Set_Speed;

   package Speed_Property is new Colony_Class.Property
     (Long_Long_Integer, Speed_Of, Set_Speed, "speed", Global_Scope.PROPERTY_HINT_RANGE, "0,16,1") with Unreferenced;

   --  state: the whole colony as text. Setting it loads a colony; text that is not a sound save leaves the colony as
   --  it was, and says why in last_error.
   function State_Of (Self : Colony_Node) return String is
     (if Self.World = null then "" else Save (Self.World.all));

   procedure Set_State (Self : in out Colony_Node; Value : String) is
      Loaded : constant World_Access := Load (Value, Self.Last_Error);
   begin
      if Loaded = null then
         Global_Scope.Push_Error ("AdaColony: cannot load the colony: " & To_String (Self.Last_Error));
         return;
      end if;
      Free (Self.World);
      Self.World := Loaded;
      Self.Tools_Sold := Sold (Self.World.all) (Tool);
      Report (Self);
   end Set_State;

   package State_Property is new Colony_Class.Property
     (String, State_Of, Set_State, "state", Usage => Global_Scope.PROPERTY_USAGE_NONE) with Unreferenced;

   procedure Register is
   begin
      Colony_Class.Register;
   end Register;

end Colony.Node;
