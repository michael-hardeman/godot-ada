--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.Skin is

   type Skin is new Godot.Resource.Resource with null record;

   --  A new Skin, like Skin.new () in GDScript.
   function Create return Skin'Class;

   procedure Set_Bind_Count (Self : Godot.Skin.Skin; Bind_Count : Integer);

   function Get_Bind_Count (Self : Godot.Skin.Skin) return Integer;

   procedure Add_Bind
     (Self : Godot.Skin.Skin;
      Bone : Integer;
      Pose : Godot.Transform3D);

   procedure Add_Named_Bind
     (Self : Godot.Skin.Skin;
      Name : Godot.GString;
      Pose : Godot.Transform3D);

   procedure Set_Bind_Pose
     (Self       : Godot.Skin.Skin;
      Bind_Index : Integer;
      Pose       : Godot.Transform3D);

   function Get_Bind_Pose (Self : Godot.Skin.Skin; Bind_Index : Integer) return Godot.Transform3D;

   procedure Set_Bind_Name
     (Self       : Godot.Skin.Skin;
      Bind_Index : Integer;
      Name       : Godot.StringName);

   function Get_Bind_Name (Self : Godot.Skin.Skin; Bind_Index : Integer) return Godot.StringName;

   procedure Set_Bind_Bone
     (Self       : Godot.Skin.Skin;
      Bind_Index : Integer;
      Bone       : Integer);

   function Get_Bind_Bone (Self : Godot.Skin.Skin; Bind_Index : Integer) return Integer;

   procedure Clear_Binds (Self : Godot.Skin.Skin);

   --  Make Extended, an Ada type derived from Skin, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Skin.Skin with private;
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

end Godot.Skin;
