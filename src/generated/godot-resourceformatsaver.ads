--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;
limited with Godot.Resource;

package Godot.ResourceFormatSaver is

   type ResourceFormatSaver is new Godot.RefCounted.RefCounted with null record;

   --  A new ResourceFormatSaver, like ResourceFormatSaver.new () in GDScript.
   function Create return ResourceFormatSaver'Class;

   --  Make Extended, an Ada type derived from ResourceFormatSaver, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceFormatSaver.ResourceFormatSaver with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Save :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString;
           Flags          : Interfaces.Unsigned_32)
          return Godot.Global_Scope.Error := null;
      Set_Uid :
        access function
          (Self : in out Extended;
           Path : Godot.GString;
           Uid  : Long_Long_Integer)
          return Godot.Global_Scope.Error := null;
      Recognize :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Boolean := null;
      Get_Recognized_Extensions :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Godot.PackedStringArray := null;
      Recognize_Path :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString)
          return Boolean := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ResourceFormatSaver;
