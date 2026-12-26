--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.Resource;
limited with Godot.Texture2D;

package Godot.EditorResourcePreviewGenerator is

   type EditorResourcePreviewGenerator is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorResourcePreviewGenerator, like EditorResourcePreviewGenerator.new () in GDScript.
   function Create return EditorResourcePreviewGenerator'Class;

   procedure Request_Draw_And_Wait
     (Self     : Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator;
      Viewport : Godot.RID);

   --  Make Extended, an Ada type derived from EditorResourcePreviewGenerator, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Handles :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean := null;
      Generate :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Size           : Godot.Vector2i;
           Metadata       : Godot.Dictionary)
          return Godot.Texture2D.Texture2D'Class := null;
      Generate_From_Path :
        access function
          (Self     : in out Extended;
           Path     : Godot.GString;
           Size     : Godot.Vector2i;
           Metadata : Godot.Dictionary)
          return Godot.Texture2D.Texture2D'Class := null;
      Generate_Small_Preview_Automatically :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Generate_Small_Preview :
        access function
          (Self : in out Extended)
          return Boolean := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorResourcePreviewGenerator;
