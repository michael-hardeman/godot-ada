--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorVCSInterface;
