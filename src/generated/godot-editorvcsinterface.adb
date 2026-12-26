--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorVCSInterface;

package body Godot.EditorVCSInterface is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorVCSInterface.EditorVCSInterface do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorVCSInterface'Class is
   begin
      return EditorVCSInterface'Class (Runtime.Construct_Object ("EditorVCSInterface", EditorVCSInterface'Tag));
   end Create;

   Create_Diff_Line_Bind : Runtime.Method_Cache;

   function Create_Diff_Line
     (Self        : Godot.EditorVCSInterface.EditorVCSInterface;
      New_Line_No : Integer;
      Old_Line_No : Integer;
      Content     : Godot.GString;
      Status      : Godot.GString) return Godot.Dictionary is
      New_Line_No_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Line_No);
      Old_Line_No_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Old_Line_No);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Create_Diff_Line_Bind, "EditorVCSInterface", "create_diff_line", 2901184053,
         Runtime.Not_Null (Godot.Handle (Self)), [New_Line_No_Argument'Address, Old_Line_No_Argument'Address,
         Content.Value.Native'Address, Status.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Create_Diff_Line;

   Create_Diff_Hunk_Bind : Runtime.Method_Cache;

   function Create_Diff_Hunk
     (Self      : Godot.EditorVCSInterface.EditorVCSInterface;
      Old_Start : Integer;
      New_Start : Integer;
      Old_Lines : Integer;
      New_Lines : Integer) return Godot.Dictionary is
      Old_Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Old_Start);
      New_Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Start);
      Old_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Old_Lines);
      New_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Lines);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Create_Diff_Hunk_Bind, "EditorVCSInterface", "create_diff_hunk", 3784842090,
         Runtime.Not_Null (Godot.Handle (Self)), [Old_Start_Argument'Address, New_Start_Argument'Address,
         Old_Lines_Argument'Address, New_Lines_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Create_Diff_Hunk;

   Create_Diff_File_Bind : Runtime.Method_Cache;

   function Create_Diff_File
     (Self     : Godot.EditorVCSInterface.EditorVCSInterface;
      New_File : Godot.GString;
      Old_File : Godot.GString) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Create_Diff_File_Bind, "EditorVCSInterface", "create_diff_file", 2723227684,
         Runtime.Not_Null (Godot.Handle (Self)), [New_File.Value.Native'Address, Old_File.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Create_Diff_File;

   Create_Commit_Bind : Runtime.Method_Cache;

   function Create_Commit
     (Self           : Godot.EditorVCSInterface.EditorVCSInterface;
      Msg            : Godot.GString;
      Author         : Godot.GString;
      Id             : Godot.GString;
      Unix_Timestamp : Long_Long_Integer;
      Offset_Minutes : Long_Long_Integer) return Godot.Dictionary is
      Unix_Timestamp_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unix_Timestamp);
      Offset_Minutes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset_Minutes);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Create_Commit_Bind, "EditorVCSInterface", "create_commit", 1075983584,
         Runtime.Not_Null (Godot.Handle (Self)), [Msg.Value.Native'Address, Author.Value.Native'Address,
         Id.Value.Native'Address, Unix_Timestamp_Argument'Address, Offset_Minutes_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Create_Commit;

   Create_Status_File_Bind : Runtime.Method_Cache;

   function Create_Status_File
     (Self        : Godot.EditorVCSInterface.EditorVCSInterface;
      File_Path   : Godot.GString;
      Change_Type : Godot.EditorVCSInterface.ChangeType;
      Area        : Godot.EditorVCSInterface.TreeArea) return Godot.Dictionary is
      Change_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorVCSInterface.ChangeType'Enum_Rep (Change_Type);
      Area_Argument : aliased constant Interfaces.Integer_64 := Godot.EditorVCSInterface.TreeArea'Enum_Rep (Area);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Create_Status_File_Bind, "EditorVCSInterface", "create_status_file", 1083471673,
         Runtime.Not_Null (Godot.Handle (Self)), [File_Path.Value.Native'Address, Change_Type_Argument'Address,
         Area_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Create_Status_File;

   Add_Diff_Hunks_Into_Diff_File_Bind : Runtime.Method_Cache;

   function Add_Diff_Hunks_Into_Diff_File
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_File  : Godot.Dictionary;
      Diff_Hunks : Godot.GArray) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Add_Diff_Hunks_Into_Diff_File_Bind, "EditorVCSInterface", "add_diff_hunks_into_diff_file",
         4015243225, Runtime.Not_Null (Godot.Handle (Self)), [Diff_File.Value.Native'Address,
         Diff_Hunks.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Add_Diff_Hunks_Into_Diff_File;

   Add_Line_Diffs_Into_Diff_Hunk_Bind : Runtime.Method_Cache;

   function Add_Line_Diffs_Into_Diff_Hunk
     (Self       : Godot.EditorVCSInterface.EditorVCSInterface;
      Diff_Hunk  : Godot.Dictionary;
      Line_Diffs : Godot.GArray) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Add_Line_Diffs_Into_Diff_Hunk_Bind, "EditorVCSInterface", "add_line_diffs_into_diff_hunk",
         4015243225, Runtime.Not_Null (Godot.Handle (Self)), [Diff_Hunk.Value.Native'Address,
         Line_Diffs.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Add_Line_Diffs_Into_Diff_Hunk;

   Popup_Error_Bind : Runtime.Method_Cache;

   procedure Popup_Error (Self : Godot.EditorVCSInterface.EditorVCSInterface; Msg : Godot.GString) is
   begin
      Runtime.Call (Popup_Error_Bind, "EditorVCSInterface", "popup_error", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Msg.Value.Native'Address], System.Null_Address);
   end Popup_Error;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Initialize_Callback :
        access function
          (Self         : in out Extended;
           Project_Path : Godot.GString)
          return Boolean := Initialize;
      procedure Initialize_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Initialize
          (Extended, Initialize_Callback);
      Set_Credentials_Callback :
        access procedure
          (Self                 : in out Extended;
           Username             : Godot.GString;
           Password             : Godot.GString;
           Ssh_Public_Key_Path  : Godot.GString;
           Ssh_Private_Key_Path : Godot.GString;
           Ssh_Passphrase       : Godot.GString) := Set_Credentials;
      procedure Set_Credentials_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Set_Credentials
          (Extended, Set_Credentials_Callback);
      Get_Modified_Files_Data_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Modified_Files_Data;
      procedure Get_Modified_Files_Data_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Modified_Files_Data
          (Extended, Get_Modified_Files_Data_Callback);
      Stage_File_Callback :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := Stage_File;
      procedure Stage_File_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Stage_File
          (Extended, Stage_File_Callback);
      Unstage_File_Callback :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := Unstage_File;
      procedure Unstage_File_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Unstage_File
          (Extended, Unstage_File_Callback);
      Discard_File_Callback :
        access procedure
          (Self      : in out Extended;
           File_Path : Godot.GString) := Discard_File;
      procedure Discard_File_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Discard_File
          (Extended, Discard_File_Callback);
      Commit_Callback :
        access procedure
          (Self  : in out Extended;
           Msg   : Godot.GString;
           Amend : Boolean) := Commit;
      procedure Commit_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Commit
          (Extended, Commit_Callback);
      Allow_Amends_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Allow_Amends;
      procedure Allow_Amends_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Allow_Amends
          (Extended, Allow_Amends_Callback);
      Get_Diff_Callback :
        access function
          (Self       : in out Extended;
           Identifier : Godot.GString;
           Area       : Integer)
          return Godot.GArray := Get_Diff;
      procedure Get_Diff_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Diff
          (Extended, Get_Diff_Callback);
      Shut_Down_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Shut_Down;
      procedure Shut_Down_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Shut_Down
          (Extended, Shut_Down_Callback);
      Get_Vcs_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Vcs_Name;
      procedure Get_Vcs_Name_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Vcs_Name
          (Extended, Get_Vcs_Name_Callback);
      Get_Previous_Commits_Callback :
        access function
          (Self        : in out Extended;
           Max_Commits : Integer)
          return Godot.GArray := Get_Previous_Commits;
      procedure Get_Previous_Commits_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Previous_Commits
          (Extended, Get_Previous_Commits_Callback);
      Get_Branch_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Branch_List;
      procedure Get_Branch_List_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Branch_List
          (Extended, Get_Branch_List_Callback);
      Get_Remotes_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Remotes;
      procedure Get_Remotes_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Remotes
          (Extended, Get_Remotes_Callback);
      Create_Branch_Callback :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString) := Create_Branch;
      procedure Create_Branch_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Create_Branch
          (Extended, Create_Branch_Callback);
      Remove_Branch_Callback :
        access procedure
          (Self        : in out Extended;
           Branch_Name : Godot.GString) := Remove_Branch;
      procedure Remove_Branch_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Remove_Branch
          (Extended, Remove_Branch_Callback);
      Create_Remote_Callback :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString;
           Remote_Url  : Godot.GString) := Create_Remote;
      procedure Create_Remote_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Create_Remote
          (Extended, Create_Remote_Callback);
      Remove_Remote_Callback :
        access procedure
          (Self        : in out Extended;
           Remote_Name : Godot.GString) := Remove_Remote;
      procedure Remove_Remote_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Remove_Remote
          (Extended, Remove_Remote_Callback);
      Get_Current_Branch_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Current_Branch_Name;
      procedure Get_Current_Branch_Name_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Current_Branch_Name
          (Extended, Get_Current_Branch_Name_Callback);
      Checkout_Branch_Callback :
        access function
          (Self        : in out Extended;
           Branch_Name : Godot.GString)
          return Boolean := Checkout_Branch;
      procedure Checkout_Branch_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Checkout_Branch
          (Extended, Checkout_Branch_Callback);
      Pull_Callback :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString) := Pull;
      procedure Pull_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Pull
          (Extended, Pull_Callback);
      Push_Callback :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString;
           Force  : Boolean) := Push;
      procedure Push_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Push
          (Extended, Push_Callback);
      Fetch_Callback :
        access procedure
          (Self   : in out Extended;
           Remote : Godot.GString) := Fetch;
      procedure Fetch_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Fetch
          (Extended, Fetch_Callback);
      Get_Line_Diff_Callback :
        access function
          (Self      : in out Extended;
           File_Path : Godot.GString;
           Text      : Godot.GString)
          return Godot.GArray := Get_Line_Diff;
      procedure Get_Line_Diff_Thunk
        is new Godot.Virtuals.EditorVCSInterface.Get_Line_Diff
          (Extended, Get_Line_Diff_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorVCSInterface", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Initialize /= null then
            Registry.Add_Virtual (Class, "_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Set_Credentials /= null then
            Registry.Add_Virtual (Class, "_set_credentials", Set_Credentials_Thunk'Unrestricted_Access);
         end if;
         if Get_Modified_Files_Data /= null then
            Registry.Add_Virtual (Class, "_get_modified_files_data", Get_Modified_Files_Data_Thunk'Unrestricted_Access);
         end if;
         if Stage_File /= null then
            Registry.Add_Virtual (Class, "_stage_file", Stage_File_Thunk'Unrestricted_Access);
         end if;
         if Unstage_File /= null then
            Registry.Add_Virtual (Class, "_unstage_file", Unstage_File_Thunk'Unrestricted_Access);
         end if;
         if Discard_File /= null then
            Registry.Add_Virtual (Class, "_discard_file", Discard_File_Thunk'Unrestricted_Access);
         end if;
         if Commit /= null then
            Registry.Add_Virtual (Class, "_commit", Commit_Thunk'Unrestricted_Access);
         end if;
         if Allow_Amends /= null then
            Registry.Add_Virtual (Class, "_allow_amends", Allow_Amends_Thunk'Unrestricted_Access);
         end if;
         if Get_Diff /= null then
            Registry.Add_Virtual (Class, "_get_diff", Get_Diff_Thunk'Unrestricted_Access);
         end if;
         if Shut_Down /= null then
            Registry.Add_Virtual (Class, "_shut_down", Shut_Down_Thunk'Unrestricted_Access);
         end if;
         if Get_Vcs_Name /= null then
            Registry.Add_Virtual (Class, "_get_vcs_name", Get_Vcs_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Previous_Commits /= null then
            Registry.Add_Virtual (Class, "_get_previous_commits", Get_Previous_Commits_Thunk'Unrestricted_Access);
         end if;
         if Get_Branch_List /= null then
            Registry.Add_Virtual (Class, "_get_branch_list", Get_Branch_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Remotes /= null then
            Registry.Add_Virtual (Class, "_get_remotes", Get_Remotes_Thunk'Unrestricted_Access);
         end if;
         if Create_Branch /= null then
            Registry.Add_Virtual (Class, "_create_branch", Create_Branch_Thunk'Unrestricted_Access);
         end if;
         if Remove_Branch /= null then
            Registry.Add_Virtual (Class, "_remove_branch", Remove_Branch_Thunk'Unrestricted_Access);
         end if;
         if Create_Remote /= null then
            Registry.Add_Virtual (Class, "_create_remote", Create_Remote_Thunk'Unrestricted_Access);
         end if;
         if Remove_Remote /= null then
            Registry.Add_Virtual (Class, "_remove_remote", Remove_Remote_Thunk'Unrestricted_Access);
         end if;
         if Get_Current_Branch_Name /= null then
            Registry.Add_Virtual (Class, "_get_current_branch_name", Get_Current_Branch_Name_Thunk'Unrestricted_Access);
         end if;
         if Checkout_Branch /= null then
            Registry.Add_Virtual (Class, "_checkout_branch", Checkout_Branch_Thunk'Unrestricted_Access);
         end if;
         if Pull /= null then
            Registry.Add_Virtual (Class, "_pull", Pull_Thunk'Unrestricted_Access);
         end if;
         if Push /= null then
            Registry.Add_Virtual (Class, "_push", Push_Thunk'Unrestricted_Access);
         end if;
         if Fetch /= null then
            Registry.Add_Virtual (Class, "_fetch", Fetch_Thunk'Unrestricted_Access);
         end if;
         if Get_Line_Diff /= null then
            Registry.Add_Virtual (Class, "_get_line_diff", Get_Line_Diff_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorVCSInterface", Godot.EditorVCSInterface.EditorVCSInterface'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.EditorVCSInterface;
