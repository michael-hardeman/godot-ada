--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
limited with Godot.Shader;

package Godot.CanvasItemMaterial is

   type CanvasItemMaterial is new Godot.Material.Material with null record;

   type BlendMode is
     (BLEND_MODE_MIX,
      BLEND_MODE_ADD,
      BLEND_MODE_SUB,
      BLEND_MODE_MUL,
      BLEND_MODE_PREMULT_ALPHA);
   for BlendMode use
     (BLEND_MODE_MIX => 0,
      BLEND_MODE_ADD => 1,
      BLEND_MODE_SUB => 2,
      BLEND_MODE_MUL => 3,
      BLEND_MODE_PREMULT_ALPHA => 4);
   for BlendMode'Size use 64;

   type LightMode is
     (LIGHT_MODE_NORMAL,
      LIGHT_MODE_UNSHADED,
      LIGHT_MODE_LIGHT_ONLY);
   for LightMode use
     (LIGHT_MODE_NORMAL => 0,
      LIGHT_MODE_UNSHADED => 1,
      LIGHT_MODE_LIGHT_ONLY => 2);
   for LightMode'Size use 64;

   --  A new CanvasItemMaterial, like CanvasItemMaterial.new () in GDScript.
   function Create return CanvasItemMaterial'Class;

   procedure Set_Blend_Mode
     (Self       : Godot.CanvasItemMaterial.CanvasItemMaterial;
      Blend_Mode : Godot.CanvasItemMaterial.BlendMode);

   function Get_Blend_Mode
     (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Godot.CanvasItemMaterial.BlendMode;

   procedure Set_Light_Mode
     (Self       : Godot.CanvasItemMaterial.CanvasItemMaterial;
      Light_Mode : Godot.CanvasItemMaterial.LightMode);

   function Get_Light_Mode
     (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Godot.CanvasItemMaterial.LightMode;

   procedure Set_Particles_Animation (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Particles_Anim : Boolean);

   function Get_Particles_Animation (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Boolean;

   procedure Set_Particles_Anim_H_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Frames : Integer);

   function Get_Particles_Anim_H_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Integer;

   procedure Set_Particles_Anim_V_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Frames : Integer);

   function Get_Particles_Anim_V_Frames (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Integer;

   procedure Set_Particles_Anim_Loop (Self : Godot.CanvasItemMaterial.CanvasItemMaterial; Loop_Value : Boolean);

   function Get_Particles_Anim_Loop (Self : Godot.CanvasItemMaterial.CanvasItemMaterial) return Boolean;

   --  Make Extended, an Ada type derived from CanvasItemMaterial, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CanvasItemMaterial.CanvasItemMaterial with private;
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

end Godot.CanvasItemMaterial;
