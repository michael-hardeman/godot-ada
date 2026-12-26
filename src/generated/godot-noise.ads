--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Image;

package Godot.Noise is

   type Noise is new Godot.Resource.Resource with null record;

   function Get_Noise_1d (Self : Godot.Noise.Noise; X : Float) return Float;

   function Get_Noise_2d
     (Self : Godot.Noise.Noise;
      X    : Float;
      Y    : Float) return Float;

   function Get_Noise_2dv (Self : Godot.Noise.Noise; V : Godot.Vector2) return Float;

   function Get_Noise_3d
     (Self : Godot.Noise.Noise;
      X    : Float;
      Y    : Float;
      Z    : Float) return Float;

   function Get_Noise_3dv (Self : Godot.Noise.Noise; V : Godot.Vector3) return Float;

   function Get_Image
     (Self        : Godot.Noise.Noise;
      Width       : Integer;
      Height      : Integer;
      Invert      : Boolean := False;
      In_3d_Space : Boolean := False;
      Normalize   : Boolean := True) return Godot.Image.Image'Class;

   function Get_Seamless_Image
     (Self        : Godot.Noise.Noise;
      Width       : Integer;
      Height      : Integer;
      Invert      : Boolean := False;
      In_3d_Space : Boolean := False;
      Skirt       : Float := 0.1;
      Normalize   : Boolean := True) return Godot.Image.Image'Class;

   function Get_Image_3d
     (Self      : Godot.Noise.Noise;
      Width     : Integer;
      Height    : Integer;
      Depth     : Integer;
      Invert    : Boolean := False;
      Normalize : Boolean := True) return Godot.GArray;

   function Get_Seamless_Image_3d
     (Self      : Godot.Noise.Noise;
      Width     : Integer;
      Height    : Integer;
      Depth     : Integer;
      Invert    : Boolean := False;
      Skirt     : Float := 0.1;
      Normalize : Boolean := True) return Godot.GArray;

   --  Make Extended, an Ada type derived from Noise, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Noise.Noise with private;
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

end Godot.Noise;
