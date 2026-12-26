with Interfaces.C.Strings;
with System;
with Godot.Global_Scope;
with Godot.Thin;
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

   --  greet (name: String, punctuation: String = "!") -> String
   procedure Greet (Self : in out Scripted; Arguments : Variant_Array; Result : in out Variant) is
      pragma Unreferenced (Self);
   begin
      Result := To_Variant ("Hello " & From_Variant (Arguments (1)) & String'(From_Variant (Arguments (2))));
   end Greet;

   --  static make_name (n: int = 7) -> String
   procedure Make_Name (Arguments : Variant_Array; Result : in out Variant) is
      Image : constant String := To_Integer (Arguments (1))'Image;
   begin
      Result := To_Variant ("n" & Image (Image'First + 1 .. Image'Last));
   end Make_Name;

   --  The typed forms.
   function Health (Self : Scripted) return Long_Long_Integer is (Self.Health);

   procedure Set_Health (Self : in out Scripted; Value : Long_Long_Integer) is
   begin
      Self.Health := Value;
   end Set_Health;

   package Health_Property is new Scripted_Class.Typed_Property (Long_Long_Integer, TYPE_INT, Health, Set_Health);

   function Scale (Self : in out Scripted; Left, Right : Long_Float) return Long_Float is
      pragma Unreferenced (Self);
   begin
      return Left * Right;
   end Scale;

   package Scale_Method is new Scripted_Class.Function_2 (Long_Float, TYPE_FLOAT, Long_Float, TYPE_FLOAT, Long_Float,
                                                         TYPE_FLOAT, Scale);

   procedure Bump (Self : in out Scripted) is
   begin
      Self.Bumps := Self.Bumps + 1;
   end Bump;

   package Bump_Method is new Scripted_Class.Procedure_0 (Bump);

   function Bumps (Self : in out Scripted) return Long_Long_Integer is (Long_Long_Integer (Self.Bumps));

   package Bumps_Method is new Scripted_Class.Function_0 (Long_Long_Integer, TYPE_INT, Bumps);

   procedure Remember (Self : in out Scripted; Text : GString) is
   begin
      Self.Memory := Text;
   end Remember;

   package Remember_Method is new Scripted_Class.Procedure_1 (GString, TYPE_STRING, Remember);

   function Recall (Self : in out Scripted; Prefix : String) return String is (Prefix & To_String (Self.Memory));

   package Recall_Method is new Scripted_Class.Function_1 (String, TYPE_STRING, String, TYPE_STRING, Recall);

   procedure Forget (Self : in out Scripted; Text : GString; Times : Long_Long_Integer) is
   begin
      if Times > 0 and then Self.Memory = Text then
         Self.Memory := Empty;
      end if;
   end Forget;

   package Forget_Method is new Scripted_Class.Procedure_2 (GString, TYPE_STRING, Long_Long_Integer, TYPE_INT, Forget);

   --  Call AdaScripted.make_counter through a bare ptrcall, as C++ and godot-cpp callers do: the result slot is an
   --  Object pointer, and the caller then owns one reference (an engine Ref<T> takes it over). The hash is the one
   --  Godot reports for the method in --dump-extension-api: it changes only if the method's registration does.
   MAKE_COUNTER_HASH        : constant := 222_541_985;
   GET_REFERENCE_COUNT_HASH : constant := 3_905_245_786;
   UNREFERENCE_HASH         : constant := 2_240_911_060;

   procedure Raw_Pointer_Call (Self : Scripted) is
      use type System.Address;
      use type Interfaces.Unsigned_8;
      use type Interfaces.Integer_64;

      function Bind (Class, Method : String; Hash : Long_Long_Integer) return Thin.GDExtensionMethodBindPtr is
         Names  : aliased array (1 .. 2) of aliased Interfaces.Unsigned_64 := [0, 0];
         Text   : Interfaces.C.Strings.chars_ptr;
         Result : Thin.GDExtensionMethodBindPtr;
      begin
         for Index in Names'Range loop
            Text := Interfaces.C.Strings.New_String (if Index = 1 then Class else Method);
            Thin.string_name_new_with_utf8_chars
              (Thin.GDExtensionUninitializedStringNamePtr (Names (Index)'Address), Text);
            Interfaces.C.Strings.Free (Text);
         end loop;
         Result := Thin.classdb_get_method_bind
           (Thin.GDExtensionConstStringNamePtr (Names (1)'Address),
            Thin.GDExtensionConstStringNamePtr (Names (2)'Address), Thin.GDExtensionInt (Hash));
         for Name of Names loop
            Thin.variant_get_ptr_destructor (Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME)
              (Thin.GDExtensionTypePtr (Name'Address));
         end loop;
         return Result;
      end Bind;

      function Found (Bind : Thin.GDExtensionMethodBindPtr) return Boolean is
        (System.Address (Bind) /= System.Null_Address);

      Make   : constant Thin.GDExtensionMethodBindPtr := Bind ("AdaScripted", "make_counter", MAKE_COUNTER_HASH);
      Count  : constant Thin.GDExtensionMethodBindPtr :=
        Bind ("RefCounted", "get_reference_count", GET_REFERENCE_COUNT_HASH);
      Unref  : constant Thin.GDExtensionMethodBindPtr := Bind ("RefCounted", "unreference", UNREFERENCE_HASH);
      Object : aliased System.Address := System.Null_Address;
      Refs   : aliased Interfaces.Integer_64 := 0;
      Last   : aliased Interfaces.Unsigned_8 := 0;
   begin
      Check (Found (Make) and then Found (Count) and then Found (Unref), "method binds, by the hash Godot reports");
      if not (Found (Make) and then Found (Count) and then Found (Unref)) then
         return;
      end if;
      Thin.object_method_bind_ptrcall
        (Make, Thin.GDExtensionObjectPtr (Handle (Self)), null, Thin.GDExtensionTypePtr (Object'Address));
      Check (Object /= System.Null_Address, "a bare ptrcall gets the object");
      if Object = System.Null_Address then
         return;
      end if;
      Thin.object_method_bind_ptrcall
        (Count, Thin.GDExtensionObjectPtr (Object), null, Thin.GDExtensionTypePtr (Refs'Address));
      Check (Refs = 1, "a bare ptrcall gets one reference, its own:" & Refs'Image);
      Thin.object_method_bind_ptrcall
        (Unref, Thin.GDExtensionObjectPtr (Object), null, Thin.GDExtensionTypePtr (Last'Address));
      Check (Last /= 0, "releasing that reference is the last");
      if Last /= 0 then
         Thin.object_destroy (Thin.GDExtensionObjectPtr (Object));
      end if;
   end Raw_Pointer_Call;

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
      Raw_Pointer_Call (Self);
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
      Scripted_Class.Add_Method
        ("greet", Greet'Access, [("name", TYPE_STRING), ("punctuation", TYPE_STRING)], Result => TYPE_STRING,
         Defaults => ["!"]);
      Scripted_Class.Add_Static_Method ("make_name", Make_Name'Access, [("n", TYPE_INT)], TYPE_STRING, Defaults => [7]);
      Health_Property.Add ("health");
      Scale_Method.Add ("scale", "left", "right");
      Bump_Method.Add ("bump");
      Bumps_Method.Add ("bumps");
      Remember_Method.Add ("remember", "text");
      Recall_Method.Add ("recall", "prefix");
      Forget_Method.Add ("forget", "text", "times");
   end Register;

end Smoke.Scripted;
