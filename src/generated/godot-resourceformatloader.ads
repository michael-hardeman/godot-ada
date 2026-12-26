--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.ResourceFormatLoader is

   type ResourceFormatLoader is new Godot.RefCounted.RefCounted with null record;

   type CacheMode is
     (CACHE_MODE_IGNORE,
      CACHE_MODE_REUSE,
      CACHE_MODE_REPLACE,
      CACHE_MODE_IGNORE_DEEP,
      CACHE_MODE_REPLACE_DEEP);
   for CacheMode use
     (CACHE_MODE_IGNORE => 0,
      CACHE_MODE_REUSE => 1,
      CACHE_MODE_REPLACE => 2,
      CACHE_MODE_IGNORE_DEEP => 3,
      CACHE_MODE_REPLACE_DEEP => 4);
   for CacheMode'Size use 64;

   --  A new ResourceFormatLoader, like ResourceFormatLoader.new () in GDScript.
   function Create return ResourceFormatLoader'Class;

   --  Make Extended, an Ada type derived from ResourceFormatLoader, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Recognized_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Recognize_Path :
        access function
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.StringName)
          return Boolean := null;
      Handles_Type :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.StringName)
          return Boolean := null;
      Get_Resource_Type :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := null;
      Get_Resource_Script_Class :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := null;
      Get_Resource_Uid :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Long_Long_Integer := null;
      Get_Dependencies :
        access function
          (Self      : in out Extended;
           Path      : Godot.GString;
           Add_Types : Boolean)
          return Godot.PackedStringArray := null;
      Rename_Dependencies :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           Renames_Value : Godot.Dictionary)
          return Godot.Global_Scope.Error := null;
      Exists :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := null;
      Get_Classes_Used :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := null;
      Load :
        access function
          (Self            : in out Extended;
           Path            : Godot.GString;
           Original_Path   : Godot.GString;
           Use_Sub_Threads : Boolean;
           Cache_Mode      : Integer)
          return Godot.Variant := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ResourceFormatLoader;
