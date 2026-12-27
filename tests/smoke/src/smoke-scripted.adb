with Interfaces.C.Strings;
with System;
with Godot.Object_Values;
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

   --  The typed forms. The properties from here on are in the inspector group Stats.
   package Stats_Group is new Scripted_Class.Group ("Stats") with Unreferenced;

   function Health (Self : Scripted) return Long_Long_Integer is (Self.Health);

   procedure Set_Health (Self : in out Scripted; Value : Long_Long_Integer) is
   begin
      Self.Health := Value;
   end Set_Health;

   package Health_Property is new Scripted_Class.Property (Long_Long_Integer, Health, Set_Health, "health")
     with Unreferenced;

   function Scale (Self : in out Scripted; Left, Right : Long_Float) return Long_Float is
      pragma Unreferenced (Self);
   begin
      return Left * Right;
   end Scale;

   package Scale_Method is new Scripted_Class.Function_2
     (Long_Float, Long_Float, Long_Float, Scale, "scale", "left", "right") with Unreferenced;

   package Bumped is new Scripted_Class.Signal_1 (Long_Long_Integer, "bumped", "count");

   --  Methods the script overrides.
   package On_Bumped is new Scripted_Class.Script_Procedure_1 (Long_Long_Integer, "_on_bumped", "count");
   package Scaled is new Scripted_Class.Script_Function_1 (Long_Long_Integer, Long_Long_Integer, "_scaled", "value");

   procedure Bump (Self : in out Scripted) is
   begin
      Self.Bumps := Self.Bumps + 1;
      Bumped.Emit (Self, Long_Long_Integer (Self.Bumps));
      On_Bumped.Call (Self, Long_Long_Integer (Self.Bumps));
   end Bump;

   --  scaled_by_script (value: int) -> int: the script's _scaled, or -1 for an object whose script has none.
   function Scaled_By_Script (Self : in out Scripted; Value : Long_Long_Integer) return Long_Long_Integer is
     (Scaled.Call (Self, Value, Default => -1));

   package Scaled_By_Script_Method is new Scripted_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Scaled_By_Script, "scaled_by_script", "value") with Unreferenced;

   function Overrides_Scaled (Self : in out Scripted) return Boolean is (Scaled.Overridden (Self));

   package Overrides_Scaled_Method is new Scripted_Class.Function_0
     (Boolean, Overrides_Scaled, "overrides_scaled") with Unreferenced;

   --  The class enum Mode, and a property of it.
   package Modes is new Scripted_Class.Enumeration (Mode, "Mode");
   use Modes;

   function Current (Self : Scripted) return Mode is (Self.Current);

   procedure Set_Current (Self : in out Scripted; Value : Mode) is
   begin
      Self.Current := Value;
   end Set_Current;

   package Mode_Property is new Scripted_Class.Property
     (Mode, Current, Set_Current, "mode", Global_Scope.PROPERTY_HINT_ENUM, Modes.Hint_String) with Unreferenced;

   ----------------------
   -- Object callbacks --
   ----------------------

   function Image (Self : Scripted) return String is
     ("AdaScripted(health" & Self.Health'Image & ")");

   function Revert (Self : Scripted; Property : String; Value : out Variant) return Boolean is
      pragma Unreferenced (Self);
      Nothing : Variant;
   begin
      Value := (if Property = "health" then To_Variant (Long_Long_Integer'(10)) else Nothing);
      return Property = "health";
   end Revert;

   procedure Validate (Self : Scripted; Property : String; Usage : in out Global_Scope.PropertyUsageFlags) is
      pragma Unreferenced (Self);
      use type Global_Scope.PropertyUsageFlags;
   begin
      if Property = "label" then
         Usage := Usage or Global_Scope.PROPERTY_USAGE_READ_ONLY;
      end if;
   end Validate;

   function Get_Extra (Self : Scripted; Property : String; Value : out Variant) return Boolean is
      Nothing : Variant;
   begin
      Value := (if Property = "extra" then Self.Extra else Nothing);
      return Property = "extra";
   end Get_Extra;

   function Set_Extra (Self : in out Scripted; Property : String; Value : Variant) return Boolean is
   begin
      if Property = "extra" then
         Self.Extra := Value;
      end if;
      return Property = "extra";
   end Set_Extra;

   function Extras (Self : Scripted) return Properties.Property_List is
      pragma Unreferenced (Self);
   begin
      return [1 => (Name => +"extra", Kind => TYPE_INT, others => <>)];
   end Extras;

   package Bump_Method is new Scripted_Class.Procedure_0 (Bump, "bump") with Unreferenced;

   function Bumps (Self : in out Scripted) return Long_Long_Integer is (Long_Long_Integer (Self.Bumps));

   package Bumps_Method is new Scripted_Class.Function_0 (Long_Long_Integer, Bumps, "bumps") with Unreferenced;

   package Counters_Subgroup is new Scripted_Class.Subgroup ("Counters") with Unreferenced;

   function Bump_Count (Self : Scripted) return Long_Long_Integer is (Long_Long_Integer (Self.Bumps));

   package Bump_Count_Property is new Scripted_Class.Read_Only_Property (Long_Long_Integer, Bump_Count, "bump_count")
     with Unreferenced;

   function Boost (Self : Scripted; Which : Mode) return Long_Float is (Self.Boosts (Which));

   procedure Set_Boost (Self : in out Scripted; Which : Mode; Value : Long_Float) is
   begin
      Self.Boosts (Which) := Value;
   end Set_Boost;

   package Boost_Properties is new Scripted_Class.Indexed_Property (Mode, Long_Float, Boost, Set_Boost, "boost")
     with Unreferenced;

   procedure Remember (Self : in out Scripted; Text : GString) is
   begin
      Self.Memory := Text;
   end Remember;

   package Remember_Method is new Scripted_Class.Procedure_1 (GString, Remember, "remember", "text") with Unreferenced;

   function Recall (Self : in out Scripted; Prefix : String) return String is (Prefix & To_String (Self.Memory));

   package Recall_Method is new Scripted_Class.Function_1 (String, String, Recall, "recall", "prefix")
     with Unreferenced;

   procedure Forget (Self : in out Scripted; Text : GString; Times : Long_Long_Integer) is
   begin
      if Times > 0 and then Self.Memory = Text then
         Self.Memory := Empty;
      end if;
   end Forget;

   package Forget_Method is new Scripted_Class.Procedure_2
     (GString, Long_Long_Integer, Forget, "forget", "text", "times") with Unreferenced;

   function Echo (Self : in out Scripted; Value : Variant) return Variant is
      pragma Unreferenced (Self);
   begin
      return Value;
   end Echo;

   package Echo_Method is new Scripted_Class.Function_1 (Variant, Variant, Echo, "echo", "value") with Unreferenced;

   function Place (Self : in out Scripted; X, Y : Long_Long_Integer; Label : String) return String is
      pragma Unreferenced (Self);
   begin
      return Label & X'Image & Y'Image;
   end Place;

   package Place_Method is new Scripted_Class.Function_3
     (Long_Long_Integer, Long_Long_Integer, String, String, Place, "place", "x", "y", "label") with Unreferenced;

   procedure Store_Sum (Self : in out Scripted; A, B, C, D : Long_Float) is
   begin
      Self.Speed := A + B + C + D;
   end Store_Sum;

   package Store_Sum_Method is new Scripted_Class.Procedure_4
     (Long_Float, Long_Float, Long_Float, Long_Float, Store_Sum, "store_sum", "a", "b", "c", "d") with Unreferenced;

   package Nodes is new Godot.Object_Values (Node.Node);
   use Nodes;

   function Name_Of (Self : in out Scripted; Item : Node.Node) return String is
      pragma Unreferenced (Self);
   begin
      return To_String (Item.Get_Name);
   end Name_Of;

   package Name_Of_Method is new Scripted_Class.Function_1 (Node.Node, String, Name_Of, "name_of", "node")
     with Unreferenced;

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

      function Refused (Arguments : Variant_Array; Method : String := "add") return Boolean is
         Unused : Variant;
      begin
         Unused := Self.Call (+Method, Arguments);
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
      --  The Ada method raises, which Godot reports; the call gives nil.
      Check (Get_Type (Self.Call ("name_of", [To_Variant (RefCounted.Create)])) = TYPE_NIL,
             "an object argument of the wrong class is refused");
      declare
         Numbers : PackedInt64Array;
      begin
         Append (Numbers, 5);
         Push_Back (Numbers, 6);
         Check (Size (Numbers) = 2, "the procedure forms of a packed array's append and push_back");
      end;
      Raw_Pointer_Call (Self);
      Done := True;
   end Script_Done;

   function Drag (Self : Scripted) return Long_Float is (Self.Drag);

   procedure Set_Drag (Self : in out Scripted; Value : Long_Float) is
   begin
      Self.Drag := Value;
   end Set_Drag;

   function Motto (Self : Scripted) return String is ("health" & Self.Health'Image);

   procedure Register is
   begin
      Scripted_Class.Register;
      Scripted_Class.Floats.Property ("drag", Drag'Access, Set_Drag'Access, Global_Scope.PROPERTY_HINT_RANGE, "0,1");
      Scripted_Class.Strings.Read_Only ("motto", Motto'Access);
      Scripted_Class.Add_Method ("check", Script_Check'Access, [("ok", TYPE_BOOL), ("what", TYPE_STRING)]);
      Scripted_Class.Add_Method ("add", Add'Access, [("a", TYPE_INT), ("b", TYPE_INT)], Result => TYPE_INT);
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
   end Register;

end Smoke.Scripted;
