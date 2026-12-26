--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Interfaces;
limited with Godot.Mesh;
limited with Godot.NavigationMesh;
limited with Godot.RenderingServer;
limited with Godot.Texture2D;

package Godot.MeshLibrary is

   type MeshLibrary is new Godot.Resource.Resource with null record;

   --  A new MeshLibrary, like MeshLibrary.new () in GDScript.
   function Create return MeshLibrary'Class;

   procedure Create_Item (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer);

   procedure Set_Item_Name
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer;
      Name : Godot.GString);

   procedure Set_Item_Category
     (Self     : Godot.MeshLibrary.MeshLibrary;
      Id       : Integer;
      Category : Godot.StringName);

   procedure Set_Item_Mesh
     (Self       : Godot.MeshLibrary.MeshLibrary;
      Id         : Integer;
      Mesh_Value : Godot.Mesh.Mesh'Class);

   procedure Set_Item_Mesh_Transform
     (Self           : Godot.MeshLibrary.MeshLibrary;
      Id             : Integer;
      Mesh_Transform : Godot.Transform3D);

   procedure Set_Item_Mesh_Cast_Shadow
     (Self                   : Godot.MeshLibrary.MeshLibrary;
      Id                     : Integer;
      Shadow_Casting_Setting : Godot.RenderingServer.ShadowCastingSetting);

   procedure Set_Item_Navigation_Mesh
     (Self            : Godot.MeshLibrary.MeshLibrary;
      Id              : Integer;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class);

   procedure Set_Item_Navigation_Mesh_Transform
     (Self            : Godot.MeshLibrary.MeshLibrary;
      Id              : Integer;
      Navigation_Mesh : Godot.Transform3D);

   procedure Set_Item_Navigation_Layers
     (Self              : Godot.MeshLibrary.MeshLibrary;
      Id                : Integer;
      Navigation_Layers : Interfaces.Unsigned_32);

   procedure Set_Item_Shapes
     (Self   : Godot.MeshLibrary.MeshLibrary;
      Id     : Integer;
      Shapes : Godot.GArray);

   procedure Set_Item_Preview
     (Self    : Godot.MeshLibrary.MeshLibrary;
      Id      : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Item_Name (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.GString;

   function Get_Item_Category (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.StringName;

   function Get_Item_Mesh (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.Mesh.Mesh'Class;

   function Get_Item_Mesh_Transform (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.Transform3D;

   function Get_Item_Mesh_Cast_Shadow
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.RenderingServer.ShadowCastingSetting;

   function Get_Item_Navigation_Mesh
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.NavigationMesh.NavigationMesh'Class;

   function Get_Item_Navigation_Mesh_Transform
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.Transform3D;

   function Get_Item_Navigation_Layers
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Interfaces.Unsigned_32;

   function Get_Item_Shapes (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.GArray;

   function Get_Item_Preview
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Remove_Item (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer);

   function Find_Item_By_Name (Self : Godot.MeshLibrary.MeshLibrary; Name : Godot.GString) return Integer;

   procedure Clear (Self : Godot.MeshLibrary.MeshLibrary);

   function Get_Item_List (Self : Godot.MeshLibrary.MeshLibrary) return Godot.PackedInt32Array;

   function Get_Item_Count (Self : Godot.MeshLibrary.MeshLibrary) return Integer;

   function Get_Last_Unused_Item_Id (Self : Godot.MeshLibrary.MeshLibrary) return Integer;

   --  Make Extended, an Ada type derived from MeshLibrary, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshLibrary.MeshLibrary with private;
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

end Godot.MeshLibrary;
