--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.Control;
limited with Godot.TextureRect;

package Godot.EditorResourceTooltipPlugin is

   type EditorResourceTooltipPlugin is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorResourceTooltipPlugin, like EditorResourceTooltipPlugin.new () in GDScript.
   function Create return EditorResourceTooltipPlugin'Class;

   procedure Request_Thumbnail
     (Self    : Godot.EditorResourceTooltipPlugin.EditorResourceTooltipPlugin;
      Path    : Godot.GString;
      Control : Godot.TextureRect.TextureRect'Class);

   --  Make Extended, an Ada type derived from EditorResourceTooltipPlugin, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorResourceTooltipPlugin.EditorResourceTooltipPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Handles :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean := null;
      Make_Tooltip_For_Path :
        access function
          (Self     : in out Extended;
           Path     : Godot.GString;
           Metadata : Godot.Dictionary;
           Base     : Godot.Control.Control'Class)
          return Godot.Control.Control'Class := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorResourceTooltipPlugin;
