--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.GLTFState;

package Godot.GLTFNode is

   type GLTFNode is new Godot.Resource.Resource with null record;

   --  A new GLTFNode, like GLTFNode.new () in GDScript.
   function Create return GLTFNode'Class;

   function Get_Original_Name (Self : Godot.GLTFNode.GLTFNode) return Godot.GString;

   procedure Set_Original_Name (Self : Godot.GLTFNode.GLTFNode; Original_Name : Godot.GString);

   function Get_Parent (Self : Godot.GLTFNode.GLTFNode) return Integer;

   procedure Set_Parent (Self : Godot.GLTFNode.GLTFNode; Parent : Integer);

   function Get_Height (Self : Godot.GLTFNode.GLTFNode) return Integer;

   procedure Set_Height (Self : Godot.GLTFNode.GLTFNode; Height : Integer);

   function Get_Xform (Self : Godot.GLTFNode.GLTFNode) return Godot.Transform3D;

   procedure Set_Xform (Self : Godot.GLTFNode.GLTFNode; Xform : Godot.Transform3D);

   function Get_Mesh (Self : Godot.GLTFNode.GLTFNode) return Integer;

   procedure Set_Mesh (Self : Godot.GLTFNode.GLTFNode; Mesh : Integer);

   function Get_Camera (Self : Godot.GLTFNode.GLTFNode) return Integer;

   procedure Set_Camera (Self : Godot.GLTFNode.GLTFNode; Camera : Integer);

   function Get_Skin (Self : Godot.GLTFNode.GLTFNode) return Integer;

   procedure Set_Skin (Self : Godot.GLTFNode.GLTFNode; Skin : Integer);

   function Get_Skeleton (Self : Godot.GLTFNode.GLTFNode) return Integer;

   procedure Set_Skeleton (Self : Godot.GLTFNode.GLTFNode; Skeleton : Integer);

   function Get_Position (Self : Godot.GLTFNode.GLTFNode) return Godot.Vector3;

   procedure Set_Position (Self : Godot.GLTFNode.GLTFNode; Position : Godot.Vector3);

   function Get_Rotation (Self : Godot.GLTFNode.GLTFNode) return Godot.Quaternion;

   procedure Set_Rotation (Self : Godot.GLTFNode.GLTFNode; Rotation : Godot.Quaternion);

   function Get_Scale (Self : Godot.GLTFNode.GLTFNode) return Godot.Vector3;

   procedure Set_Scale (Self : Godot.GLTFNode.GLTFNode; Scale : Godot.Vector3);

   function Get_Children (Self : Godot.GLTFNode.GLTFNode) return Godot.PackedInt32Array;

   procedure Set_Children (Self : Godot.GLTFNode.GLTFNode; Children : Godot.PackedInt32Array);

   procedure Append_Child_Index (Self : Godot.GLTFNode.GLTFNode; Child_Index : Integer);

   function Get_Light (Self : Godot.GLTFNode.GLTFNode) return Integer;

   procedure Set_Light (Self : Godot.GLTFNode.GLTFNode; Light : Integer);

   function Get_Visible (Self : Godot.GLTFNode.GLTFNode) return Boolean;

   procedure Set_Visible (Self : Godot.GLTFNode.GLTFNode; Visible : Boolean);

   function Get_Additional_Data
     (Self           : Godot.GLTFNode.GLTFNode;
      Extension_Name : Godot.StringName) return Godot.Variant;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFNode.GLTFNode;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant);

   function Get_Scene_Node_Path
     (Self             : Godot.GLTFNode.GLTFNode;
      Gltf_State       : Godot.GLTFState.GLTFState'Class;
      Handle_Skeletons : Boolean := True) return Godot.NodePath;

   --  Make Extended, an Ada type derived from GLTFNode, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFNode.GLTFNode with private;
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

end Godot.GLTFNode;
