--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.RenderSceneBuffers;
limited with Godot.RenderSceneData;

package Godot.RenderData is

   type RenderData is new Godot.Object.Object with null record;

   function Get_Render_Scene_Buffers
     (Self : Godot.RenderData.RenderData) return Godot.RenderSceneBuffers.RenderSceneBuffers'Class;

   function Get_Render_Scene_Data
     (Self : Godot.RenderData.RenderData) return Godot.RenderSceneData.RenderSceneData'Class;

   function Get_Environment (Self : Godot.RenderData.RenderData) return Godot.RID;

   function Get_Camera_Attributes (Self : Godot.RenderData.RenderData) return Godot.RID;

   --  Make Extended, an Ada type derived from RenderData, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderData.RenderData with private;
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

end Godot.RenderData;
