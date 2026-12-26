--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture3D;
limited with Godot.Gradient;
limited with Godot.Image;
limited with Godot.Noise;

package Godot.NoiseTexture3D is

   type NoiseTexture3D is new Godot.Texture3D.Texture3D with null record;

   --  A new NoiseTexture3D, like NoiseTexture3D.new () in GDScript.
   function Create return NoiseTexture3D'Class;

   procedure Set_Width (Self : Godot.NoiseTexture3D.NoiseTexture3D; Width : Integer);

   procedure Set_Height (Self : Godot.NoiseTexture3D.NoiseTexture3D; Height : Integer);

   procedure Set_Depth (Self : Godot.NoiseTexture3D.NoiseTexture3D; Depth : Integer);

   procedure Set_Noise (Self : Godot.NoiseTexture3D.NoiseTexture3D; Noise_Value : Godot.Noise.Noise'Class);

   function Get_Noise (Self : Godot.NoiseTexture3D.NoiseTexture3D) return Godot.Noise.Noise'Class;

   procedure Set_Color_Ramp
     (Self           : Godot.NoiseTexture3D.NoiseTexture3D;
      Gradient_Value : Godot.Gradient.Gradient'Class);

   function Get_Color_Ramp (Self : Godot.NoiseTexture3D.NoiseTexture3D) return Godot.Gradient.Gradient'Class;

   procedure Set_Seamless (Self : Godot.NoiseTexture3D.NoiseTexture3D; Seamless : Boolean);

   function Get_Seamless (Self : Godot.NoiseTexture3D.NoiseTexture3D) return Boolean;

   procedure Set_Invert (Self : Godot.NoiseTexture3D.NoiseTexture3D; Invert : Boolean);

   function Get_Invert (Self : Godot.NoiseTexture3D.NoiseTexture3D) return Boolean;

   procedure Set_Normalize (Self : Godot.NoiseTexture3D.NoiseTexture3D; Normalize : Boolean);

   function Is_Normalized (Self : Godot.NoiseTexture3D.NoiseTexture3D) return Boolean;

   procedure Set_Seamless_Blend_Skirt (Self : Godot.NoiseTexture3D.NoiseTexture3D; Seamless_Blend_Skirt : Float);

   function Get_Seamless_Blend_Skirt (Self : Godot.NoiseTexture3D.NoiseTexture3D) return Float;

   --  Make Extended, an Ada type derived from NoiseTexture3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NoiseTexture3D.NoiseTexture3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Depth :
        access function
          (Self : in out Extended)
          return Integer := null;
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Data :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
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

end Godot.NoiseTexture3D;
