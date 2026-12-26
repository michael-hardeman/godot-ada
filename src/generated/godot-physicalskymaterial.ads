--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.PhysicalSkyMaterial is

   type PhysicalSkyMaterial is new Godot.Material.Material with null record;

   --  A new PhysicalSkyMaterial, like PhysicalSkyMaterial.new () in GDScript.
   function Create return PhysicalSkyMaterial'Class;

   procedure Set_Rayleigh_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Rayleigh : Float);

   function Get_Rayleigh_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   procedure Set_Rayleigh_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color);

   function Get_Rayleigh_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color;

   procedure Set_Mie_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Mie : Float);

   function Get_Mie_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   procedure Set_Mie_Eccentricity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Eccentricity : Float);

   function Get_Mie_Eccentricity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   procedure Set_Mie_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color);

   function Get_Mie_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color;

   procedure Set_Turbidity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Turbidity : Float);

   function Get_Turbidity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   procedure Set_Sun_Disk_Scale (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Scale : Float);

   function Get_Sun_Disk_Scale (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   procedure Set_Ground_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color);

   function Get_Ground_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color;

   procedure Set_Energy_Multiplier (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Multiplier : Float);

   function Get_Energy_Multiplier (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   procedure Set_Use_Debanding (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Use_Debanding : Boolean);

   function Get_Use_Debanding (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Boolean;

   procedure Set_Night_Sky
     (Self      : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial;
      Night_Sky : Godot.Texture2D.Texture2D'Class);

   function Get_Night_Sky
     (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Make Extended, an Ada type derived from PhysicalSkyMaterial, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicalSkyMaterial.PhysicalSkyMaterial with private;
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

end Godot.PhysicalSkyMaterial;
