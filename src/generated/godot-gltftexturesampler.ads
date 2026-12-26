--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.GLTFTextureSampler is

   type GLTFTextureSampler is new Godot.Resource.Resource with null record;

   --  A new GLTFTextureSampler, like GLTFTextureSampler.new () in GDScript.
   function Create return GLTFTextureSampler'Class;

   function Get_Mag_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer;

   procedure Set_Mag_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Filter_Mode : Integer);

   function Get_Min_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer;

   procedure Set_Min_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Filter_Mode : Integer);

   function Get_Wrap_S (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer;

   procedure Set_Wrap_S (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Wrap_Mode : Integer);

   function Get_Wrap_T (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer;

   procedure Set_Wrap_T (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Wrap_Mode : Integer);

   --  Make Extended, an Ada type derived from GLTFTextureSampler, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFTextureSampler.GLTFTextureSampler with private;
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

end Godot.GLTFTextureSampler;
