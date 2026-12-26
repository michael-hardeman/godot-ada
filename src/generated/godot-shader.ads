--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Texture;

package Godot.Shader is

   type Shader is new Godot.Resource.Resource with null record;

   type Mode is
     (MODE_SPATIAL,
      MODE_CANVAS_ITEM,
      MODE_PARTICLES,
      MODE_SKY,
      MODE_FOG,
      MODE_TEXTURE_BLIT);
   for Mode use
     (MODE_SPATIAL => 0,
      MODE_CANVAS_ITEM => 1,
      MODE_PARTICLES => 2,
      MODE_SKY => 3,
      MODE_FOG => 4,
      MODE_TEXTURE_BLIT => 5);
   for Mode'Size use 64;

   --  A new Shader, like Shader.new () in GDScript.
   function Create return Shader'Class;

   function Get_Mode (Self : Godot.Shader.Shader) return Godot.Shader.Mode;

   procedure Set_Code (Self : Godot.Shader.Shader; Code : Godot.GString);

   function Get_Code (Self : Godot.Shader.Shader) return Godot.GString;

   procedure Set_Default_Texture_Parameter
     (Self          : Godot.Shader.Shader;
      Name          : Godot.StringName;
      Texture_Value : Godot.Texture.Texture'Class;
      Index         : Integer := 0);

   function Get_Default_Texture_Parameter
     (Self  : Godot.Shader.Shader;
      Name  : Godot.StringName;
      Index : Integer := 0) return Godot.Texture.Texture'Class;

   function Get_Shader_Uniform_List (Self : Godot.Shader.Shader; Get_Groups : Boolean := False) return Godot.GArray;

   procedure Set_Include_Path (Self : Godot.Shader.Shader; Path : Godot.GString);

   procedure Inspect_Native_Shader_Code (Self : Godot.Shader.Shader);

   --  Make Extended, an Ada type derived from Shader, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Shader.Shader with private;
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

end Godot.Shader;
