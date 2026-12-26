--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Image;

package Godot.BitMap is

   type BitMap is new Godot.Resource.Resource with null record;

   --  A new BitMap, like BitMap.new () in GDScript.
   function Create return BitMap'Class;

   procedure Create (Self : Godot.BitMap.BitMap; Size : Godot.Vector2i);

   procedure Create_From_Image_Alpha
     (Self        : Godot.BitMap.BitMap;
      Image_Value : Godot.Image.Image'Class;
      Threshold   : Float := 0.1);

   procedure Set_Bitv
     (Self     : Godot.BitMap.BitMap;
      Position : Godot.Vector2i;
      Bit      : Boolean);

   procedure Set_Bit
     (Self : Godot.BitMap.BitMap;
      X    : Integer;
      Y    : Integer;
      Bit  : Boolean);

   function Get_Bitv (Self : Godot.BitMap.BitMap; Position : Godot.Vector2i) return Boolean;

   function Get_Bit
     (Self : Godot.BitMap.BitMap;
      X    : Integer;
      Y    : Integer) return Boolean;

   procedure Set_Bit_Rect
     (Self : Godot.BitMap.BitMap;
      Rect : Godot.Rect2i;
      Bit  : Boolean);

   function Get_True_Bit_Count (Self : Godot.BitMap.BitMap) return Integer;

   function Get_Size (Self : Godot.BitMap.BitMap) return Godot.Vector2i;

   procedure Resize (Self : Godot.BitMap.BitMap; New_Size : Godot.Vector2i);

   procedure Grow_Mask
     (Self   : Godot.BitMap.BitMap;
      Pixels : Integer;
      Rect   : Godot.Rect2i);

   function Convert_To_Image (Self : Godot.BitMap.BitMap) return Godot.Image.Image'Class;

   function Opaque_To_Polygons
     (Self    : Godot.BitMap.BitMap;
      Rect    : Godot.Rect2i;
      Epsilon : Float := 2.0) return Godot.GArray;

   --  Make Extended, an Ada type derived from BitMap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BitMap.BitMap with private;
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

end Godot.BitMap;
