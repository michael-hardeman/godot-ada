--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
limited with Godot.Shader;
limited with Godot.Texture3D;

package Godot.FogMaterial is

   type FogMaterial is new Godot.Material.Material with null record;

   --  A new FogMaterial, like FogMaterial.new () in GDScript.
   function Create return FogMaterial'Class;

   procedure Set_Density (Self : Godot.FogMaterial.FogMaterial; Density : Float);

   function Get_Density (Self : Godot.FogMaterial.FogMaterial) return Float;

   procedure Set_Albedo (Self : Godot.FogMaterial.FogMaterial; Albedo : Godot.Color);

   function Get_Albedo (Self : Godot.FogMaterial.FogMaterial) return Godot.Color;

   procedure Set_Emission (Self : Godot.FogMaterial.FogMaterial; Emission : Godot.Color);

   function Get_Emission (Self : Godot.FogMaterial.FogMaterial) return Godot.Color;

   procedure Set_Height_Falloff (Self : Godot.FogMaterial.FogMaterial; Height_Falloff : Float);

   function Get_Height_Falloff (Self : Godot.FogMaterial.FogMaterial) return Float;

   procedure Set_Edge_Fade (Self : Godot.FogMaterial.FogMaterial; Edge_Fade : Float);

   function Get_Edge_Fade (Self : Godot.FogMaterial.FogMaterial) return Float;

   procedure Set_Density_Texture
     (Self            : Godot.FogMaterial.FogMaterial;
      Density_Texture : Godot.Texture3D.Texture3D'Class);

   function Get_Density_Texture (Self : Godot.FogMaterial.FogMaterial) return Godot.Texture3D.Texture3D'Class;

   --  Make Extended, an Ada type derived from FogMaterial, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FogMaterial.FogMaterial with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Shader_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Shader_Mode :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := null;
      Can_Do_Next_Pass :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Use_Render_Priority :
        access function
          (Self : in out Extended)
          return Boolean := null;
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

end Godot.FogMaterial;
