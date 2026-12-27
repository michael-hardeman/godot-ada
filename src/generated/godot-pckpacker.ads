--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.PCKPacker is

   --  Creates packages that can be loaded into a running project.
   --
   --  The PCKPacker is used to create packages that can be loaded into a running project using
   --  ProjectSettings.Load_Resource_Pack.
   --
   --    var packer = PCKPacker.new()
   --    packer.pck_start("test.pck")
   --    packer.add_file("res://text.txt", "text.txt")
   --    packer.flush()
   --
   --  The above PCKPacker creates package test.pck, then adds a file named text.txt at the root of the package.
   --  Note: PCK is Godot's own pack file format. To create ZIP archives that can be read by any program, use
   --  ZIPPacker instead.
   type PCKPacker is new Godot.RefCounted.RefCounted with null record;

   --  A new PCKPacker, like PCKPacker.new () in GDScript.
   function Create return PCKPacker'Class;

   --  Creates a new PCK file at the file path Pck_Path. The .pck file extension isn't added automatically, so it
   --  should be part of Pck_Path (even though it's not required).
   function Pck_Start
     (Self              : Godot.PCKPacker.PCKPacker;
      Pck_Path          : Godot.GString;
      Alignment         : Integer := 32;
      Key               : Godot.GString := "0000000000000000000000000000000000000000000000000000000000000000";
      Encrypt_Directory : Boolean := False) return Godot.Global_Scope.Error;

   --  Pck_Start, raising Godot_Error unless the result is OK.
   procedure Pck_Start
     (Self              : Godot.PCKPacker.PCKPacker;
      Pck_Path          : Godot.GString;
      Alignment         : Integer := 32;
      Key               : Godot.GString := "0000000000000000000000000000000000000000000000000000000000000000";
      Encrypt_Directory : Boolean := False);

   --  Adds the Source_Path file to the current PCK package at the Target_Path internal path. The res:// prefix
   --  for Target_Path is optional and stripped internally. File content is immediately written to the PCK.
   function Add_File
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Source_Path : Godot.GString;
      Encrypt     : Boolean := False) return Godot.Global_Scope.Error;

   --  Add_File, raising Godot_Error unless the result is OK.
   procedure Add_File
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Source_Path : Godot.GString;
      Encrypt     : Boolean := False);

   --  Adds the Data to the current PCK package at the Target_Path internal path. The res:// prefix for
   --  Target_Path is optional and stripped internally. File content is immediately written to the PCK.
   function Add_File_From_Buffer
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Data        : Godot.PackedByteArray;
      Encrypt     : Boolean := False) return Godot.Global_Scope.Error;

   --  Add_File_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Add_File_From_Buffer
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString;
      Data        : Godot.PackedByteArray;
      Encrypt     : Boolean := False);

   --  Registers a file removal of the Target_Path internal path to the PCK. This is mainly used for patches. If
   --  the file at this path has been loaded from a previous PCK, it will be removed. The res:// prefix for
   --  Target_Path is optional and stripped internally.
   function Add_File_Removal
     (Self        : Godot.PCKPacker.PCKPacker;
      Target_Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Add_File_Removal, raising Godot_Error unless the result is OK.
   procedure Add_File_Removal (Self : Godot.PCKPacker.PCKPacker; Target_Path : Godot.GString);

   --  Writes the file directory and closes the PCK. If Verbose is true, a list of files added will be printed to
   --  the console for easier debugging.
   --  Note: PCKPacker will automatically flush when it's freed, which happens when it goes out of scope or when
   --  it gets assigned with null. In C# the reference must be disposed after use, either with the using
   --  statement or by calling the Dispose method directly.
   function Flush (Self : Godot.PCKPacker.PCKPacker; Verbose : Boolean := False) return Godot.Global_Scope.Error;

   --  Flush, raising Godot_Error unless the result is OK.
   procedure Flush (Self : Godot.PCKPacker.PCKPacker; Verbose : Boolean := False);

   --  Make Extended, an Ada type derived from PCKPacker, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PCKPacker.PCKPacker with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PCKPacker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PCKPacker;
