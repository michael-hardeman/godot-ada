with Godot.Global_Scope;
with Godot.RefCounted;

package body Smoke.Scripted is

   use Godot;

   --  check (ok: bool, what: String): a check made by the GDScript.
   procedure Script_Check (Self : in out Scripted; Arguments : Variant_Array) is
      pragma Unreferenced (Self);
   begin
      Check (To_Boolean (Arguments (1)), "GDScript: " & To_String (To_GString (Arguments (2))));
   end Script_Check;

   --  add (a: int, b: int) -> int
   procedure Add (Self : in out Scripted; Arguments : Variant_Array; Result : in out Variant) is
      pragma Unreferenced (Self);
   begin
      Result := To_Variant (To_Integer (Arguments (1)) + To_Integer (Arguments (2)));
   end Add;

   --  echo (value: Variant) -> Variant
   procedure Echo (Self : in out Scripted; Arguments : Variant_Array; Result : in out Variant) is
      pragma Unreferenced (Self);
   begin
      Result := Arguments (1);
   end Echo;

   --  make_counter () -> Object: a new RefCounted, whose only reference goes to the caller.
   procedure Make_Counter (Self : in out Scripted; Arguments : Variant_Array; Result : in out Variant) is
      pragma Unreferenced (Self, Arguments);
   begin
      Result := To_Variant (RefCounted.Create);
   end Make_Counter;

   function Get_Speed (Self : Scripted) return Variant is (To_Variant (Self.Speed));

   procedure Set_Speed (Self : in out Scripted; Value : Variant) is
   begin
      Self.Speed := To_Float (Value);
   end Set_Speed;

   function Get_Label (Self : Scripted) return Variant is
      pragma Unreferenced (Self);
   begin
      return "ada";
   end Get_Label;

   --  script_done (): the GDScript is through; check the calls it cannot make without stopping.
   procedure Script_Done (Self : in out Scripted; Arguments : Variant_Array) is
      pragma Unreferenced (Arguments);

      function Refused (Arguments : Variant_Array) return Boolean is
         Unused : Variant;
      begin
         Unused := Self.Call ("add", Arguments);
         return False;
      exception
         when Godot_Error =>
            return True;
      end Refused;
   begin
      Check (Refused ([1]), "a call with too few arguments is refused");
      Check (Refused ([1, 2, 3]), "a call with too many arguments is refused");
      Check (Refused (["one", 2]), "an argument Godot cannot convert is refused");
      Check (To_Integer (Self.Call ("add", [2.0, 3])) = 5, "a float argument is converted to the declared int");
      Check (To_Float (Self.Get ("speed")) = Self.Speed, "Object.Get reads the property through the getter");
      Done := True;
   end Script_Done;

   procedure Register is
   begin
      Scripted_Class.Register;
      Scripted_Class.Add_Method ("check", Script_Check'Access, [("ok", TYPE_BOOL), ("what", TYPE_STRING)]);
      Scripted_Class.Add_Method ("add", Add'Access, [("a", TYPE_INT), ("b", TYPE_INT)], Result => TYPE_INT);
      Scripted_Class.Add_Method ("echo", Echo'Access, [("value", TYPE_NIL)], Result => TYPE_NIL);
      Scripted_Class.Add_Method ("make_counter", Make_Counter'Access, Result => TYPE_OBJECT);
      Scripted_Class.Add_Method ("script_done", Script_Done'Access);
      Scripted_Class.Add_Property
        ("speed", TYPE_FLOAT, Get_Speed'Access, Set_Speed'Access, Global_Scope.PROPERTY_HINT_RANGE, "0,1000,0.5");
      Scripted_Class.Add_Property ("label", TYPE_STRING, Get_Label'Access);
      Scripted_Class.Add_Signal ("pinged", [("count", TYPE_INT)]);
   end Register;

end Smoke.Scripted;
