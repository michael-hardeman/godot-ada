--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Interfaces;

package Godot.RenderSceneData is

   type RenderSceneData is new Godot.Object.Object with null record;

   function Get_Cam_Transform (Self : Godot.RenderSceneData.RenderSceneData) return Godot.Transform3D;

   function Get_Cam_Projection (Self : Godot.RenderSceneData.RenderSceneData) return Godot.Projection;

   function Get_View_Count (Self : Godot.RenderSceneData.RenderSceneData) return Interfaces.Unsigned_32;

   function Get_View_Eye_Offset
     (Self : Godot.RenderSceneData.RenderSceneData;
      View : Interfaces.Unsigned_32) return Godot.Vector3;

   function Get_View_Projection
     (Self : Godot.RenderSceneData.RenderSceneData;
      View : Interfaces.Unsigned_32) return Godot.Projection;

   function Get_Uniform_Buffer (Self : Godot.RenderSceneData.RenderSceneData) return Godot.RID;

   --  Make Extended, an Ada type derived from RenderSceneData, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderSceneData.RenderSceneData with private;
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

end Godot.RenderSceneData;
