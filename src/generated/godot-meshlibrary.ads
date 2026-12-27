--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.Mesh;
limited with Godot.NavigationMesh;
limited with Godot.RenderingServer;
limited with Godot.Texture2D;

package Godot.MeshLibrary is

   --  Library of meshes.
   --
   --  A library of meshes. Contains a list of Mesh resources, each with a name and ID. Each item can also
   --  include collision and navigation shapes. This resource is used in GridMap.
   type MeshLibrary is new Godot.Resource.Resource with null record;

   --  A new MeshLibrary, like MeshLibrary.new () in GDScript.
   function Create return MeshLibrary'Class;

   --  Creates a new item in the library with the given ID.
   --  You can get an unused ID from Get_Last_Unused_Item_Id.
   procedure Create_Item (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer);

   --  Sets the item's name.
   --  This name is shown in the editor. It can also be used to look up the item later using Find_Item_By_Name.
   procedure Set_Item_Name
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer;
      Name : Godot.GString);

   --  Sets the Category for a specific item Id for organization in the GridMap editor. A category can include /
   --  as a delimiter to create subcategories.
   procedure Set_Item_Category
     (Self     : Godot.MeshLibrary.MeshLibrary;
      Id       : Integer;
      Category : Godot.StringName);

   --  Sets the item's mesh.
   procedure Set_Item_Mesh
     (Self       : Godot.MeshLibrary.MeshLibrary;
      Id         : Integer;
      Mesh_Value : Godot.Mesh.Mesh'Class);

   --  Sets the transform to apply to the item's mesh.
   procedure Set_Item_Mesh_Transform
     (Self           : Godot.MeshLibrary.MeshLibrary;
      Id             : Integer;
      Mesh_Transform : Godot.Transform3D);

   --  Sets the item's shadow casting mode to Shadow_Casting_Setting.
   procedure Set_Item_Mesh_Cast_Shadow
     (Self                   : Godot.MeshLibrary.MeshLibrary;
      Id                     : Integer;
      Shadow_Casting_Setting : Godot.RenderingServer.ShadowCastingSetting);

   --  Sets the item's navigation mesh.
   procedure Set_Item_Navigation_Mesh
     (Self            : Godot.MeshLibrary.MeshLibrary;
      Id              : Integer;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class);

   --  Sets the transform to apply to the item's navigation mesh.
   procedure Set_Item_Navigation_Mesh_Transform
     (Self            : Godot.MeshLibrary.MeshLibrary;
      Id              : Integer;
      Navigation_Mesh : Godot.Transform3D);

   --  Sets the item's navigation layers bitmask.
   procedure Set_Item_Navigation_Layers
     (Self              : Godot.MeshLibrary.MeshLibrary;
      Id                : Integer;
      Navigation_Layers : Interfaces.Unsigned_32);

   --  Sets an item's collision shapes.
   --  The array should consist of Shape3D objects, each followed by a Transform3D that will be applied to it.
   --  For shapes that should not have a transform, use Transform3D.IDENTITY.
   procedure Set_Item_Shapes
     (Self   : Godot.MeshLibrary.MeshLibrary;
      Id     : Integer;
      Shapes : Godot.GArray);

   --  Sets a texture to use as the item's preview icon in the editor.
   procedure Set_Item_Preview
     (Self    : Godot.MeshLibrary.MeshLibrary;
      Id      : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Returns the item's name.
   function Get_Item_Name (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.GString;

   --  Returns the category for a specific item Id. See also Set_Item_Category.
   function Get_Item_Category (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.StringName;

   --  Returns the item's mesh.
   function Get_Item_Mesh (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.Mesh.Mesh'Class;

   --  Returns the transform applied to the item's mesh.
   function Get_Item_Mesh_Transform (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.Transform3D;

   --  Returns the item's shadow casting mode.
   function Get_Item_Mesh_Cast_Shadow
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.RenderingServer.ShadowCastingSetting;

   --  Returns the item's navigation mesh.
   function Get_Item_Navigation_Mesh
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.NavigationMesh.NavigationMesh'Class;

   --  Returns the transform applied to the item's navigation mesh.
   function Get_Item_Navigation_Mesh_Transform
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.Transform3D;

   --  Returns the item's navigation layers bitmask.
   function Get_Item_Navigation_Layers
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Interfaces.Unsigned_32;

   --  Returns an item's collision shapes.
   --  The array consists of each Shape3D followed by its Transform3D.
   function Get_Item_Shapes (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer) return Godot.GArray;

   --  When running in the editor, returns a generated item preview (a 3D rendering in isometric perspective).
   --  When used in a running project, returns the manually-defined item preview which can be set using
   --  Set_Item_Preview. Returns an empty Texture2D if no preview was manually set in a running project.
   function Get_Item_Preview
     (Self : Godot.MeshLibrary.MeshLibrary;
      Id   : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Removes the item.
   procedure Remove_Item (Self : Godot.MeshLibrary.MeshLibrary; Id : Integer);

   --  Returns the first item with the given name, or -1 if no item is found.
   function Find_Item_By_Name (Self : Godot.MeshLibrary.MeshLibrary; Name : Godot.GString) return Integer;

   --  Clears the library.
   procedure Clear (Self : Godot.MeshLibrary.MeshLibrary);

   --  Returns the list of item IDs in use.
   function Get_Item_List (Self : Godot.MeshLibrary.MeshLibrary) return Godot.PackedInt32Array;

   --  Returns the number of items present in the library.
   function Get_Item_Count (Self : Godot.MeshLibrary.MeshLibrary) return Integer;

   --  Gets an unused ID for a new item.
   function Get_Last_Unused_Item_Id (Self : Godot.MeshLibrary.MeshLibrary) return Integer;

   --  Make Extended, an Ada type derived from MeshLibrary, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshLibrary.MeshLibrary with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "MeshLibrary", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MeshLibrary;
