--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.ProceduralSkyMaterial is

   type ProceduralSkyMaterial is new Godot.Material.Material with null record;

   --  A new ProceduralSkyMaterial, like ProceduralSkyMaterial.new () in GDScript.
   function Create return ProceduralSkyMaterial'Class;

   procedure Set_Sky_Top_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Color_Value : Godot.Color);

   function Get_Sky_Top_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Sky_Horizon_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Sky_Horizon_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Sky_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float);

   function Get_Sky_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sky_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Multiplier : Float);

   function Get_Sky_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sky_Cover
     (Self      : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Sky_Cover : Godot.Texture2D.Texture2D'Class);

   function Get_Sky_Cover
     (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Sky_Cover_Modulate
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Sky_Cover_Modulate (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Ground_Bottom_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Ground_Bottom_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Ground_Horizon_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Ground_Horizon_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Ground_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float);

   function Get_Ground_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Ground_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Energy : Float);

   function Get_Ground_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sun_Angle_Max (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Degrees : Float);

   function Get_Sun_Angle_Max (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sun_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float);

   function Get_Sun_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Use_Debanding (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Use_Debanding : Boolean);

   function Get_Use_Debanding (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Boolean;

   procedure Set_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Multiplier : Float);

   function Get_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   --  Make Extended, an Ada type derived from ProceduralSkyMaterial, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ProceduralSkyMaterial.ProceduralSkyMaterial with private;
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

end Godot.ProceduralSkyMaterial;
