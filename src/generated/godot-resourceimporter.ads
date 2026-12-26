--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.ResourceImporter is

   type ResourceImporter is new Godot.RefCounted.RefCounted with null record;

   type ImportOrder is
     (IMPORT_ORDER_DEFAULT,
      IMPORT_ORDER_SCENE);
   for ImportOrder use
     (IMPORT_ORDER_DEFAULT => 0,
      IMPORT_ORDER_SCENE => 100);
   for ImportOrder'Size use 64;

   --  Make Extended, an Ada type derived from ResourceImporter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceImporter.ResourceImporter with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Build_Dependencies :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ResourceImporter;
