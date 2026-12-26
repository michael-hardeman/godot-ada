--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Skin;

package Godot.GLTFSkin is

   type GLTFSkin is new Godot.Resource.Resource with null record;

   --  A new GLTFSkin, like GLTFSkin.new () in GDScript.
   function Create return GLTFSkin'Class;

   function Get_Skin_Root (Self : Godot.GLTFSkin.GLTFSkin) return Integer;

   procedure Set_Skin_Root (Self : Godot.GLTFSkin.GLTFSkin; Skin_Root : Integer);

   function Get_Joints_Original (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array;

   procedure Set_Joints_Original (Self : Godot.GLTFSkin.GLTFSkin; Joints_Original : Godot.PackedInt32Array);

   function Get_Inverse_Binds (Self : Godot.GLTFSkin.GLTFSkin) return Godot.GArray;

   procedure Set_Inverse_Binds (Self : Godot.GLTFSkin.GLTFSkin; Inverse_Binds : Godot.GArray);

   function Get_Joints (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array;

   procedure Set_Joints (Self : Godot.GLTFSkin.GLTFSkin; Joints : Godot.PackedInt32Array);

   function Get_Non_Joints (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array;

   procedure Set_Non_Joints (Self : Godot.GLTFSkin.GLTFSkin; Non_Joints : Godot.PackedInt32Array);

   function Get_Roots (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array;

   procedure Set_Roots (Self : Godot.GLTFSkin.GLTFSkin; Roots : Godot.PackedInt32Array);

   function Get_Skeleton (Self : Godot.GLTFSkin.GLTFSkin) return Integer;

   procedure Set_Skeleton (Self : Godot.GLTFSkin.GLTFSkin; Skeleton : Integer);

   function Get_Joint_I_To_Bone_I (Self : Godot.GLTFSkin.GLTFSkin) return Godot.Dictionary;

   procedure Set_Joint_I_To_Bone_I (Self : Godot.GLTFSkin.GLTFSkin; Joint_I_To_Bone_I : Godot.Dictionary);

   function Get_Joint_I_To_Name (Self : Godot.GLTFSkin.GLTFSkin) return Godot.Dictionary;

   procedure Set_Joint_I_To_Name (Self : Godot.GLTFSkin.GLTFSkin; Joint_I_To_Name : Godot.Dictionary);

   function Get_Godot_Skin (Self : Godot.GLTFSkin.GLTFSkin) return Godot.Skin.Skin'Class;

   procedure Set_Godot_Skin (Self : Godot.GLTFSkin.GLTFSkin; Godot_Skin : Godot.Skin.Skin'Class);

   --  Make Extended, an Ada type derived from GLTFSkin, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFSkin.GLTFSkin with private;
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

end Godot.GLTFSkin;
