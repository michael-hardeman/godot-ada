--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderData;
limited with Godot.RenderSceneBuffers;
limited with Godot.RenderSceneData;

package Godot.RenderDataExtension is

   type RenderDataExtension is new Godot.RenderData.RenderData with null record;

   --  A new RenderDataExtension, like RenderDataExtension.new () in GDScript.
   function Create return RenderDataExtension'Class;

   --  Make Extended, an Ada type derived from RenderDataExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderDataExtension.RenderDataExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Render_Scene_Buffers :
        access function
          (Self : in out Extended)
          return Godot.RenderSceneBuffers.RenderSceneBuffers'Class := null;
      Get_Render_Scene_Data :
        access function
          (Self : in out Extended)
          return Godot.RenderSceneData.RenderSceneData'Class := null;
      Get_Environment :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Camera_Attributes :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.RenderDataExtension;
