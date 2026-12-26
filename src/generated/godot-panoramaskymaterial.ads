--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.PanoramaSkyMaterial is

   type PanoramaSkyMaterial is new Godot.Material.Material with null record;

   --  A new PanoramaSkyMaterial, like PanoramaSkyMaterial.new () in GDScript.
   function Create return PanoramaSkyMaterial'Class;

   procedure Set_Panorama
     (Self    : Godot.PanoramaSkyMaterial.PanoramaSkyMaterial;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Panorama
     (Self : Godot.PanoramaSkyMaterial.PanoramaSkyMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Filtering_Enabled (Self : Godot.PanoramaSkyMaterial.PanoramaSkyMaterial; Enabled : Boolean);

   function Is_Filtering_Enabled (Self : Godot.PanoramaSkyMaterial.PanoramaSkyMaterial) return Boolean;

   procedure Set_Energy_Multiplier (Self : Godot.PanoramaSkyMaterial.PanoramaSkyMaterial; Multiplier : Float);

   function Get_Energy_Multiplier (Self : Godot.PanoramaSkyMaterial.PanoramaSkyMaterial) return Float;

   --  Make Extended, an Ada type derived from PanoramaSkyMaterial, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PanoramaSkyMaterial.PanoramaSkyMaterial with private;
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

end Godot.PanoramaSkyMaterial;
