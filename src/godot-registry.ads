--  Extension classes: Ada types registered as Godot classes. The generated Extension generics fill a Class_Info
--  and call Register; the engine then creates and frees instances and calls virtual methods through here.
--  Not for users.
with Interfaces;
with System;
with Godot.Callables;
with Godot.Properties;
with Godot.Signals;

private package Godot.Registry is

   --  Call one virtual method of Instance. Arguments is the engine's array of argument addresses; Result is where
   --  a result goes (null when there is none).
   type Virtual_Thunk is access procedure (Instance, Arguments, Result : System.Address);

   --  Make the Ada instance for a new engine object Object (already of the native parent class). Returns its address.
   type Create_Function is access function (Object : System.Address) return System.Address;
   type Free_Procedure is access procedure (Instance : System.Address);
   type Notify_Procedure is access procedure (Instance : System.Address; What : Integer);

   type Class_Info is limited private;
   type Class_Access is access all Class_Info;
   --  Godot hands these back as plain addresses, which the body converts.
   pragma No_Strict_Aliasing (Class_Access);

   --  A new class named Name, extending the engine class Parent.
   function New_Class
     (Name, Parent    : Standard.String;
      Create          : not null Create_Function;
      Free            : not null Free_Procedure;
      Runs_In_Editor  : Boolean) return Class_Access;

   --  Send the class's notifications (_notification in GDScript) to Notify.
   procedure Set_Notification (Class : Class_Access; Notify : not null Notify_Procedure);

   --  Callbacks on the Ada object at Instance, each optional (null): its text for str () and print (); the value a
   --  property reverts to in the inspector (False: none); a change to how the inspector shows a property (Usage is
   --  its PROPERTY_USAGE_ flags); properties the object decides itself: reading one, writing one (False: not one
   --  of its own), listing them.
   type Image_Function is access function (Instance : System.Address) return Standard.String;
   type Revert_Function is access function
     (Instance : System.Address; Property : Standard.String; Value : out Variant) return Boolean;
   type Validate_Procedure is access procedure
     (Instance : System.Address; Property : Standard.String; Usage : in out Interfaces.Unsigned_64);
   type Get_Function is access function
     (Instance : System.Address; Property : Standard.String; Value : out Variant) return Boolean;
   type Set_Function is access function
     (Instance : System.Address; Property : Standard.String; Value : Variant) return Boolean;
   type List_Function is access function (Instance : System.Address) return Properties.Property_List;

   --  Is_Abstract: Godot makes no object of the class, only of other extension classes derived from it.
   --  Is_Virtual: no object of the class itself, but of scripts extending it. Icon: the editor's icon for the
   --  class, a res:// path ("" for the parent's).
   procedure Set_Options
     (Class        : Class_Access;
      Is_Abstract  : Boolean;
      Is_Virtual   : Boolean;
      Icon         : Standard.String;
      Image        : Image_Function;
      Revert       : Revert_Function;
      Validate     : Validate_Procedure;
      Get_Property : Get_Function;
      Set_Property : Set_Function;
      List         : List_Function);

   --  Make Thunk the class's override of the virtual method Name (as Godot spells it: _ready).
   procedure Add_Virtual (Class : Class_Access; Name : Standard.String; Thunk : not null Virtual_Thunk);

   --  Register the class with the engine. Raises Program_Error if the class is registered already.
   procedure Register (Class : Class_Access);

   --  Add a signal to a registered class. Raises Program_Error if the class is not registered yet.
   procedure Add_Signal (Class : Class_Access; Name : Standard.String; Arguments : Signals.Argument_List);

   --  The integer constant Name of a registered class, in its enum Enum_Name ("" for none).
   procedure Add_Constant
     (Class : Class_Access; Enum_Name, Name : Standard.String; Value : Interfaces.Integer_64; Bitfield : Boolean);

   --  Start a group (or a subgroup of the current group) of the properties added after it; Prefix, if not empty,
   --  limits it to the properties whose names start with it.
   procedure Add_Group (Class : Class_Access; Name, Prefix : Standard.String; Subgroup : Boolean);

   --  Declare the method Name of a registered class for scripts to override (a virtual method of the class).
   procedure Add_Script_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Arguments : Signals.Argument_List;
      Returns   : Boolean;
      Result    : Variant_Type);

   --  Whether the script of the engine object Object overrides the method Name.
   function Has_Script_Method (Object : System.Address; Name : Standard.String) return Boolean;

   --  Call the script's method Name on Object; raises Godot_Error if the call fails.
   function Call_Script_Method
     (Object : System.Address; Name : Standard.String; Arguments : Variant_Array) return Variant;

   --  Make the registered class Name, which extends EditorPlugin, a plugin of the editor; Remove_Editor_Plugins
   --  takes every one away again, as the Editor level shuts down.
   procedure Add_Editor_Plugin (Class : Class_Access);
   procedure Remove_Editor_Plugins;

   --  An Ada method of a registered class: Invoke runs it on the Ada object at Instance.
   type Method_Binding is abstract tagged limited null record;
   procedure Invoke
     (Self      : Method_Binding;
      Instance  : System.Address;
      Arguments : Variant_Array;
      Result    : in out Variant) is abstract;
   type Binding_Access is access all Method_Binding'Class;

   --  Register Binding as the method Name of Class (registered already), taking Arguments and, if Returns, giving a
   --  value of type Result. A TYPE_NIL argument or result is any Variant. A call with the wrong number of arguments
   --  is refused; an argument of another type is converted to the declared one if Godot can, else the call is
   --  refused; a result of another type is converted the same way.
   --  Defaults are the values of the last Defaults'Length arguments when a call leaves them out. A Static method
   --  runs with Instance null.
   procedure Add_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Binding   : not null Binding_Access;
      Arguments : Signals.Argument_List;
      Returns   : Boolean;
      Result    : Variant_Type;
      Defaults  : Variant_Array := NO_VARIANTS;
      Static    : Boolean := False);

   --  Static methods: library-level procedures, called with no object.
   procedure Add_Static_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Call      : not null Callables.Procedure_Access;
      Arguments : Signals.Argument_List;
      Defaults  : Variant_Array);

   procedure Add_Static_Method
     (Class     : Class_Access;
      Name      : Standard.String;
      Call      : not null Callables.Function_Access;
      Arguments : Signals.Argument_List;
      Result    : Variant_Type;
      Defaults  : Variant_Array);

   --  Register the property Name of Class: Getter and Setter name methods of the class; Setter may be empty.
   --  With an Index other than -1, an indexed property: Godot calls Getter (Index) and Setter (Index, value).
   procedure Add_Property
     (Class       : Class_Access;
      Name        : Standard.String;
      Kind        : Variant_Type;
      Hint        : Interfaces.Unsigned_32;
      Hint_String : Standard.String;
      Usage       : Interfaces.Unsigned_32;
      Setter      : Standard.String;
      Getter      : Standard.String;
      Index       : Long_Long_Integer := -1);

   --  Unregister every class, in the reverse order of registration.
   procedure Unregister_All;

   --  The address of argument Index (from 1) in the engine's argument array.
   function Argument (Arguments : System.Address; Index : Positive) return System.Address;

   --  The Ada instance of the engine object Object, or null if it is not an instance of Class.
   function Instance_Of (Object : System.Address; Class : Class_Access) return System.Address;

