--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Shader;

package Godot.Material is

   type Material is new Godot.Resource.Resource with null record;

   RENDER_PRIORITY_MAX : constant := 127;
   RENDER_PRIORITY_MIN : constant := -128;

   --  A new Material, like Material.new () in GDScript.
   function Create return Material'Class;

   procedure Set_Next_Pass (Self : Godot.Material.Material; Next_Pass : Godot.Material.Material'Class);

   function Get_Next_Pass (Self : Godot.Material.Material) return Godot.Material.Material'Class;

   procedure Set_Render_Priority (Self : Godot.Material.Material; Priority : Integer);

   function Get_Render_Priority (Self : Godot.Material.Material) return Integer;

   procedure Inspect_Native_Shader_Code (Self : Godot.Material.Material);

   function Create_Placeholder (Self : Godot.Material.Material) return Godot.Resource.Resource'Class;

   --  Make Extended, an Ada type derived from Material, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Material.Material with private;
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

end Godot.Material;
