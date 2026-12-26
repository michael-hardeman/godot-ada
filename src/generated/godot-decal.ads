--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualInstance3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Decal is

   type Decal is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type DecalTexture is
     (TEXTURE_ALBEDO,
      TEXTURE_NORMAL,
      TEXTURE_ORM,
      TEXTURE_EMISSION,
      TEXTURE_MAX);
   for DecalTexture use
     (TEXTURE_ALBEDO => 0,
      TEXTURE_NORMAL => 1,
      TEXTURE_ORM => 2,
      TEXTURE_EMISSION => 3,
      TEXTURE_MAX => 4);
   for DecalTexture'Size use 64;

   --  A new Decal, like Decal.new () in GDScript.
   function Create return Decal'Class;

   procedure Set_Size (Self : Godot.Decal.Decal; Size : Godot.Vector3);

   function Get_Size (Self : Godot.Decal.Decal) return Godot.Vector3;

   procedure Set_Texture
     (Self       : Godot.Decal.Decal;
      Type_Value : Godot.Decal.DecalTexture;
      Texture    : Godot.Texture2D.Texture2D'Class);

   function Get_Texture
     (Self       : Godot.Decal.Decal;
      Type_Value : Godot.Decal.DecalTexture) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Emission_Energy (Self : Godot.Decal.Decal; Energy : Float);

   function Get_Emission_Energy (Self : Godot.Decal.Decal) return Float;

   procedure Set_Albedo_Mix (Self : Godot.Decal.Decal; Energy : Float);

   function Get_Albedo_Mix (Self : Godot.Decal.Decal) return Float;

   procedure Set_Modulate (Self : Godot.Decal.Decal; Color_Value : Godot.Color);

   function Get_Modulate (Self : Godot.Decal.Decal) return Godot.Color;

   procedure Set_Upper_Fade (Self : Godot.Decal.Decal; Fade : Float);

   function Get_Upper_Fade (Self : Godot.Decal.Decal) return Float;

   procedure Set_Lower_Fade (Self : Godot.Decal.Decal; Fade : Float);

   function Get_Lower_Fade (Self : Godot.Decal.Decal) return Float;

   procedure Set_Normal_Fade (Self : Godot.Decal.Decal; Fade : Float);

   function Get_Normal_Fade (Self : Godot.Decal.Decal) return Float;

   procedure Set_Enable_Distance_Fade (Self : Godot.Decal.Decal; Enable : Boolean);

   function Is_Distance_Fade_Enabled (Self : Godot.Decal.Decal) return Boolean;

   procedure Set_Distance_Fade_Begin (Self : Godot.Decal.Decal; Distance : Float);

   function Get_Distance_Fade_Begin (Self : Godot.Decal.Decal) return Float;

   procedure Set_Distance_Fade_Length (Self : Godot.Decal.Decal; Distance : Float);

   function Get_Distance_Fade_Length (Self : Godot.Decal.Decal) return Float;

   procedure Set_Cull_Mask (Self : Godot.Decal.Decal; Mask : Interfaces.Unsigned_32);

   function Get_Cull_Mask (Self : Godot.Decal.Decal) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from Decal, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Decal.Decal with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Decal;
