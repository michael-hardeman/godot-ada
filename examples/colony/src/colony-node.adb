with Ada.Real_Time;
with Interfaces;
with Godot.Global_Scope;
with Godot.Object;
with Colony_Economy; use Colony_Economy;

package body Colony.Node is

   use Godot;
   use Colony_World;
   use Ada.Strings.Unbounded;

   TILE : constant Float := 16.0;  --  pixels per cell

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

   procedure Report (Self : in out Colony_Node) is
      Tools : constant Natural := Sold (Self.World.all) (Tool);
   begin
      Sync_Tiles (Self);
      Self.Queue_Redraw;
      if Tools /= Self.Tools_Sold then
         Self.Tools_Sold := Tools;
         Self.Emit_Signal ("tools_sold", [To_Variant (Long_Long_Integer (Tools))]);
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

   --  attach (ground: TileMapLayer, buildings: TileMapLayer)
   procedure Attach (Self : in out Colony_Node; Arguments : Variant_Array) is
   begin
      Self.Ground := TileMapLayer.TileMapLayer (To_Object (Arguments (1)));
      Self.Buildings := TileMapLayer.TileMapLayer (To_Object (Arguments (2)));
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

   procedure New_Colony_Method (Self : in out Colony_Node; Seed : Long_Long_Integer) renames New_Colony;
   package New_Colony_Binding is new Colony_Class.Procedure_1 (Long_Long_Integer, TYPE_INT, New_Colony_Method);

   function Kind_Named (Name : String; Kind : out Structure) return Boolean is
   begin
      Kind := Structure'Value (Name);
      return Kind /= Nothing;
   exception
      when Constraint_Error =>
         return False;
   end Kind_Named;

   --  build (kind: String, cell: Vector2i, facing: int) -> String: "" if built, or why not.
   procedure Build_Method (Self : in out Colony_Node; Arguments : Variant_Array; Result : in out Variant) is
      Kind_Name : constant String := To_String (To_GString (Arguments (1)));
      Cell      : constant Vector2i := To_Vector2i (Arguments (2));
      Facing    : constant Long_Long_Integer := To_Integer (Arguments (3));
      Kind      : Structure;
   begin
      if not Kind_Named (Kind_Name, Kind) then
         Result := To_Variant (String'("unknown building"));
         return;
      end if;
      Result := To_Variant
        (String'(case Build (Self.World.all, Kind, (Cell.X, Cell.Y), Direction'Val (Facing mod 4)) is
            when Built         => "",
            when No_Money      => "not enough money",
            when Occupied      => "something is already there",
            when Out_Of_Bounds => "off the map",
            when Wrong_Ground  => (if Kind = Mine then "mines go on ore" else "needs open ground"),
            when No_Access     => "nowhere to walk to it from"));
      Report (Self);
   end Build_Method;

   --  demolish (cell: Vector2i) -> bool
   function Demolish_Method (Self : in out Colony_Node; Cell : Vector2i) return Boolean is
      Done : constant Boolean := Demolish (Self.World.all, (Cell.X, Cell.Y));
   begin
      Report (Self);
      return Done;
   end Demolish_Method;
   package Demolish_Binding is new Colony_Class.Function_1
     (Vector2i, TYPE_VECTOR2I, Boolean, TYPE_BOOL, Demolish_Method);

   --  describe (cell: Vector2i) -> String
   function Describe_Method (Self : in out Colony_Node; Cell : Vector2i) return GString is
     (if In_Map ((Cell.X, Cell.Y)) then +Describe (Self.World.all, (Cell.X, Cell.Y)) else +"");
   package Describe_Binding is new Colony_Class.Function_1
     (Vector2i, TYPE_VECTOR2I, GString, TYPE_STRING, Describe_Method);

   --  cost (kind: String) -> String, such as "60.00"
   function Cost_Method (Self : in out Colony_Node; Kind_Name : GString) return GString is
      pragma Unreferenced (Self);
      Kind : Structure;
   begin
      return (if Kind_Named (To_String (Kind_Name), Kind) then +Money_Image (COSTS (Kind)) else +"");
   end Cost_Method;
   package Cost_Binding is new Colony_Class.Function_1 (GString, TYPE_STRING, GString, TYPE_STRING, Cost_Method);

   --  step_ticks (count: int): run the colony by hand, for the self-test, faster than real time.
   procedure Step_Ticks (Self : in out Colony_Node; Count : Long_Long_Integer) is
   begin
      Run (Self, Natural (Long_Long_Integer'Max (0, Long_Long_Integer'Min (1_000_000, Count))));
   end Step_Ticks;
   package Step_Binding is new Colony_Class.Procedure_1 (Long_Long_Integer, TYPE_INT, Step_Ticks);

   function To_Packed (C : Counts) return PackedInt64Array is
      Result : PackedInt64Array;
   begin
      for N of C loop
         if Append (Result, Long_Long_Integer (N)) then
            raise Godot_Error with "cannot grow an array";
         end if;
      end loop;
      return Result;
   end To_Packed;

   function Cents (C : Coins) return Long_Long_Integer is (Long_Long_Integer (C * 100));

   --  goods (which: String) -> PackedInt64Array, one count per good (log, ore, plank, iron, tool): "produced",
   --  "consumed", "sold", "lost" or "in_world".
   function Goods (Self : in out Colony_Node; Which : GString) return PackedInt64Array is
      Name : constant String := To_String (Which);
   begin
      return To_Packed (if Name = "produced" then Produced (Self.World.all)
                        elsif Name = "consumed" then Consumed (Self.World.all)
                        elsif Name = "sold" then Sold (Self.World.all)
                        elsif Name = "lost" then Lost (Self.World.all)
                        else In_World (Self.World.all));
   end Goods;
   package Goods_Binding is new Colony_Class.Function_1
     (GString, TYPE_STRING, PackedInt64Array, TYPE_PACKED_INT64_ARRAY, Goods);

   --  ledger () -> PackedInt64Array of cents: spent, income, wages, refunds.
   function Ledger_Method (Self : in out Colony_Node) return PackedInt64Array is
      type Entries is array (1 .. 4) of Coins;
      Books  : constant Ledger := Accounts (Self.World.all);
      Result : PackedInt64Array;
   begin
      for C of Entries'[Books.Spent, Books.Income, Books.Wages, Books.Refunds] loop
         if Append (Result, Cents (C)) then
            raise Godot_Error with "cannot grow an array";
         end if;
      end loop;
      return Result;
   end Ledger_Method;
   package Ledger_Binding is new Colony_Class.Function_0 (PackedInt64Array, TYPE_PACKED_INT64_ARRAY, Ledger_Method);

   --  prices () -> PackedStringArray, the market's price for each good.
   function Prices_Method (Self : in out Colony_Node) return PackedStringArray is
      Result : PackedStringArray;
   begin
      for P of Prices (Self.World.all) loop
         if Append (Result, +Money_Image (P)) then
            raise Godot_Error with "cannot grow an array";
         end if;
      end loop;
      return Result;
   end Prices_Method;
   package Prices_Binding is new Colony_Class.Function_0 (PackedStringArray, TYPE_PACKED_STRING_ARRAY, Prices_Method);

   ----------------
   -- Properties --
   ----------------

   function Money_Of (Self : Colony_Node) return Variant is (To_Variant (Money_Image (Money (Self.World.all))));
   function Money_Cents_Of (Self : Colony_Node) return Variant is (To_Variant (Cents (Money (Self.World.all))));
   function Tick_Of (Self : Colony_Node) return Variant is (To_Variant (Long_Long_Integer (Tick (Self.World.all))));
   function Workers_Of (Self : Colony_Node) return Variant is
     (To_Variant (Long_Long_Integer (Worker_Count (Self.World.all))));
   function Belt_Of (Self : Colony_Node) return Variant is
     (To_Variant (Long_Long_Integer (Belt_Deliveries (Self.World.all))));
   function Usec_Of (Self : Colony_Node) return Variant is (To_Variant (Self.Step_Usec));
   function Error_Of (Self : Colony_Node) return Variant is (To_Variant (To_String (Self.Last_Error)));
   function Map_Size_Of (Self : Colony_Node) return Variant is
      pragma Unreferenced (Self);
   begin
      return To_Variant (Vector2i'(WIDTH, HEIGHT));
   end Map_Size_Of;

   function Speed_Of (Self : Colony_Node) return Long_Long_Integer is (Long_Long_Integer (Self.Speed));

   procedure Set_Speed (Self : in out Colony_Node; Value : Long_Long_Integer) is
   begin
      Self.Speed := Natural (Long_Long_Integer'Max (0, Long_Long_Integer'Min (16, Value)));
   end Set_Speed;

   package Speed_Property is new Colony_Class.Typed_Property (Long_Long_Integer, TYPE_INT, Speed_Of, Set_Speed);

   --  state: the whole colony as text. Setting it loads a colony; text that is not a sound save leaves the colony as
   --  it was, and says why in last_error.
   function State_Of (Self : Colony_Node) return GString is (+Save (Self.World.all));

   procedure Set_State (Self : in out Colony_Node; Value : GString) is
      Loaded : constant World_Access := Load (To_String (Value), Self.Last_Error);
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

   package State_Property is new Colony_Class.Typed_Property (GString, TYPE_STRING, State_Of, Set_State);

   procedure Register is
   begin
      Colony_Class.Register;
      Colony_Class.Add_Signal ("tools_sold", [("count", TYPE_INT)]);
      Colony_Class.Add_Method ("attach", Attach'Access, [("ground", TYPE_OBJECT), ("buildings", TYPE_OBJECT)]);
      New_Colony_Binding.Add ("new_colony", "seed");
      Colony_Class.Add_Method
        ("build", Build_Method'Access, [("kind", TYPE_STRING), ("cell", TYPE_VECTOR2I), ("facing", TYPE_INT)],
         Result => TYPE_STRING);
      Demolish_Binding.Add ("demolish", "cell");
      Describe_Binding.Add ("describe", "cell");
      Cost_Binding.Add ("cost", "kind");
      Step_Binding.Add ("step_ticks", "count");
      Goods_Binding.Add ("goods", "which");
      Ledger_Binding.Add ("ledger");
      Prices_Binding.Add ("prices");
      Speed_Property.Add ("speed", Global_Scope.PROPERTY_HINT_RANGE, "0,16,1");
      State_Property.Add ("state", Usage => Global_Scope.PROPERTY_USAGE_NONE);
      Colony_Class.Add_Property ("money", TYPE_STRING, Money_Of'Access);
      Colony_Class.Add_Property ("money_cents", TYPE_INT, Money_Cents_Of'Access);
      Colony_Class.Add_Property ("tick", TYPE_INT, Tick_Of'Access);
      Colony_Class.Add_Property ("workers", TYPE_INT, Workers_Of'Access);
      Colony_Class.Add_Property ("belt_deliveries", TYPE_INT, Belt_Of'Access);
      Colony_Class.Add_Property ("step_usec", TYPE_INT, Usec_Of'Access);
      Colony_Class.Add_Property ("last_error", TYPE_STRING, Error_Of'Access);
      Colony_Class.Add_Property ("map_size", TYPE_VECTOR2I, Map_Size_Of'Access);
   end Register;

end Colony.Node;
