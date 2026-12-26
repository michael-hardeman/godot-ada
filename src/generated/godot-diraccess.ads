--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;

package Godot.DirAccess is

   type DirAccess is new Godot.RefCounted.RefCounted with null record;

   function Open (Path : Godot.GString) return Godot.DirAccess.DirAccess'Class;

   function Get_Open_Error return Godot.Global_Scope.Error;

   function Create_Temp
     (Prefix : Godot.GString := +"";
      Keep   : Boolean := False) return Godot.DirAccess.DirAccess'Class;

   function List_Dir_Begin (Self : Godot.DirAccess.DirAccess) return Godot.Global_Scope.Error;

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

   function Get_Current_Dir (Self : Godot.DirAccess.DirAccess; Include_Drive : Boolean := True) return Godot.GString;

   function Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Make_Dir_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   function Make_Dir_Recursive
     (Self : Godot.DirAccess.DirAccess;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   function Make_Dir_Recursive_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   function File_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   function Dir_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   function Dir_Exists_Absolute (Path : Godot.GString) return Boolean;

   function Get_Space_Left (Self : Godot.DirAccess.DirAccess) return Interfaces.Unsigned_64;

   function Copy
     (Self        : Godot.DirAccess.DirAccess;
      From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error;

   function Copy_Absolute
     (From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error;

   function Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString) return Godot.Global_Scope.Error;

   function Rename_Absolute (From : Godot.GString; To : Godot.GString) return Godot.Global_Scope.Error;

   function Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Remove_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   function Is_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   function Read_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.GString;

   function Create_Link
     (Self   : Godot.DirAccess.DirAccess;
      Source : Godot.GString;
      Target : Godot.GString) return Godot.Global_Scope.Error;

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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DirAccess.DirAccess with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.DirAccess;
