--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture;
with Interfaces;
limited with Godot.Image;

package Godot.TextureLayered is

   type TextureLayered is new Godot.Texture.Texture with null record;

   type LayeredType is
     (LAYERED_TYPE_2D_ARRAY,
      LAYERED_TYPE_CUBEMAP,
      LAYERED_TYPE_CUBEMAP_ARRAY);
   for LayeredType use
     (LAYERED_TYPE_2D_ARRAY => 0,
      LAYERED_TYPE_CUBEMAP => 1,
      LAYERED_TYPE_CUBEMAP_ARRAY => 2);
   for LayeredType'Size use 64;

   --  A new TextureLayered, like TextureLayered.new () in GDScript.
   function Create return TextureLayered'Class;

   function Get_Format (Self : Godot.TextureLayered.TextureLayered) return Godot.Image.Format;

   function Get_Layered_Type (Self : Godot.TextureLayered.TextureLayered) return Godot.TextureLayered.LayeredType;

   function Get_Width (Self : Godot.TextureLayered.TextureLayered) return Integer;

   function Get_Height (Self : Godot.TextureLayered.TextureLayered) return Integer;

   function Get_Layers (Self : Godot.TextureLayered.TextureLayered) return Integer;

   function Has_Mipmaps (Self : Godot.TextureLayered.TextureLayered) return Boolean;

   function Get_Layer_Data
     (Self  : Godot.TextureLayered.TextureLayered;
      Layer : Integer) return Godot.Image.Image'Class;

   --  Make Extended, an Ada type derived from TextureLayered, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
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

end Godot.TextureLayered;