private

   type Text is access constant Standard.String;

   type Virtual_Entry;
   type Virtual_Access is access Virtual_Entry;
   pragma No_Strict_Aliasing (Virtual_Access);

   type Virtual_Entry is record
      Name  : Text;
      Thunk : Virtual_Thunk;
      Next  : Virtual_Access;
   end record;

   type Method_Entry;  --  Completed in the body.
   type Method_Access is access Method_Entry;
   pragma No_Strict_Aliasing (Method_Access);

   type Class_Info is limited record
      Name           : Text;
      Parent         : Text;
      Create         : Create_Function;
      Free           : Free_Procedure;
      Runs_In_Editor : Boolean;
      Virtuals       : Virtual_Access;
      Notify         : Notify_Procedure;
      Methods        : Method_Access;  --  Freed when the class is unregistered.
      Is_Abstract    : Boolean := False;
      Is_Virtual     : Boolean := False;
      Icon           : Text;
      Image          : Image_Function;
      Revert         : Revert_Function;
      Validate       : Validate_Procedure;
      Get_Property   : Get_Function;
      Set_Property   : Set_Function;
      List           : List_Function;
      Editor_Plugin  : Boolean := False;
      Registered     : Boolean := False;
      Next           : Class_Access;
   end record;

end Godot.Registry;
