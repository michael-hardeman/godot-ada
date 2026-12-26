--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;

package Godot.ClassDB is

   type ClassDB is new Godot.Object.Object with null record;

   type APIType is
     (API_CORE,
      API_EDITOR,
      API_EXTENSION,
      API_EDITOR_EXTENSION,
      API_NONE);
   for APIType use
     (API_CORE => 0,
      API_EDITOR => 1,
      API_EXTENSION => 2,
      API_EDITOR_EXTENSION => 3,
      API_NONE => 4);
   for APIType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return ClassDB;

   --  A new ClassDB, like ClassDB.new () in GDScript.
   function Create return ClassDB'Class;

   function Get_Class_List (Self : Godot.ClassDB.ClassDB) return Godot.PackedStringArray;

   function Get_Inheriters_From_Class
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName) return Godot.PackedStringArray;

   function Get_Parent_Class (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.StringName;

   function Class_Exists (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   function Is_Parent_Class
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Inherits : Godot.StringName) return Boolean;

   function Can_Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   function Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.Variant;

   function Class_Get_Api_Type (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.ClassDB.APIType;

   function Class_Has_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Boolean;

   function Class_Get_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Godot.Dictionary;

   function Class_Get_Signal_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   function Class_Get_Property_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   function Class_Get_Property_Getter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName;

   function Class_Get_Property_Setter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName;

   function Class_Get_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName) return Godot.Variant;

   function Class_Set_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) return Godot.Global_Scope.Error;

   function Class_Get_Property_Default_Value
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.Variant;

   function Class_Has_Method
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   function Class_Get_Method_Argument_Count
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Integer;

   function Class_Get_Method_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   function Class_Call_Static
     (Self      : Godot.ClassDB.ClassDB;
      Class     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   function Class_Get_Integer_Constant_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   function Class_Has_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Boolean;

   function Class_Get_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Long_Long_Integer;

   function Class_Has_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   function Class_Get_Enum_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   function Class_Get_Enum_Constants
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   function Class_Get_Integer_Constant_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.StringName;

   function Is_Class_Enum_Bitfield
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   function Is_Class_Enabled (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   function Is_Class_Exposed (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   --  Make Extended, an Ada type derived from ClassDB, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ClassDB.ClassDB with private;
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

end Godot.ClassDB;
