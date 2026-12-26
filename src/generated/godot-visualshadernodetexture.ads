--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;
limited with Godot.Texture2D;

package Godot.VisualShaderNodeTexture is

   type VisualShaderNodeTexture is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Source is
     (SOURCE_TEXTURE,
      SOURCE_SCREEN,
      SOURCE_2D_TEXTURE,
      SOURCE_2D_NORMAL,
      SOURCE_DEPTH,
      SOURCE_PORT,
      SOURCE_3D_NORMAL,
      SOURCE_ROUGHNESS,
      SOURCE_MAX);
   for Source use
     (SOURCE_TEXTURE => 0,
      SOURCE_SCREEN => 1,
      SOURCE_2D_TEXTURE => 2,
      SOURCE_2D_NORMAL => 3,
      SOURCE_DEPTH => 4,
      SOURCE_PORT => 5,
      SOURCE_3D_NORMAL => 6,
      SOURCE_ROUGHNESS => 7,
      SOURCE_MAX => 8);
   for Source'Size use 64;

   type TextureType is
     (TYPE_DATA,
      TYPE_COLOR,
      TYPE_NORMAL_MAP,
      TYPE_MAX);
   for TextureType use
     (TYPE_DATA => 0,
      TYPE_COLOR => 1,
      TYPE_NORMAL_MAP => 2,
      TYPE_MAX => 3);
   for TextureType'Size use 64;

   --  A new VisualShaderNodeTexture, like VisualShaderNodeTexture.new () in GDScript.
   function Create return VisualShaderNodeTexture'Class;

   procedure Set_Source
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.VisualShaderNodeTexture.Source);

   function Get_Source
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.VisualShaderNodeTexture.Source;

   procedure Set_Texture
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.Texture2D.Texture2D'Class);

   function Get_Texture
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Texture_Type
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.VisualShaderNodeTexture.TextureType);

   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.VisualShaderNodeTexture.TextureType;

   --  Make Extended, an Ada type derived from VisualShaderNodeTexture, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeTexture.VisualShaderNodeTexture with private;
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

end Godot.VisualShaderNodeTexture;
