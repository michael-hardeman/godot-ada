--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.StreamPeer is

   type StreamPeer is new Godot.RefCounted.RefCounted with null record;

   function Put_Data
     (Self : Godot.StreamPeer.StreamPeer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Put_Data, raising Godot_Error unless the result is OK.
   procedure Put_Data (Self : Godot.StreamPeer.StreamPeer; Data : Godot.PackedByteArray);

   function Put_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Data : Godot.PackedByteArray) return Godot.GArray;

   function Get_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray;

   function Get_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray;

   function Get_Available_Bytes (Self : Godot.StreamPeer.StreamPeer) return Integer;

   procedure Set_Big_Endian (Self : Godot.StreamPeer.StreamPeer; Enable : Boolean);

   function Is_Big_Endian_Enabled (Self : Godot.StreamPeer.StreamPeer) return Boolean;

   procedure Put_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_8);

   procedure Put_U_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_8);

   procedure Put_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_16);

   procedure Put_U_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_16);

   procedure Put_32 (Self : Godot.StreamPeer.StreamPeer; Value : Integer);

   procedure Put_U_32 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_32);

   procedure Put_64 (Self : Godot.StreamPeer.StreamPeer; Value : Long_Long_Integer);

   procedure Put_U_64 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_64);

   procedure Put_Half (Self : Godot.StreamPeer.StreamPeer; Value : Float);

   procedure Put_Float (Self : Godot.StreamPeer.StreamPeer; Value : Float);

   procedure Put_Double (Self : Godot.StreamPeer.StreamPeer; Value : Long_Float);

   procedure Put_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString);

   procedure Put_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString);

   procedure Put_Var
     (Self         : Godot.StreamPeer.StreamPeer;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False);

   function Get_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_8;

   function Get_U_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_8;

   function Get_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_16;

   function Get_U_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_16;

   function Get_32 (Self : Godot.StreamPeer.StreamPeer) return Integer;

   function Get_U_32 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_32;

   function Get_64 (Self : Godot.StreamPeer.StreamPeer) return Long_Long_Integer;

   function Get_U_64 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_64;

   function Get_Half (Self : Godot.StreamPeer.StreamPeer) return Float;

   function Get_Float (Self : Godot.StreamPeer.StreamPeer) return Float;

   function Get_Double (Self : Godot.StreamPeer.StreamPeer) return Long_Float;

   function Get_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString;

   function Get_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString;

   function Get_Var (Self : Godot.StreamPeer.StreamPeer; Allow_Objects : Boolean := False) return Godot.Variant;

   --  Make Extended, an Ada type derived from StreamPeer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeer.StreamPeer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.StreamPeer;
