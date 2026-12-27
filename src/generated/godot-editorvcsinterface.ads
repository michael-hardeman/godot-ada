--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.EditorVCSInterface is

   --  Version Control System (VCS) interface, which reads and writes to the local VCS in use.
   --
   --  Defines the API that the editor uses to extract information from the underlying VCS. The implementation of
   --  this API is included in VCS plugins, which are GDExtension plugins that inherit EditorVCSInterface and are
   --  attached (on demand) to the singleton instance of EditorVCSInterface. Instead of performing the task
   --  themselves, all the virtual functions listed below are calling the internally overridden functions in the
   --  VCS plugins to provide a plug-n-play experience. A custom VCS plugin is supposed to inherit from
   --  EditorVCSInterface and override each of these virtual functions.
   type EditorVCSInterface is new Godot.Object.Object with null record;

   type ChangeType is
      --  A new file has been added.
     (CHANGE_TYPE_NEW,
      --  An earlier added file has been modified.
      CHANGE_TYPE_MODIFIED,
      --  An earlier added file has been renamed.
      CHANGE_TYPE_RENAMED,
      --  An earlier added file has been deleted.
      CHANGE_TYPE_DELETED,
      --  An earlier added file has been typechanged.
      CHANGE_TYPE_TYPECHANGE,
      --  A file is left unmerged.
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
      --  A commit is encountered from the commit area.
     (TREE_AREA_COMMIT,
      --  A file is encountered from the staged area.
      TREE_AREA_STAGED,
      --  A file is encountered from the unstaged area.
      TREE_AREA_UNSTAGED);
   for TreeArea use
     (TREE_AREA_COMMIT => 0,
      TREE_AREA_STAGED => 1,
      TREE_AREA_UNSTAGED => 2);
   for TreeArea'Size use 64;

   --  A new EditorVCSInterface, like EditorVCSInterface.new () in GDScript.
   function Create return EditorVCSInterface'Class;

   --  Helper function to create a Dictionary for storing a line diff. New_Line_No is the line number in the new
   --  file (can be -1 if the line is deleted). Old_Line_No is the line number in the old file (can be -1 if the
   --  line is added). Content is the diff text. Status is a single character string which stores the line
   --  origin.
   function Create_Diff_Line
     (Self        : Godot.EditorVCSInterface.EditorVCSInterface;
      New_Line_No : Integer;
      Old_Line_No : Integer;
      Content     : Godot.GString;
      Status      : Godot.GString) return Godot.Dictionary;

   --  Helper function to create a Dictionary for storing diff hunk data. Old_Start is the starting line number
   --  in old file. New_Start is the starting line number in new file. Old_Lines is the number of lines in the
   --  old file. New_Lines is the number of lines in the new file.
   function Create_Diff_Hunk
     (Self      : Godot.EditorVCSInterface.EditorVCSInterface;
      Old_Start : Integer;
      New_Start : Integer;
      Old_Lines : Integer;
      New_Lines : Integer) return Godot.Dictionary;

   --  Helper function to create a Dictionary for storing old and new diff file paths.
   function Create_Diff_File
     (Self     : Godot.EditorVCSInterface.EditorVCSInterface;
      New_File : Godot.GString;
      Old_File : Godot.GString) return Godot.Dictionary;

   --  Helper function to create a commit Dictionary item. Msg is the commit message of the commit. Author is a
   --  single human-readable string containing all the author's details, e.g. the email and name configured in
   --  the VCS. Id is the identifier of the commit, in whichever format your VCS may provide an identifier to
   --  commits. Unix_Timestamp is the UTC Unix timestamp of when the commit was created. Offset_Minutes is the
   --  timezone offset in minutes, recorded from the system timezone where the commit was created.
   function Create_Commit
     (Self           : Godot.EditorVCSInterface.EditorVCSInterface;
      Msg            : Godot.GString;
      Author         : Godot.GString;
      Id             : Godot.GString;
      Unix_Timestamp : Long_Long_Integer;
      Offset_Minutes : Long_Long_Integer) return Godot.Dictionary;

   --  Helper function to create a Dictionary used by editor to read the status of a file.
   function Create_Status_File
     (Self        : Godot.EditorVCSInterface.EditorVCSInterface;
      File_Path   : Godot.GString;
      Change_Type : Godot.EditorVCSInterface.ChangeType;
      Area        : Godot.EditorVCSInterface.TreeArea) return Godot.Dictionary;

   --  Helper function to add an array of Diff_Hunks into a Diff_File.
   --  Godot types: Diff_Hunks is Array[Dictionary].
   function Add_Diff_Hunks_Into_Diff_File
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_File  : Godot.Dictionary;
      Diff_Hunks : Godot.GArray) return Godot.Dictionary;

   --  Helper function to add an array of Line_Diffs into a Diff_Hunk.
   --  Godot types: Line_Diffs is Array[Dictionary].
   function Add_Line_Diffs_Into_Diff_Hunk
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_Hunk  : Godot.Dictionary;
      Line_Diffs : Godot.GArray) return Godot.Dictionary;

   --  Pops up an error message in the editor which is shown as coming from the underlying VCS. Use this to show
   --  VCS specific error messages.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Initializes the VCS plugin when called from the editor. Returns whether or not the plugin was
      --  successfully initialized. A VCS project is initialized at Project_Path.
      Initialize :
        access function
          (Self         : in out Extended;
           Project_Path : Godot.GString)
          return Boolean := null;
      --  Set user credentials in the underlying VCS. Username and Password are used only during HTTPS
      --  authentication unless not already mentioned in the remote URL. Ssh_Public_Key_Path,
      --  Ssh_Private_Key_Path, and Ssh_Passphrase are only used during SSH authentication.
      Set_Credentials :
        access procedure
          (Self                 : in out Extended;
           Username             : Godot.GString;
           Password             : Godot.GString;
           Ssh_Public_Key_Path  : Godot.GString;
           Ssh_Private_Key_Path : Godot.GString;
           Ssh_Passphrase       : Godot.GString) := null;
      --  Returns an Array of Dictionary items (see Create_Status_File), each containing the status data of
      --  every modified file in the project folder.
      Get_Modified_Files_Data :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Stages the file present at File_Path to the staged area.
      Stage_File :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := null;
      --  Unstages the file present at File_Path from the staged area to the unstaged area.
      Unstage_File :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := null;
      --  Discards the changes made in a file present at File_Path.
      Discard_File :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := null;
      --  Commits the currently staged changes and applies the commit Msg to the resulting commit. If Amend is
      --  true the commit will modify the most recent commit instead.
      Commit :
        access procedure
          (Self  : in out Extended;
           Msg   : Godot.GString;
           Amend : Boolean) := null;
      --  Returns whether or not the plugin allows commit amends.
      Allow_Amends :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Returns an array of Dictionary items (see Create_Diff_File, Create_Diff_Hunk, Create_Diff_Line,
      --  Add_Line_Diffs_Into_Diff_Hunk and Add_Diff_Hunks_Into_Diff_File), each containing information about
      --  a diff. If Identifier is a file path, returns a file diff, and if it is a commit identifier, then
      --  returns a commit diff.
      Get_Diff :
        access function
          (Self       : in out Extended;
           Identifier : Godot.GString;
           Area       : Integer)
          return Godot.GArray := null;
      --  Shuts down VCS plugin instance. Called when the user either closes the editor or shuts down the VCS
      --  plugin through the editor UI.
      Shut_Down :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Returns the name of the underlying VCS provider.
      Get_Vcs_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Returns an Array of Dictionary items (see Create_Commit), each containing the data for a past
      --  commit.
      Get_Previous_Commits :
        access function
          (Self        : in out Extended;
           Max_Commits : Integer)
          return Godot.GArray := null;
      --  Gets an instance of an Array of Strings containing available branch names in the VCS.
      Get_Branch_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Returns an Array of Strings, each containing the name of a remote configured in the VCS.
      Get_Remotes :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Creates a new branch named Branch_Name in the VCS.
      Create_Branch :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString) := null;
      --  Remove a branch from the local VCS.
      Remove_Branch :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString) := null;
      --  Creates a new remote destination with name Remote_Name and points it to Remote_Url. This can be an
      --  HTTPS remote or an SSH remote.
      Create_Remote :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString;
           Remote_Url  : Godot.GString) := null;
      --  Remove a remote from the local VCS.
      Remove_Remote :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString) := null;
      --  Gets the current branch name defined in the VCS.
      Get_Current_Branch_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Checks out a Branch_Name in the VCS.
      Checkout_Branch :
        access function
          (Self        : in out Extended;
           Branch_Name : Godot.GString)
          return Boolean := null;
      --  Pulls changes from the remote. This can give rise to merge conflicts.
      Pull :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString) := null;
      --  Pushes changes to the Remote. If Force is true, a force push will override the change history
      --  already present on the remote.
      Push :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString;
           Force  : Boolean) := null;
      --  Fetches new changes from the Remote, but doesn't write changes to the current working directory.
      --  Equivalent to git fetch.
      Fetch :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString) := null;
      --  Returns an Array of Dictionary items (see Create_Diff_Hunk), each containing a line diff between a
      --  file at File_Path and the Text which is passed in.
      Get_Line_Diff :
        access function
          (Self      : in out Extended;
           File_Path : Godot.GString;
           Text      : Godot.GString)
          return Godot.GArray := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorVCSInterface", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorVCSInterface;
