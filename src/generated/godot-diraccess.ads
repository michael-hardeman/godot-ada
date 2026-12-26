--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.DirAccess is

   type DirAccess is new Godot.RefCounted.RefCounted with null record;

   function Open (Path : Godot.GString) return Godot.DirAccess.DirAccess'Class;

   function Get_Open_Error return Godot.Global_Scope.Error;

   --  Get_Open_Error, raising Godot_Error unless the result is OK.
   procedure Get_Open_Error;

   function Create_Temp
     (Prefix : Godot.GString := "";
      Keep   : Boolean := False) return Godot.DirAccess.DirAccess'Class;

   function List_Dir_Begin (Self : Godot.DirAccess.DirAccess) return Godot.Global_Scope.Error;

   --  List_Dir_Begin, raising Godot_Error unless the result is OK.
   procedure List_Dir_Begin (Self : Godot.DirAccess.DirAccess);

   function Get_Next (Self : Godot.DirAccess.DirAccess) return Godot.GString;

   function Current_Is_Dir (Self : Godot.DirAccess.DirAccess) return Boolean;

   procedure List_Dir_End (Self : Godot.DirAccess.DirAccess);

   function Get_Files (Self : Godot.DirAccess.DirAccess) return Godot.PackedStringArray;

   function Get_Files_At (Path : Godot.GString) return Godot.PackedStringArray;

   function Get_Directories (Self : Godot.DirAccess.DirAccess) return Godot.PackedStringArray;

   function Get_Directories_At (Path : Godot.GString) return Godot.PackedStringArray;

   function Get_Drive_Count return Integer;

   function Get_Drive_Name (Idx : Integer) return Godot.GString;

   function Get_Drive_Label (Idx : Integer) return Godot.GString;

   function Get_Current_Drive (Self : Godot.DirAccess.DirAccess) return Integer;

   function Change_Dir (Self : Godot.DirAccess.DirAccess; To_Dir : Godot.GString) return Godot.Global_Scope.Error;

   --  Change_Dir, raising Godot_Error unless the result is OK.
   procedure Change_Dir (Self : Godot.DirAccess.DirAccess; To_Dir : Godot.GString);

   function Get_Current_Dir (Self : Godot.DirAccess.DirAccess; Include_Drive : Boolean := True) return Godot.GString;

   function Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir, raising Godot_Error unless the result is OK.
   procedure Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString);

   function Make_Dir_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir_Absolute, raising Godot_Error unless the result is OK.
   procedure Make_Dir_Absolute (Path : Godot.GString);

   function Make_Dir_Recursive
     (Self : Godot.DirAccess.DirAccess;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir_Recursive, raising Godot_Error unless the result is OK.
   procedure Make_Dir_Recursive (Self : Godot.DirAccess.DirAccess; Path : Godot.GString);

   function Make_Dir_Recursive_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir_Recursive_Absolute, raising Godot_Error unless the result is OK.
   procedure Make_Dir_Recursive_Absolute (Path : Godot.GString);

   function File_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   function Dir_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   function Dir_Exists_Absolute (Path : Godot.GString) return Boolean;

   function Get_Space_Left (Self : Godot.DirAccess.DirAccess) return Interfaces.Unsigned_64;

   function Copy
     (Self        : Godot.DirAccess.DirAccess;
      From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error;

   --  Copy, raising Godot_Error unless the result is OK.
   procedure Copy
     (Self        : Godot.DirAccess.DirAccess;
      From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1);

   function Copy_Absolute
     (From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error;

   --  Copy_Absolute, raising Godot_Error unless the result is OK.
   procedure Copy_Absolute
     (From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1);

   function Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString) return Godot.Global_Scope.Error;

   --  Rename, raising Godot_Error unless the result is OK.
   procedure Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString);

   function Rename_Absolute (From : Godot.GString; To : Godot.GString) return Godot.Global_Scope.Error;

   --  Rename_Absolute, raising Godot_Error unless the result is OK.
   procedure Rename_Absolute (From : Godot.GString; To : Godot.GString);

   function Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Remove, raising Godot_Error unless the result is OK.
   procedure Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString);

   function Remove_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Remove_Absolute, raising Godot_Error unless the result is OK.
   procedure Remove_Absolute (Path : Godot.GString);

   function Is_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   function Read_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.GString;

   function Create_Link
     (Self   : Godot.DirAccess.DirAccess;
      Source : Godot.GString;
      Target : Godot.GString) return Godot.Global_Scope.Error;

   --  Create_Link, raising Godot_Error unless the result is OK.
   procedure Create_Link
     (Self   : Godot.DirAccess.DirAccess;
      Source : Godot.GString;
      Target : Godot.GString);

   function Is_Bundle (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   procedure Set_Include_Navigational (Self : Godot.DirAccess.DirAccess; Enable : Boolean);

   function Get_Include_Navigational (Self : Godot.DirAccess.DirAccess) return Boolean;

   procedure Set_Include_Hidden (Self : Godot.DirAccess.DirAccess; Enable : Boolean);

   function Get_Include_Hidden (Self : Godot.DirAccess.DirAccess) return Boolean;

   function Get_Filesystem_Type (Self : Godot.DirAccess.DirAccess) return Godot.GString;

   function Is_Case_Sensitive (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   function Is_Equivalent
     (Self   : Godot.DirAccess.DirAccess;
      Path_A : Godot.GString;
      Path_B : Godot.GString) return Boolean;

   --  Make Extended, an Ada type derived from DirAccess, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DirAccess.DirAccess with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "DirAccess", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.DirAccess;
