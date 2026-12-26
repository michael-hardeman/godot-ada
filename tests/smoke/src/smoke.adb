with Ada.Exceptions;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Node2D;
with Godot.Object;
with Godot.RefCounted;
with Smoke.Mover;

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

   procedure Strings is
      Text : constant GString := +"héllo wörld";
      Copy : constant GString := Text;
   begin
      Check (To_String (Text) = "héllo wörld", "UTF-8 round trip: " & To_String (Text));
      Check (Copy = Text, "GString equality after copy");
      Check (Length (Text) = 11, "GString length is" & Length (Text)'Image);
      Check (To_String (To_Upper (Text)) = "HÉLLO WÖRLD", "To_Upper: " & To_String (To_Upper (Text)));
      Check (To_String (StringName'(+"name")) = "name", "StringName round trip");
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
      Number : constant Variant := To_Variant (Long_Long_Integer'(42));
      Text   : constant Variant := To_Variant ("text");
      Point  : constant Variant := To_Variant (Vector2'(1.0, 2.0));
   begin
      Check (Get_Type (Number) = TYPE_INT, "Variant type of an int");
      Check (To_Integer (Number) = 42, "Variant int round trip");
      Check (To_String (To_GString (Text)) = "text", "Variant string round trip");
      Check (To_Vector2 (Point) = (1.0, 2.0), "Variant Vector2 round trip");
      Check (Get_Type (NIL) = TYPE_NIL, "NIL is nil");
   end Variants;

   procedure Objects is
      Item : constant Node2D.Node2D'Class := Node2D.Create;
      Base : constant Node.Node'Class := Item;
   begin
      Item.Set_Name (+"Smoky");
      Check (To_String (Base.Get_Name) = "Smoky", "Node name round trip");
      Check (To_String (Item.Get_Class) = "Node2D", "class name is " & To_String (Item.Get_Class));
      Item.Set_Position ((X => 1.5, Y => -2.0));
      Check (Item.Get_Position = (1.5, -2.0), "Node2D position round trip");
      Check (Item.Is_Class (+"CanvasItem"), "Node2D is a CanvasItem");
      Object.Free (Item);

      declare
         Counted : constant RefCounted.RefCounted'Class := RefCounted.Create;
         Second  : constant RefCounted.RefCounted'Class := Counted;
      begin
         Check (Counted.Get_Reference_Count = 2, "two wrappers, two references:" & Counted.Get_Reference_Count'Image);
         pragma Unreferenced (Second);
      end;
   end Objects;

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level /= Godot.Extension.Scene then
         return;
      end if;
      begin
         Strings;
         Vectors;
         Variants;
         Objects;
         Mover.Mover_Class.Register;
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
