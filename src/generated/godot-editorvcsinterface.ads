--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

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

   function Add_Diff_Hunks_Into_Diff_File
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_File  : Godot.Dictionary;
      Diff_Hunks : Godot.GArray) return Godot.Dictionary;

   function Add_Line_Diffs_Into_Diff_Hunk
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_Hunk  : Godot.Dictionary;
      Line_Diffs : Godot.GArray) return Godot.Dictionary;

   procedure Popup_Error (Self : Godot.EditorVCSInterface.EditorVCSInterface; Msg : Godot.GString);

   --  Make Extended, an Ada type derived from EditorVCSInterface, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorVCSInterface;
