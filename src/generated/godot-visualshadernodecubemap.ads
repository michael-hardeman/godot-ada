--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;
limited with Godot.TextureLayered;

package Godot.VisualShaderNodeCubemap is

   type VisualShaderNodeCubemap is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Source is
     (SOURCE_TEXTURE,
      SOURCE_PORT,
      SOURCE_MAX);
   for Source use
     (SOURCE_TEXTURE => 0,
      SOURCE_PORT => 1,
      SOURCE_MAX => 2);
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

   --  A new VisualShaderNodeCubemap, like VisualShaderNodeCubemap.new () in GDScript.
   function Create return VisualShaderNodeCubemap'Class;

   procedure Set_Source
     (Self  : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap;
      Value : Godot.VisualShaderNodeCubemap.Source);

   function Get_Source
     (Self : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap) return Godot.VisualShaderNodeCubemap.Source;

   procedure Set_Cube_Map
     (Self  : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap;
      Value : Godot.TextureLayered.TextureLayered'Class);

   function Get_Cube_Map
     (Self : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap) return Godot.TextureLayered.TextureLayered'Class;

   procedure Set_Texture_Type
     (Self  : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap;
      Value : Godot.VisualShaderNodeCubemap.TextureType);

   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap) return Godot.VisualShaderNodeCubemap.TextureType;

   --  Make Extended, an Ada type derived from VisualShaderNodeCubemap, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap with private;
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

end Godot.VisualShaderNodeCubemap;
