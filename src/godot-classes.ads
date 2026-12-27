--  Everything an extension class needs that does not depend on which engine class it extends: making and freeing
--  instances, notifications, methods, properties, signals and the typed generics. Each class package's Extension
--  generic instantiates this and renames what it offers, adding only the virtual methods of its own class; use those
--  (Player_Class.Function_1...), not this package. Hand-written: the generator only instantiates it.
with System;
with Godot.Callables;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;

generic
   type Extended is new Wrapper with private;
   Name : Standard.String;
   Parent : Standard.String;  --  Godot's name of the engine class Extended derives from
   Runs_In_Editor : Boolean;
   Notification : access procedure (Self : in out Extended; What : Integer);
   --  The class options of the Extension generics, each optional there:
   --  Is_Abstract: Godot makes no object of the class, only of other extension classes derived from it.
   --  Is_Virtual: Godot makes no object of the class itself, but does of scripts extending it.
   --  Icon: the class's icon in the editor, a res:// path to an SVG (by custom 16 by 16).
   --  Image: the object's text for str () and print () in GDScript (as _to_string).
   --  Revert_Property: whether Property has a value to revert to in the inspector, and Value, that value.
   --  Validate_Property: change how the inspector shows Property, for each property of the object (its parents'
   --    too): add PROPERTY_USAGE_READ_ONLY to Usage, or take away PROPERTY_USAGE_EDITOR to hide it.
   --  Get_Property, Set_Property, Property_List: properties the object decides itself (as _get, _set and
   --    _get_property_list): read or write Property, giving False for a name that is not one of these;
   --    list them, for the inspector and get_property_list ().
   --  All of these run on objects that may not have had Ready yet: the editor makes one of every class to learn
   --  its defaults.
   Is_Abstract : Boolean;
   Is_Virtual : Boolean;
   Icon : Standard.String;
   Image : access function (Self : Extended) return Standard.String;
   Revert_Property : access function
     (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean;
   Validate_Property : access procedure
     (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags);
   Get_Property : access function
     (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean;
   Set_Property : access function
     (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean;
   Property_List : access function (Self : Extended) return Godot.Properties.Property_List;
package Godot.Classes is

   --  For the generated Register of each Extension: make the class, add its virtual overrides, register it with
   --  the engine (adding the queued methods, properties and signals). Not for users.
   type Virtual_Thunk is access procedure (Instance, Arguments, Result : System.Address);
   procedure Start_Class;
   procedure Add_Virtual (Virtual_Name : Standard.String; Thunk : not null Virtual_Thunk);
   procedure Finish_Class;

   --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
   procedure Add_Signal
     (Signal    : Standard.String;
      Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

   type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

   --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
   --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
   function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

   --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
   --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
   --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
   --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
   --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
   procedure Add_Method
     (Method_Name : Standard.String;
      Call        : not null Method;
      Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
      Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

   type Function_Method is access procedure
     (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

   --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
   procedure Add_Method
     (Method_Name : Standard.String;
      Call        : not null Function_Method;
      Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
      Result      : Godot.Variant_Type := Godot.TYPE_NIL;
      Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
   procedure Add_Static_Method
     (Method_Name : Standard.String;
      Call        : not null Godot.Callables.Procedure_Access;
      Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
      Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Add_Static_Method
     (Method_Name : Standard.String;
      Call        : not null Godot.Callables.Function_Access;
      Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
      Result      : Godot.Variant_Type := Godot.TYPE_NIL;
      Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

   type Getter is access function (Self : Extended) return Godot.Variant;
   type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

   --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
   --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
   --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
   --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
   procedure Add_Property
     (Property    : Standard.String;
      Kind        : Godot.Variant_Type;
      Get         : not null Getter;
      Set         : Setter := null;
      Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String : Standard.String := "";
      Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

   --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
   --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
   --  thread may have freed the object.
   function Get (Item : Godot.Wrapper'Class) return access Extended;

   --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
   --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
   --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
   --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
   --
   --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
   --     package Jump_Method is new Player_Class.Function_1
   --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
   --     function Speed (Self : Player) return Long_Float is (Self.Speed);
   --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
   --     package Speed_Property is new Player_Class.Property
   --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
   --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
   --     ...  Landed.Emit (Self, 3.5);
   --
   --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
   --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
   --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
   --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

   --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
   --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
   --  Get must work on a new object before Ready: the editor makes one of every class and reads each property
   --  to learn its default. Return a neutral value (0, "") for state Ready has not made yet.
   generic
      type Value (<>) is private;
      with function Get (Self : Extended) return Value;
      with procedure Set (Self : in out Extended; Item : Value);
      Property_Name : Standard.String;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Standard.String := "";
      Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
      with function To_Variant (Item : Value) return Godot.Variant is <>;
      with function From_Variant (Item : Godot.Variant) return Value is <>;
      with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
   package Property is
   private
      procedure Add_To_Class;
   end Property;

   --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
   --  and Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
   generic
      type Value (<>) is private;
      with function Get (Self : Extended) return Value;
      Property_Name : Standard.String;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Standard.String := "";
      Usage         : Godot.Global_Scope.PropertyUsageFlags :=
        Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
        Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
      with function To_Variant (Item : Value) return Godot.Variant is <>;
      with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
   package Read_Only_Property is
   private
      procedure Add_To_Class;
   end Read_Only_Property;

   --  Properties of one Ada type, registered by plain calls rather than an instance each: instantiate Typed once
   --  for the type (or use a ready-made one in the Extension: Booleans, Integers (Long_Long_Integer), Floats
   --  (Long_Float), Strings, Vector2s, Vector3s), then add each property in one line. Call after Register, as
   --  Add_Property: these come after everything instantiated, in the order of the calls.
   --
   --     procedure Register is
   --     begin
   --        Screen_Class.Register;
   --        Screen_Class.Integers.Read_Only ("depth", Depth_Of'Access);
   --        Screen_Class.Floats.Property ("speed", Speed'Access, Set_Speed'Access, Hint_String => "0,100,1");
   --     end Register;
   generic
      type Value (<>) is private;
      with function To_Variant (Item : Value) return Godot.Variant is <>;
      with function From_Variant (Item : Godot.Variant) return Value is <>;
      with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
   package Typed is
      type Reader is access function (Self : Extended) return Value;
      type Writer is access procedure (Self : in out Extended; Item : Value);

      --  As the generic Property: read by Get, written by Set, through get_<Name> and set_<Name>.
      procedure Property
        (Property_Name : Standard.String;
         Get           : not null Reader;
         Set           : not null Writer;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  As the generic Read_Only_Property: read by Get, shown read-only in the inspector.
      procedure Read_Only
        (Property_Name : Standard.String;
         Get           : not null Reader;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY));
   end Typed;

   --  Godot's indexed properties, as Light3D's light_energy is get_param (PARAM_ENERGY): a property for each value
   --  of Index, named Property_Name, "_" and the value's image in lower case, each read by the one method
   --  get_<Property_Name> (index) and written by set_<Property_Name> (index, value), whose index is the value's
   --  representation. With type Stat is (Strength, Agility) and "stat": the properties stat_strength and
   --  stat_agility, and get_stat (1) reads stat_agility. Another index is refused, as Godot_Error.
   generic
      type Index is (<>);
      type Value (<>) is private;
      with function Get (Self : Extended; Which : Index) return Value;
      with procedure Set (Self : in out Extended; Which : Index; Item : Value);
      Property_Name : Standard.String;
      Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
      Hint_String   : Standard.String := "";
      Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
      with function To_Variant (Item : Value) return Godot.Variant is <>;
      with function From_Variant (Item : Godot.Variant) return Value is <>;
      with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
   package Indexed_Property is
   private
      procedure Add_To_Class;
   end Indexed_Property;

   generic
      type Result_Type (<>) is private;
      with function Call (Self : in out Extended) return Result_Type;
      Method_Name : Standard.String;
      with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Function_0 is
   private
      procedure Add_To_Class;
   end Function_0;

   generic
      type Argument_1 (<>) is private;
      type Result_Type (<>) is private;
      with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Function_1 is
   private
      procedure Add_To_Class;
   end Function_1;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Result_Type (<>) is private;
      with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Function_2 is
   private
      procedure Add_To_Class;
   end Function_2;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      type Result_Type (<>) is private;
      with function Call
        (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Function_3 is
   private
      procedure Add_To_Class;
   end Function_3;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      type Argument_4 (<>) is private;
      type Result_Type (<>) is private;
      with function Call
        (Self   : in out Extended;
         Item_1 : Argument_1;
         Item_2 : Argument_2;
         Item_3 : Argument_3;
         Item_4 : Argument_4) return Result_Type;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      Name_4 : Standard.String := "arg_4";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
      with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Function_4 is
   private
      procedure Add_To_Class;
   end Function_4;

   generic
      with procedure Call (Self : in out Extended);
      Method_Name : Standard.String;
   package Procedure_0 is
   private
      procedure Add_To_Class;
   end Procedure_0;

   generic
      type Argument_1 (<>) is private;
      with procedure Call (Self : in out Extended; Item_1 : Argument_1);
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
   package Procedure_1 is
   private
      procedure Add_To_Class;
   end Procedure_1;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
   package Procedure_2 is
   private
      procedure Add_To_Class;
   end Procedure_2;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
   package Procedure_3 is
   private
      procedure Add_To_Class;
   end Procedure_3;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      type Argument_4 (<>) is private;
      with procedure Call
        (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      Name_4 : Standard.String := "arg_4";
      with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
      with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
   package Procedure_4 is
   private
      procedure Add_To_Class;
   end Procedure_4;

   --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
   --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

   generic
      Signal_Name : Standard.String;
   package Signal_0 is
      procedure Emit (Self : Extended);
   private
      procedure Add_To_Class;
   end Signal_0;

   generic
      type Argument_1 (<>) is private;
      Signal_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
   package Signal_1 is
      procedure Emit (Self : Extended; Item_1 : Argument_1);
   private
      procedure Add_To_Class;
   end Signal_1;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      Signal_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
   package Signal_2 is
      procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
   private
      procedure Add_To_Class;
   end Signal_2;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      Signal_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
   package Signal_3 is
      procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
   private
      procedure Add_To_Class;
   end Signal_3;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      type Argument_4 (<>) is private;
      Signal_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      Name_4 : Standard.String := "arg_4";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
   package Signal_4 is
      procedure Emit
        (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
   private
      procedure Add_To_Class;
   end Signal_4;

   ---------------------------------
   -- Constants, groups, plugins --
   ---------------------------------

   --  The integer constant Constant_Name of the class (AdaMover.MODE_FAST in GDScript), in the enum Enum_Name if
   --  that is not empty; Bitfield for flags. Call after Register; the Enumeration generic does it for an Ada enum.
   procedure Add_Constant
     (Constant_Name : Standard.String;
      Value         : Long_Long_Integer;
      Enum_Name     : Standard.String := "";
      Bitfield      : Boolean := False);

   --  Start a group (a subgroup) of the inspector, holding the properties added after it, or with Prefix only those
   --  whose names start with Prefix. Call after Register; the Group and Subgroup generics do it in order with the
   --  typed properties.
   procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "");
   procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "");

   --  Make the class, which must extend EditorPlugin, a plugin of the editor. Register the class and call this at
   --  the Editor level; the plugin goes away as the Editor level shuts down.
   procedure Add_Editor_Plugin;

   --  The literals of Enum as the class's enum Enum_Name, each a constant named by its image with its
   --  representation as value: with type Mode is (MODE_SLOW, MODE_FAST), GDScript sees AdaMover.MODE_FAST == 1.
   --  The conversions let the typed generics take and give Enum values, as ints; for a property, Hint_String is
   --  the text that goes with PROPERTY_HINT_ENUM, so the inspector offers the literals.
   --
   --     package Modes is new Mover_Class.Enumeration (Mode, "Mode");
   --     use Modes;
   --     package Mode_Property is new Mover_Class.Property
   --       (Mode, Get_Mode, Set_Mode, "mode", PROPERTY_HINT_ENUM, Modes.Hint_String) with Unreferenced;
   generic
      type Enum is (<>);
      Enum_Name : Standard.String;
   package Enumeration is
      function Kind_Of (Item : access Enum) return Godot.Variant_Type;
      function To_Variant (Item : Enum) return Godot.Variant;
      --  Raises Godot_Error for an int that is no literal's.
      function From_Variant (Item : Godot.Variant) return Enum;
      function Hint_String return Standard.String;
   private
      procedure Add_To_Class;
   end Enumeration;

   --  Add_Group and Add_Subgroup, in elaboration order with the typed generics:
   --     package Motion is new Mover_Class.Group ("Motion") with Unreferenced;
   generic
      Group_Name : Standard.String;
      Prefix : Standard.String := "";
   package Group is
   private
      procedure Add_To_Class;
   end Group;

   generic
      Subgroup_Name : Standard.String;
      Prefix : Standard.String := "";
   package Subgroup is
   private
      procedure Add_To_Class;
   end Subgroup;

   --------------------
   -- Script methods --
   --------------------

   --  Methods of the class that a script extending it overrides, as virtual methods are in GDScript: the editor
   --  offers them, and Call runs the script's version on an object whose script has one (and does nothing, or
   --  gives Default, on one without). Spell the name as scripts do, with a leading underscore by custom:
   --
   --     package On_Hit is new Enemy_Class.Script_Procedure_1 (Long_Long_Integer, "_on_hit", "damage");
   --     ...  On_Hit.Call (Self, 3);         --  runs func _on_hit(damage: int) of the script, if it has one
   --     package Score_Of is new Enemy_Class.Script_Function_0 (Long_Long_Integer, "_score");
   --     ...  Points := Score_Of.Call (Self, Default => 10);
   generic
      Method_Name : Standard.String;
   package Script_Procedure_0 is
      function Overridden (Self : Extended) return Boolean;
      procedure Call (Self : Extended);
   private
      procedure Add_To_Class;
   end Script_Procedure_0;

   generic
      type Argument_1 (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
   package Script_Procedure_1 is
      function Overridden (Self : Extended) return Boolean;
      procedure Call (Self : Extended; Item_1 : Argument_1);
   private
      procedure Add_To_Class;
   end Script_Procedure_1;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
   package Script_Procedure_2 is
      function Overridden (Self : Extended) return Boolean;
      procedure Call (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
   private
      procedure Add_To_Class;
   end Script_Procedure_2;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
   package Script_Procedure_3 is
      function Overridden (Self : Extended) return Boolean;
      procedure Call (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
   private
      procedure Add_To_Class;
   end Script_Procedure_3;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      type Argument_4 (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      Name_4 : Standard.String := "arg_4";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
   package Script_Procedure_4 is
      function Overridden (Self : Extended) return Boolean;
      procedure Call
        (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
   private
      procedure Add_To_Class;
   end Script_Procedure_4;

   generic
      type Result_Type (<>) is private;
      Method_Name : Standard.String;
      with function From_Variant (Item : Godot.Variant) return Result_Type is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Script_Function_0 is
      function Overridden (Self : Extended) return Boolean;
      function Call
        (Self    : Extended;
         Default : Result_Type)
        return Result_Type;
   private
      procedure Add_To_Class;
   end Script_Function_0;

   generic
      type Argument_1 (<>) is private;
      type Result_Type (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Result_Type is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Script_Function_1 is
      function Overridden (Self : Extended) return Boolean;
      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Default : Result_Type)
        return Result_Type;
   private
      procedure Add_To_Class;
   end Script_Function_1;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Result_Type (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Result_Type is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Script_Function_2 is
      function Overridden (Self : Extended) return Boolean;
      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Item_2  : Argument_2;
         Default : Result_Type)
        return Result_Type;
   private
      procedure Add_To_Class;
   end Script_Function_2;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      type Result_Type (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Result_Type is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Script_Function_3 is
      function Overridden (Self : Extended) return Boolean;
      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Item_2  : Argument_2;
         Item_3  : Argument_3;
         Default : Result_Type)
        return Result_Type;
   private
      procedure Add_To_Class;
   end Script_Function_3;

   generic
      type Argument_1 (<>) is private;
      type Argument_2 (<>) is private;
      type Argument_3 (<>) is private;
      type Argument_4 (<>) is private;
      type Result_Type (<>) is private;
      Method_Name : Standard.String;
      Name_1 : Standard.String := "arg_1";
      Name_2 : Standard.String := "arg_2";
      Name_3 : Standard.String := "arg_3";
      Name_4 : Standard.String := "arg_4";
      with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
      with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      with function From_Variant (Item : Godot.Variant) return Result_Type is <>;
      with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
   package Script_Function_4 is
      function Overridden (Self : Extended) return Boolean;
      function Call
        (Self    : Extended;
         Item_1  : Argument_1;
         Item_2  : Argument_2;
         Item_3  : Argument_3;
         Item_4  : Argument_4;
         Default : Result_Type)
        return Result_Type;
   private
      procedure Add_To_Class;
   end Script_Function_4;

end Godot.Classes;
