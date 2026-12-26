--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PlaceholderTextureLayered;
with Interfaces;
limited with Godot.Image;

package Godot.PlaceholderTexture2DArray is

   type PlaceholderTexture2DArray is new Godot.PlaceholderTextureLayered.PlaceholderTextureLayered with null record;

   --  A new PlaceholderTexture2DArray, like PlaceholderTexture2DArray.new () in GDScript.
   function Create return PlaceholderTexture2DArray'Class;

   --  Make Extended, an Ada type derived from PlaceholderTexture2DArray, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PlaceholderTexture2DArray.PlaceholderTexture2DArray with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      Get_Layered_Type :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Layers :
        access function
          (Self : in out Extended)
          return Integer := null;
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Layer_Data :
        access function
          (Self        : in out Extended;
           Layer_Index : Integer)
          return Godot.Image.Image'Class := null;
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

end Godot.PlaceholderTexture2DArray;
