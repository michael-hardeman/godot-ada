--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Image;

package Godot.GLTFSpecGloss is

   type GLTFSpecGloss is new Godot.Resource.Resource with null record;

   --  A new GLTFSpecGloss, like GLTFSpecGloss.new () in GDScript.
   function Create return GLTFSpecGloss'Class;

   function Get_Diffuse_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Image.Image'Class;

   procedure Set_Diffuse_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Diffuse_Img : Godot.Image.Image'Class);

   function Get_Diffuse_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Color;

   procedure Set_Diffuse_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Diffuse_Factor : Godot.Color);

   function Get_Gloss_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Float;

   procedure Set_Gloss_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Gloss_Factor : Float);

   function Get_Specular_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Color;

   procedure Set_Specular_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Specular_Factor : Godot.Color);

   function Get_Spec_Gloss_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Image.Image'Class;

   procedure Set_Spec_Gloss_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Spec_Gloss_Img : Godot.Image.Image'Class);

   --  Make Extended, an Ada type derived from GLTFSpecGloss, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFSpecGloss.GLTFSpecGloss with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GLTFSpecGloss;
