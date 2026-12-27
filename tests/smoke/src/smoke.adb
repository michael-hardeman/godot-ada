with Ada.Exceptions;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Node2D;
with Godot.Object;
with Godot.RefCounted;
with Godot.Engine;
with Godot.Engine_Math;
with Godot.Packed_Arrays;
with Godot.ItemList;
with Godot.JSON;
with Godot.PhysicsRayQueryParameters2D;
with Smoke.Mover;
with Smoke.Plugin;
with Smoke.Results;
with Smoke.Scripted;
with Smoke.Shapes;
with Smoke.Signals;
with Smoke.Threads;

package body Smoke is

   use Godot;

   Failures : Natural := 0;

   procedure Check (Condition : Boolean; What : String) is
   begin
      if not Condition then
         Failures := Failures + 1;
         Global_Scope.Print ("SMOKE FAIL: " & What);
      end if;
   end Check;

   --  The expected UTF-8 spelled out in bytes, so the checks hold whatever encoding GNAT reads this source in.
   HELLO : constant String :=
     "h" & Character'Val (16#C3#) & Character'Val (16#A9#) & "llo w" & Character'Val (16#C3#) & Character'Val (16#B6#)
     & "rld";
   HELLO_UPPER : constant String :=
     "H" & Character'Val (16#C3#) & Character'Val (16#89#) & "LLO W" & Character'Val (16#C3#) & Character'Val (16#96#)
     & "RLD";

   procedure Strings is
      Text : constant GString := "héllo wörld";  --  A literal: with or without -gnatW8.
      Copy : constant GString := Text;
   begin
      Check (To_String (Text) = HELLO, "UTF-8 literal: " & To_String (Text));
      Check (To_String (GString'(+HELLO)) = HELLO, "UTF-8 round trip through +");
      Check (Copy = Text, "GString equality after copy");
      Check (Length (Text) = 11, "GString length is" & Length (Text)'Image);
      Check (To_String (To_Upper (Text)) = HELLO_UPPER, "To_Upper: " & To_String (To_Upper (Text)));
      Check (To_String (StringName'("name")) = "name", "StringName round trip");
      Check (To_String (GString'(Empty)) = "", "empty GString");
   end Strings;

   procedure Vectors is
      A : constant Vector2 := (X => 3.0, Y => 4.0);
      B : constant Vector2 := A + VECTOR2_ONE;
   begin
      Check (Length (A) = 5.0, "Vector2 length is" & Length (A)'Image);
      Check (B = (4.0, 5.0), "Vector2 + Vector2");
      Check (A * 2.0 = (6.0, 8.0), "Vector2 * float");
      Check (2.0 * A = (6.0, 8.0), "float * Vector2");
   end Vectors;

   procedure Variants is
      Number : constant Variant := 42;
      Text   : constant Variant := "text";
      Point  : constant Variant := To_Variant (Vector2'(1.0, 2.0));
   begin
      Check (Get_Type (Number) = TYPE_INT, "Variant type of an int");
      Check (Get_Type (Text) = TYPE_STRING, "a string literal Variant holds a String");
      Check (To_Float (Variant'(1.5)) = 1.5, "a real literal Variant holds a float");
      Check (To_Integer (Number) = 42, "Variant int round trip");
      Check (To_String (To_GString (Text)) = "text", "Variant string round trip");
      Check (To_Vector2 (Point) = (1.0, 2.0), "Variant Vector2 round trip");
      Check (Get_Type (NIL) = TYPE_NIL, "NIL is nil");
   end Variants;

   procedure Objects is
      Item : constant Node2D.Node2D'Class := Node2D.Create;
      Base : constant Node.Node'Class := Item;
   begin
      Item.Set_Name ("Smoky");
      Check (To_String (Base.Get_Name) = "Smoky", "Node name round trip");
      Check (To_String (Item.Get_Class) = "Node2D", "class name is " & To_String (Item.Get_Class));
      Item.Set_Position ((X => 1.5, Y => -2.0));
      Check (Item.Get_Position = (1.5, -2.0), "Node2D position round trip");
      Check (Item.Is_Class ("CanvasItem"), "Node2D is a CanvasItem");
      Object.Free (Item);

      declare
         Counted : constant RefCounted.RefCounted'Class := RefCounted.Create;
         Second  : constant RefCounted.RefCounted'Class := Counted;
      begin
         Check (Counted.Get_Reference_Count = 2, "two wrappers, two references:" & Counted.Get_Reference_Count'Image);
         pragma Unreferenced (Second);
      end;
   end Objects;

   --  ItemList.Add_Item defaults its Texture2D icon to null, which Godot.ItemList sees only through a limited view:
   --  the overload without it passes the null object.
   procedure Defaults is
      List  : constant ItemList.ItemList'Class := ItemList.Create;
      Index : constant Integer := List.Add_Item ("Ada");
   begin
      Check (Index = 0 and then List.Get_Item_Count = 1 and then To_String (List.Get_Item_Text (0)) = "Ada",
             "an overload passes a default the spec cannot name");
      Object.Free (List);
   end Defaults;

   --  A GArray passed where Godot declares Array[RID]; the getter gives back an Array typed by the engine.
   --  The two forms of a method returning Error. JSON.Parse reports through its result only, so the run prints no
   --  engine error.
   procedure Errors is
      use type Global_Scope.Error;
      Parser : constant JSON.JSON'Class := JSON.Create;
   begin
      Check (Parser.Parse ("{") = Global_Scope.ERR_PARSE_ERROR, "the function form gives the Error");
      begin
         Parser.Parse ("{");
         Check (False, "the procedure form raises Godot_Error");
      exception
         when Godot_Error =>
            null;
      end;
      Parser.Parse ("{""a"": 1}");
      Check (To_Integer (Get (Dictionary'(To_Dictionary (Parser.Get_Data)), "a")) = 1, "the procedure form on success");
   end Errors;

   --  Bulk access to a packed array, and its copy on write: Data gives the written array storage of its own.
   procedure Packed_Data is
      type Floats is array (1 .. 4) of Float with Convention => C;
      Values : PackedFloat32Array;
      Copy   : PackedFloat32Array;
   begin
      if Resize (Values, 4) /= 0 then
         Check (False, "Resize a PackedFloat32Array");
         return;
      end if;
      Copy := Values;  --  Shares Values' storage, until one of them is written.
      declare
         View : Floats with Import, Address => Data (Values);
      begin
         View := [1.5, 2.5, 3.5, 4.5];
      end;
      Check (Get (Values, 0) = 1.5 and then Get (Values, 3) = 4.5, "write a packed array through Data");
      Check (Get (Copy, 3) = 0.0, "Data leaves a copy alone");
   end Packed_Data;

   procedure Packed_Views is
      use Godot.Packed_Arrays;

      Points : PackedVector3Array := To_Packed (Vector3_Array'[(1.0, 2.0, 3.0), (4.0, 5.0, 6.0)]);
      Shared : constant PackedVector3Array := Points;
      Sum    : Float := 0.0;

      procedure Double (Items : in out Vector3_Array) is
      begin
         for Item of Items loop
            Item := Item * 2.0;
         end loop;
      end Double;

      procedure Add (Items : Vector3_Array) is
      begin
         for Item of Items loop
            Sum := Sum + Item.X + Item.Y + Item.Z;
         end loop;
      end Add;

      Empty_Bytes : constant PackedByteArray := To_Packed (Byte_Array'[1 .. 0 => 0]);
   begin
      Check (Size (Points) = 2 and then Get (Points, 1) = (4.0, 5.0, 6.0), "To_Packed");
      Update (Points, Double'Access);
      Check (Get (Points, 0) = (2.0, 4.0, 6.0), "Update writes the packed array's elements");
      Check (Get (Shared, 0) = (1.0, 2.0, 3.0), "Update leaves a copy alone");
      Read (Points, Add'Access);
      Check (Sum = 42.0, "Read gives every element:" & Sum'Image);
      Check (To_Array (Points) = Vector3_Array'[(2.0, 4.0, 6.0), (8.0, 10.0, 12.0)], "To_Array");
      Check (Size (Empty_Bytes) = 0 and then To_Array (Empty_Bytes)'Length = 0, "empty packed arrays");
      Check (To_Array (To_Packed (Int64_Array'[1, 1_099_511_627_776])) = Int64_Array'[1, 1_099_511_627_776],
             "Int64_Array round trip");
   end Packed_Views;

   --  The math package Godot computes in Ada against the engine's.
   procedure Native_Math is
      procedure Report (Text : String) is
      begin
         Check (False, "native math: " & Text);
      end Report;
      Checked, Failed : Natural;
   begin
      Godot.Engine_Math.Check (200, Report'Access, Checked, Failed);
      Check (Checked > 300, "native math checked only" & Checked'Image & " subprograms");
      Global_Scope.Print ("SMOKE native math:" & Checked'Image & " subprograms," & Failed'Image & " disagree");
   end Native_Math;

   procedure Typed_Arrays is
      Query : constant PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class :=
        PhysicsRayQueryParameters2D.Create;
      Items : GArray;
   begin
      Push_Back (Items, To_Variant (RID'(Empty)));
      Query.Set_Exclude (Items);
      Check (Size (Query.Get_Exclude) = 1, "an untyped GArray for an Array[RID]:" & Size (Query.Get_Exclude)'Image);
      Check (Is_Typed (Query.Get_Exclude) and then Get_Typed_Builtin (Query.Get_Exclude) = TYPE_RID'Enum_Rep,
             "a returned Array[RID] is typed");
   end Typed_Arrays;

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level = Godot.Extension.Editor then
         Plugin.Register;
      end if;
      if Level /= Godot.Extension.Scene then
         return;
      end if;
      Results.Register;
      Signals.Register;
      Threads.Worker_Class.Register;
      Mover.Mover_Class.Register;
      Scripted.Register;
      Shapes.Register;
      --  In the editor these classes are placeholders that run no Ada code: nothing to check.
      if Engine.Is_Editor_Hint then
         return;
      end if;
      begin
         Strings;
         Vectors;
         Variants;
         Objects;
         Typed_Arrays;
         Packed_Data;
         Packed_Views;
         Native_Math;
         Errors;
         Results.Run;
         Signals.Run;
      exception
         when Error : others =>
            Check (False, "exception " & Ada.Exceptions.Exception_Information (Error));
      end;
   end Initialize;

   function Finish return Integer is
   begin
      Global_Scope.Print (if Failures = 0 then "SMOKE PASS" else "SMOKE FAIL:" & Failures'Image & " checks failed");
      return (if Failures = 0 then 0 else 1);
   end Finish;

end Smoke;
