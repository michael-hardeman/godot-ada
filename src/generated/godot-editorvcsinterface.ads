--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;

package Godot.EditorVCSInterface is

   type EditorVCSInterface is new Godot.Object.Object with null record;

   type ChangeType is
     (CHANGE_TYPE_NEW,
      CHANGE_TYPE_MODIFIED,
      CHANGE_TYPE_RENAMED,
      CHANGE_TYPE_DELETED,
      CHANGE_TYPE_TYPECHANGE,
      CHANGE_TYPE_UNMERGED);
   for ChangeType use
     (CHANGE_TYPE_NEW => 0,
      CHANGE_TYPE_MODIFIED => 1,
      CHANGE_TYPE_RENAMED => 2,
      CHANGE_TYPE_DELETED => 3,
      CHANGE_TYPE_TYPECHANGE => 4,
      CHANGE_TYPE_UNMERGED => 5);
   for ChangeType'Size use 64;

   type TreeArea is
     (TREE_AREA_COMMIT,
      TREE_AREA_STAGED,
      TREE_AREA_UNSTAGED);
   for TreeArea use
     (TREE_AREA_COMMIT => 0,
      TREE_AREA_STAGED => 1,
      TREE_AREA_UNSTAGED => 2);
   for TreeArea'Size use 64;

   --  A new EditorVCSInterface, like EditorVCSInterface.new () in GDScript.
   function Create return EditorVCSInterface'Class;

   function Create_Diff_Line
     (Self        : Godot.EditorVCSInterface.EditorVCSInterface;
      New_Line_No : Integer;
      Old_Line_No : Integer;
      Content     : Godot.GString;
      Status      : Godot.GString) return Godot.Dictionary;

   function Create_Diff_Hunk
     (Self      : Godot.EditorVCSInterface.EditorVCSInterface;
      Old_Start : Integer;
      New_Start : Integer;
      Old_Lines : Integer;
      New_Lines : Integer) return Godot.Dictionary;

   function Create_Diff_File
     (Self     : Godot.EditorVCSInterface.EditorVCSInterface;
      New_File : Godot.GString;
      Old_File : Godot.GString) return Godot.Dictionary;

   function Create_Commit
     (Self           : Godot.EditorVCSInterface.EditorVCSInterface;
      Msg            : Godot.GString;
      Author         : Godot.GString;
      Id             : Godot.GString;
      Unix_Timestamp : Long_Long_Integer;
      Offset_Minutes : Long_Long_Integer) return Godot.Dictionary;

   function Create_Status_File
     (Self        : Godot.EditorVCSInterface.EditorVCSInterface;
      File_Path   : Godot.GString;
      Change_Type : Godot.EditorVCSInterface.ChangeType;
      Area        : Godot.EditorVCSInterface.TreeArea) return Godot.Dictionary;

   --  Godot types: Diff_Hunks is Array[Dictionary].
   function Add_Diff_Hunks_Into_Diff_File
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_File  : Godot.Dictionary;
      Diff_Hunks : Godot.GArray) return Godot.Dictionary;

   --  Godot types: Line_Diffs is Array[Dictionary].
   function Add_Line_Diffs_Into_Diff_Hunk
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_Hunk  : Godot.Dictionary;
      Line_Diffs : Godot.GArray) return Godot.Dictionary;

   procedure Popup_Error (Self : Godot.EditorVCSInterface.EditorVCSInterface; Msg : Godot.GString);

   --  Make Extended, an Ada type derived from EditorVCSInterface, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Initialize :
        access function
          (Self         : in out Extended;
           Project_Path : Godot.GString)
          return Boolean := null;
      Set_Credentials :
        access procedure
          (Self                 : in out Extended;
           Username             : Godot.GString;
           Password             : Godot.GString;
           Ssh_Public_Key_Path  : Godot.GString;
           Ssh_Private_Key_Path : Godot.GString;
           Ssh_Passphrase       : Godot.GString) := null;
      Get_Modified_Files_Data :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Stage_File :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := null;
      Unstage_File :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := null;
      Discard_File :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := null;
      Commit :
        access procedure
          (Self  : in out Extended;
           Msg   : Godot.GString;
           Amend : Boolean) := null;
      Allow_Amends :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Diff :
        access function
          (Self       : in out Extended;
           Identifier : Godot.GString;
           Area       : Integer)
          return Godot.GArray := null;
      Shut_Down :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Vcs_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Previous_Commits :
        access function
          (Self        : in out Extended;
           Max_Commits : Integer)
          return Godot.GArray := null;
      Get_Branch_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Remotes :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Create_Branch :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString) := null;
      Remove_Branch :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString) := null;
      Create_Remote :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString;
           Remote_Url  : Godot.GString) := null;
      Remove_Remote :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString) := null;
      Get_Current_Branch_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Checkout_Branch :
        access function
          (Self        : in out Extended;
           Branch_Name : Godot.GString)
          return Boolean := null;
      Pull :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString) := null;
      Push :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString;
           Force  : Boolean) := null;
      Fetch :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString) := null;
      Get_Line_Diff :
        access function
          (Self      : in out Extended;
           File_Path : Godot.GString;
           Text      : Godot.GString)
          return Godot.GArray := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "EditorVCSInterface", Runs_In_Editor, Notification);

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

end Godot.EditorVCSInterface;
