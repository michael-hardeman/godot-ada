--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorVCSInterface;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorVCSInterface.
package Godot.Virtuals.EditorVCSInterface is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self         : in out Extended;
           Project_Path : Godot.GString)
          return Boolean;
   procedure Initialize (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self                 : in out Extended;
           Username             : Godot.GString;
           Password             : Godot.GString;
           Ssh_Public_Key_Path  : Godot.GString;
           Ssh_Private_Key_Path : Godot.GString;
           Ssh_Passphrase       : Godot.GString);
   procedure Set_Credentials (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Modified_Files_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString);
   procedure Stage_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString);
   procedure Unstage_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString);
   procedure Discard_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Msg   : Godot.GString;
           Amend : Boolean);
   procedure Commit (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Allow_Amends (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self       : in out Extended;
           Identifier : Godot.GString;
           Area       : Integer)
          return Godot.GArray;
   procedure Get_Diff (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Shut_Down (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Vcs_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self        : in out Extended;
           Max_Commits : Integer)
          return Godot.GArray;
   procedure Get_Previous_Commits (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Branch_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Remotes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString);
   procedure Create_Branch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString);
   procedure Remove_Branch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString;
           Remote_Url  : Godot.GString);
   procedure Create_Remote (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString);
   procedure Remove_Remote (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Current_Branch_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self        : in out Extended;
           Branch_Name : Godot.GString)
          return Boolean;
   procedure Checkout_Branch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString);
   procedure Pull (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString;
           Force  : Boolean);
   procedure Push (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString);
   procedure Fetch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorVCSInterface.EditorVCSInterface with private;
      Callback :
        access function
          (Self      : in out Extended;
           File_Path : Godot.GString;
           Text      : Godot.GString)
          return Godot.GArray;
   procedure Get_Line_Diff (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorVCSInterface;
