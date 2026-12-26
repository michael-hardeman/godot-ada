--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
limited with Godot.Shader;

package Godot.BlitMaterial is

   type BlitMaterial is new Godot.Material.Material with null record;

   type BlendMode is
     (BLEND_MODE_MIX,
      BLEND_MODE_ADD,
      BLEND_MODE_SUB,
      BLEND_MODE_MUL,
      BLEND_MODE_DISABLED,
      BLEND_MODE_PREMULTIPLIED_ALPHA);
   for BlendMode use
     (BLEND_MODE_MIX => 0,
      BLEND_MODE_ADD => 1,
      BLEND_MODE_SUB => 2,
      BLEND_MODE_MUL => 3,
      BLEND_MODE_DISABLED => 4,
      BLEND_MODE_PREMULTIPLIED_ALPHA => 5);
   for BlendMode'Size use 64;

   --  A new BlitMaterial, like BlitMaterial.new () in GDScript.
   function Create return BlitMaterial'Class;

   procedure Set_Blend_Mode (Self : Godot.BlitMaterial.BlitMaterial; Blend_Mode : Godot.BlitMaterial.BlendMode);

   function Get_Blend_Mode (Self : Godot.BlitMaterial.BlitMaterial) return Godot.BlitMaterial.BlendMode;

   --  Make Extended, an Ada type derived from BlitMaterial, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BlitMaterial.BlitMaterial with private;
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

end Godot.BlitMaterial;
