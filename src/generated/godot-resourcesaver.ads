--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Interfaces;
limited with Godot.Resource;
limited with Godot.ResourceFormatSaver;

package Godot.ResourceSaver is

   type ResourceSaver is new Godot.Object.Object with null record;

   type SaverFlags is new Interfaces.Unsigned_64;
   FLAG_NONE                      : constant SaverFlags := 0;
   FLAG_RELATIVE_PATHS            : constant SaverFlags := 1;
   FLAG_BUNDLE_RESOURCES          : constant SaverFlags := 2;
   FLAG_CHANGE_PATH               : constant SaverFlags := 4;
   FLAG_OMIT_EDITOR_PROPERTIES    : constant SaverFlags := 8;
   FLAG_SAVE_BIG_ENDIAN           : constant SaverFlags := 16;
   FLAG_COMPRESS                  : constant SaverFlags := 32;
   FLAG_REPLACE_SUBRESOURCE_PATHS : constant SaverFlags := 64;

   --  The engine's one instance of this class.
   function Singleton return ResourceSaver;

   --  A new ResourceSaver, like ResourceSaver.new () in GDScript.
   function Create return ResourceSaver'Class;

   function Save
     (Self           : Godot.ResourceSaver.ResourceSaver;
      Resource_Value : Godot.Resource.Resource'Class;
      Path           : Godot.GString := +"";
      Flags          : Godot.ResourceSaver.SaverFlags := Godot.ResourceSaver.SaverFlags (0))
     return Godot.Global_Scope.Error;

   function Set_Uid
     (Self     : Godot.ResourceSaver.ResourceSaver;
      Resource : Godot.GString;
      Uid      : Long_Long_Integer) return Godot.Global_Scope.Error;

   function Get_Recognized_Extensions
     (Self       : Godot.ResourceSaver.ResourceSaver;
      Type_Value : Godot.Resource.Resource'Class) return Godot.PackedStringArray;

   procedure Add_Resource_Format_Saver
     (Self         : Godot.ResourceSaver.ResourceSaver;
      Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class;
      At_Front     : Boolean := False);

   procedure Remove_Resource_Format_Saver
     (Self         : Godot.ResourceSaver.ResourceSaver;
      Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class);

   function Get_Resource_Id_For_Path
     (Self     : Godot.ResourceSaver.ResourceSaver;
      Path     : Godot.GString;
      Generate : Boolean := False) return Long_Long_Integer;

   --  Make Extended, an Ada type derived from ResourceSaver, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceSaver.ResourceSaver with private;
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

end Godot.ResourceSaver;
