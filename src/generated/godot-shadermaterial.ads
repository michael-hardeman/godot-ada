--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
limited with Godot.Shader;

package Godot.ShaderMaterial is

   type ShaderMaterial is new Godot.Material.Material with null record;

   --  A new ShaderMaterial, like ShaderMaterial.new () in GDScript.
   function Create return ShaderMaterial'Class;

   procedure Set_Shader (Self : Godot.ShaderMaterial.ShaderMaterial; Shader_Value : Godot.Shader.Shader'Class);

   function Get_Shader (Self : Godot.ShaderMaterial.ShaderMaterial) return Godot.Shader.Shader'Class;

   procedure Set_Shader_Parameter
     (Self  : Godot.ShaderMaterial.ShaderMaterial;
      Param : Godot.StringName;
      Value : Godot.Variant);

   function Get_Shader_Parameter
     (Self  : Godot.ShaderMaterial.ShaderMaterial;
      Param : Godot.StringName) return Godot.Variant;

   --  Make Extended, an Ada type derived from ShaderMaterial, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ShaderMaterial.ShaderMaterial with private;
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

end Godot.ShaderMaterial;
