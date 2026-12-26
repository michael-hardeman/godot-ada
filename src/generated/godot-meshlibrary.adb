--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Godot.NavigationMesh;
with Godot.RenderingServer;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.MeshLibrary is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MeshLibrary.MeshLibrary do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MeshLibrary'Class is
   begin
      return MeshLibrary'Class (Runtime.Construct_Object ("MeshLibrary", MeshLibrary'Tag, Counted => True));
   end Create;

   Create_Item_Bind : Runtime.Method_Cache;

   procedure Create_Item (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Create_Item_Bind, "MeshLibrary", "create_item", 1286410249, Godot.Handle (Self),
         [Id_Argument'Address], System.Null_Address);
   end Create_Item;

   Set_Item_Name_Bind : Runtime.Method_Cache;

   procedure Set_Item_Name
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer;
      Name : Godot.GString) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Item_Name_Bind, "MeshLibrary", "set_item_name", 501894301, Godot.Handle (Self),
         [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_Item_Name;

   Set_Item_Category_Bind : Runtime.Method_Cache;

   procedure Set_Item_Category
     (Self     : Godot.MeshLibrary.MeshLibrary;
      Id       : Integer;
      Category : Godot.StringName) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Item_Category_Bind, "MeshLibrary", "set_item_category", 3780747571, Godot.Handle (Self),
         [Id_Argument'Address, Category.Value.Native'Address], System.Null_Address);
   end Set_Item_Category;

   Set_Item_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Item_Mesh
     (Self       : Godot.MeshLibrary.MeshLibrary;
      Id         : Integer;
      Mesh_Value : Godot.Mesh.Mesh'Class) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
   begin
      Runtime.Call (Set_Item_Mesh_Bind, "MeshLibrary", "set_item_mesh", 969122797, Godot.Handle (Self),
         [Id_Argument'Address, Mesh_Value_Argument'Address], System.Null_Address);
   end Set_Item_Mesh;

   Set_Item_Mesh_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Item_Mesh_Transform
     (Self           : Godot.MeshLibrary.MeshLibrary;
      Id             : Integer;
      Mesh_Transform : Godot.Transform3D) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Mesh_Transform_Argument : aliased constant Godot.Transform3D := Mesh_Transform;
   begin
      Runtime.Call (Set_Item_Mesh_Transform_Bind, "MeshLibrary", "set_item_mesh_transform", 3616898986,
         Godot.Handle (Self), [Id_Argument'Address, Mesh_Transform_Argument'Address], System.Null_Address);
   end Set_Item_Mesh_Transform;

   Set_Item_Mesh_Cast_Shadow_Bind : Runtime.Method_Cache;

   procedure Set_Item_Mesh_Cast_Shadow
     (Self                   : Godot.MeshLibrary.MeshLibrary;
      Id                     : Integer;
      Shadow_Casting_Setting : Godot.RenderingServer.ShadowCastingSetting) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Shadow_Casting_Setting_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ShadowCastingSetting'Enum_Rep (Shadow_Casting_Setting);
   begin
      Runtime.Call (Set_Item_Mesh_Cast_Shadow_Bind, "MeshLibrary", "set_item_mesh_cast_shadow", 3923400443,
         Godot.Handle (Self), [Id_Argument'Address, Shadow_Casting_Setting_Argument'Address], System.Null_Address);
   end Set_Item_Mesh_Cast_Shadow;

   Set_Item_Navigation_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Item_Navigation_Mesh
     (Self            : Godot.MeshLibrary.MeshLibrary;
      Id              : Integer;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
   begin
      Runtime.Call (Set_Item_Navigation_Mesh_Bind, "MeshLibrary", "set_item_navigation_mesh", 3483353960,
         Godot.Handle (Self), [Id_Argument'Address, Navigation_Mesh_Argument'Address], System.Null_Address);
   end Set_Item_Navigation_Mesh;

   Set_Item_Navigation_Mesh_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Item_Navigation_Mesh_Transform
     (Self            : Godot.MeshLibrary.MeshLibrary;
      Id              : Integer;
      Navigation_Mesh : Godot.Transform3D) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Navigation_Mesh_Argument : aliased constant Godot.Transform3D := Navigation_Mesh;
   begin
      Runtime.Call (Set_Item_Navigation_Mesh_Transform_Bind, "MeshLibrary", "set_item_navigation_mesh_transform",
         3616898986, Godot.Handle (Self), [Id_Argument'Address, Navigation_Mesh_Argument'Address], System.Null_Address);
   end Set_Item_Navigation_Mesh_Transform;

   Set_Item_Navigation_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Item_Navigation_Layers
     (Self              : Godot.MeshLibrary.MeshLibrary;
      Id                : Integer;
      Navigation_Layers : Interfaces.Unsigned_32) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
   begin
      Runtime.Call (Set_Item_Navigation_Layers_Bind, "MeshLibrary", "set_item_navigation_layers", 3937882851,
         Godot.Handle (Self), [Id_Argument'Address, Navigation_Layers_Argument'Address], System.Null_Address);
   end Set_Item_Navigation_Layers;

   Set_Item_Shapes_Bind : Runtime.Method_Cache;

   procedure Set_Item_Shapes
     (Self   : Godot.MeshLibrary.MeshLibrary;
      Id     : Integer;
      Shapes : Godot.GArray) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Item_Shapes_Bind, "MeshLibrary", "set_item_shapes", 537221740, Godot.Handle (Self),
         [Id_Argument'Address, Shapes.Value.Native'Address], System.Null_Address);
   end Set_Item_Shapes;

   Set_Item_Preview_Bind : Runtime.Method_Cache;

   procedure Set_Item_Preview
     (Self    : Godot.MeshLibrary.MeshLibrary;
      Id      : Integer;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Item_Preview_Bind, "MeshLibrary", "set_item_preview", 666127730, Godot.Handle (Self),
         [Id_Argument'Address, Texture_Argument'Address], System.Null_Address);
   end Set_Item_Preview;

   Get_Item_Name_Bind : Runtime.Method_Cache;

   function Get_Item_Name (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Name_Bind, "MeshLibrary", "get_item_name", 844755477, Godot.Handle (Self),
         [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Name;

   Get_Item_Category_Bind : Runtime.Method_Cache;

   function Get_Item_Category (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.StringName is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Item_Category_Bind, "MeshLibrary", "get_item_category", 659327637, Godot.Handle (Self),
         [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Category;

   Get_Item_Mesh_Bind : Runtime.Method_Cache;

   function Get_Item_Mesh (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.Mesh.Mesh'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Mesh_Bind, "MeshLibrary", "get_item_mesh", 1576363275, Godot.Handle (Self),
         [Id_Argument'Address], Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Counted => True, Owned => True));
   end Get_Item_Mesh;

   Get_Item_Mesh_Transform_Bind : Runtime.Method_Cache;

   function Get_Item_Mesh_Transform (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.Transform3D is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Item_Mesh_Transform_Bind, "MeshLibrary", "get_item_mesh_transform", 1965739696,
         Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Mesh_Transform;

   Get_Item_Mesh_Cast_Shadow_Bind : Runtime.Method_Cache;

   function Get_Item_Mesh_Cast_Shadow
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.RenderingServer.ShadowCastingSetting is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Mesh_Cast_Shadow_Bind, "MeshLibrary", "get_item_mesh_cast_shadow", 1841766007,
         Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Godot.RenderingServer.ShadowCastingSetting'Enum_Val (Result);
   end Get_Item_Mesh_Cast_Shadow;

   Get_Item_Navigation_Mesh_Bind : Runtime.Method_Cache;

   function Get_Item_Navigation_Mesh
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.NavigationMesh.NavigationMesh'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Navigation_Mesh_Bind, "MeshLibrary", "get_item_navigation_mesh", 2729647406,
         Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Godot.NavigationMesh.NavigationMesh'Class (Runtime.Wrap (Result, Godot.NavigationMesh.NavigationMesh'Tag,
         Counted => True, Owned => True));
   end Get_Item_Navigation_Mesh;

   Get_Item_Navigation_Mesh_Transform_Bind : Runtime.Method_Cache;

   function Get_Item_Navigation_Mesh_Transform
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.Transform3D is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Item_Navigation_Mesh_Transform_Bind, "MeshLibrary", "get_item_navigation_mesh_transform",
         1965739696, Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Navigation_Mesh_Transform;

   Get_Item_Navigation_Layers_Bind : Runtime.Method_Cache;

   function Get_Item_Navigation_Layers
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Interfaces.Unsigned_32 is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Navigation_Layers_Bind, "MeshLibrary", "get_item_navigation_layers", 923996154,
         Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Item_Navigation_Layers;

   Get_Item_Shapes_Bind : Runtime.Method_Cache;

   function Get_Item_Shapes (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.GArray is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Item_Shapes_Bind, "MeshLibrary", "get_item_shapes", 663333327, Godot.Handle (Self),
         [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Shapes;

   Get_Item_Preview_Bind : Runtime.Method_Cache;

   function Get_Item_Preview
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.Texture2D.Texture2D'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Preview_Bind, "MeshLibrary", "get_item_preview", 3536238170, Godot.Handle (Self),
         [Id_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
   end Get_Item_Preview;

   Remove_Item_Bind : Runtime.Method_Cache;

   procedure Remove_Item (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Remove_Item_Bind, "MeshLibrary", "remove_item", 1286410249, Godot.Handle (Self),
         [Id_Argument'Address], System.Null_Address);
   end Remove_Item;

   Find_Item_By_Name_Bind : Runtime.Method_Cache;

   function Find_Item_By_Name (Self : Godot.MeshLibrary.MeshLibrary; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Item_By_Name_Bind, "MeshLibrary", "find_item_by_name", 1321353865, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Item_By_Name;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.MeshLibrary.MeshLibrary) is
   begin
      Runtime.Call (Clear_Bind, "MeshLibrary", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

   Get_Item_List_Bind : Runtime.Method_Cache;

   function Get_Item_List (Self : Godot.MeshLibrary.MeshLibrary) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Item_List_Bind, "MeshLibrary", "get_item_list", 1930428628, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Item_List;

   Get_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Item_Count (Self : Godot.MeshLibrary.MeshLibrary) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Count_Bind, "MeshLibrary", "get_item_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Item_Count;

   Get_Last_Unused_Item_Id_Bind : Runtime.Method_Cache;

   function Get_Last_Unused_Item_Id (Self : Godot.MeshLibrary.MeshLibrary) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Last_Unused_Item_Id_Bind, "MeshLibrary", "get_last_unused_item_id", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Last_Unused_Item_Id;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "MeshLibrary", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MeshLibrary", Godot.MeshLibrary.MeshLibrary'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MeshLibrary;
