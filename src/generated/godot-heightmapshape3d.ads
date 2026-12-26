--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Shape3D;
limited with Godot.Image;

package Godot.HeightMapShape3D is

   type HeightMapShape3D is new Godot.Shape3D.Shape3D with null record;

   --  A new HeightMapShape3D, like HeightMapShape3D.new () in GDScript.
   function Create return HeightMapShape3D'Class;

   procedure Set_Map_Width (Self : Godot.HeightMapShape3D.HeightMapShape3D; Width : Integer);

   function Get_Map_Width (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Integer;

   procedure Set_Map_Depth (Self : Godot.HeightMapShape3D.HeightMapShape3D; Height : Integer);

   function Get_Map_Depth (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Integer;

   procedure Set_Map_Data (Self : Godot.HeightMapShape3D.HeightMapShape3D; Data : Godot.PackedFloat32Array);

   function Get_Map_Data (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Godot.PackedFloat32Array;

   function Get_Min_Height (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Float;

   function Get_Max_Height (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Float;

   procedure Update_Map_Data_From_Image
     (Self        : Godot.HeightMapShape3D.HeightMapShape3D;
      Image_Value : Godot.Image.Image'Class;
      Height_Min  : Float;
      Height_Max  : Float);

   --  Make Extended, an Ada type derived from HeightMapShape3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.HeightMapShape3D.HeightMapShape3D with private;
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

end Godot.HeightMapShape3D;
