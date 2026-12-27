--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.GLTFState;

package Godot.GLTFNode is

   --  glTF node class.
   --
   --  Represents a glTF node. glTF nodes may have names, transforms, children (other glTF nodes), and more
   --  specialized properties (represented by their own classes).
   --  glTF nodes generally exist inside of GLTFState which represents all data of a glTF file. Most of
   --  GLTFNode's properties are indices of other data in the glTF file. You can extend a glTF node with
   --  additional properties by using Get_Additional_Data and Set_Additional_Data.
   type GLTFNode is new Godot.Resource.Resource with null record;

   --  A new GLTFNode, like GLTFNode.new () in GDScript.
   function Create return GLTFNode'Class;

   --  The original name of the node.
   function Get_Original_Name (Self : Godot.GLTFNode.GLTFNode) return Godot.GString;

   --  The original name of the node.
   procedure Set_Original_Name (Self : Godot.GLTFNode.GLTFNode; Original_Name : Godot.GString);

   --  The index of the parent node in the GLTFState. If -1, this node is a root node.
   function Get_Parent (Self : Godot.GLTFNode.GLTFNode) return Integer;

   --  The index of the parent node in the GLTFState. If -1, this node is a root node.
   procedure Set_Parent (Self : Godot.GLTFNode.GLTFNode; Parent : Integer);

   --  How deep into the node hierarchy this node is. A root node will have a height of 0, its children will have
   --  a height of 1, and so on. If -1, the height has not been calculated.
   function Get_Height (Self : Godot.GLTFNode.GLTFNode) return Integer;

   --  How deep into the node hierarchy this node is. A root node will have a height of 0, its children will have
   --  a height of 1, and so on. If -1, the height has not been calculated.
   procedure Set_Height (Self : Godot.GLTFNode.GLTFNode; Height : Integer);

   --  The transform of the glTF node relative to its parent. This property is usually unused since the position,
   --  rotation, and scale properties are preferred.
   function Get_Xform (Self : Godot.GLTFNode.GLTFNode) return Godot.Transform3D;

   --  The transform of the glTF node relative to its parent. This property is usually unused since the position,
   --  rotation, and scale properties are preferred.
   procedure Set_Xform (Self : Godot.GLTFNode.GLTFNode; Xform : Godot.Transform3D);

   --  If this glTF node is a mesh, the index of the GLTFMesh in the GLTFState that describes the mesh's
   --  properties. If -1, this node is not a mesh.
   function Get_Mesh (Self : Godot.GLTFNode.GLTFNode) return Integer;

   --  If this glTF node is a mesh, the index of the GLTFMesh in the GLTFState that describes the mesh's
   --  properties. If -1, this node is not a mesh.
   procedure Set_Mesh (Self : Godot.GLTFNode.GLTFNode; Mesh : Integer);

   --  If this glTF node is a camera, the index of the GLTFCamera in the GLTFState that describes the camera's
   --  properties. If -1, this node is not a camera.
   function Get_Camera (Self : Godot.GLTFNode.GLTFNode) return Integer;

   --  If this glTF node is a camera, the index of the GLTFCamera in the GLTFState that describes the camera's
   --  properties. If -1, this node is not a camera.
   procedure Set_Camera (Self : Godot.GLTFNode.GLTFNode; Camera : Integer);

   --  If this glTF node has a skin, the index of the GLTFSkin in the GLTFState that describes the skin's
   --  properties. If -1, this node does not have a skin.
   function Get_Skin (Self : Godot.GLTFNode.GLTFNode) return Integer;

   --  If this glTF node has a skin, the index of the GLTFSkin in the GLTFState that describes the skin's
   --  properties. If -1, this node does not have a skin.
   procedure Set_Skin (Self : Godot.GLTFNode.GLTFNode; Skin : Integer);

   --  If this glTF node has a skeleton, the index of the GLTFSkeleton in the GLTFState that describes the
   --  skeleton's properties. If -1, this node does not have a skeleton.
   function Get_Skeleton (Self : Godot.GLTFNode.GLTFNode) return Integer;

   --  If this glTF node has a skeleton, the index of the GLTFSkeleton in the GLTFState that describes the
   --  skeleton's properties. If -1, this node does not have a skeleton.
   procedure Set_Skeleton (Self : Godot.GLTFNode.GLTFNode; Skeleton : Integer);

   --  The position of the glTF node relative to its parent.
   function Get_Position (Self : Godot.GLTFNode.GLTFNode) return Godot.Vector3;

   --  The position of the glTF node relative to its parent.
   procedure Set_Position (Self : Godot.GLTFNode.GLTFNode; Position : Godot.Vector3);

   --  The rotation of the glTF node relative to its parent.
   function Get_Rotation (Self : Godot.GLTFNode.GLTFNode) return Godot.Quaternion;

   --  The rotation of the glTF node relative to its parent.
   procedure Set_Rotation (Self : Godot.GLTFNode.GLTFNode; Rotation : Godot.Quaternion);

   --  The scale of the glTF node relative to its parent.
   function Get_Scale (Self : Godot.GLTFNode.GLTFNode) return Godot.Vector3;

   --  The scale of the glTF node relative to its parent.
   procedure Set_Scale (Self : Godot.GLTFNode.GLTFNode; Scale : Godot.Vector3);

   --  The indices of the child nodes in the GLTFState. If this glTF node has no children, this will be an empty
   --  array.
   function Get_Children (Self : Godot.GLTFNode.GLTFNode) return Godot.PackedInt32Array;

   --  The indices of the child nodes in the GLTFState. If this glTF node has no children, this will be an empty
   --  array.
   procedure Set_Children (Self : Godot.GLTFNode.GLTFNode; Children : Godot.PackedInt32Array);

   --  Appends the given child node index to the children array.
   procedure Append_Child_Index (Self : Godot.GLTFNode.GLTFNode; Child_Index : Integer);

   --  If this glTF node is a light, the index of the GLTFLight in the GLTFState that describes the light's
   --  properties. If -1, this node is not a light.
   function Get_Light (Self : Godot.GLTFNode.GLTFNode) return Integer;

   --  If this glTF node is a light, the index of the GLTFLight in the GLTFState that describes the light's
   --  properties. If -1, this node is not a light.
   procedure Set_Light (Self : Godot.GLTFNode.GLTFNode; Light : Integer);

   --  If true, the GLTF node is visible. If false, the GLTF node is not visible. This is converted to the
   --  Node3D.visible property in the Godot scene, and is exported to KHR_node_visibility when false.
   function Get_Visible (Self : Godot.GLTFNode.GLTFNode) return Boolean;

   --  If true, the GLTF node is visible. If false, the GLTF node is not visible. This is converted to the
   --  Node3D.visible property in the Godot scene, and is exported to KHR_node_visibility when false.
   procedure Set_Visible (Self : Godot.GLTFNode.GLTFNode; Visible : Boolean);

   --  Gets additional arbitrary data in this GLTFNode instance. This can be used to keep per-node state data in
   --  GLTFDocumentExtension classes, which is important because they are stateless.
   --  The argument should be the GLTFDocumentExtension name (does not have to match the extension name in the
   --  glTF file), and the return value can be anything you set. If nothing was set, the return value is null.
   function Get_Additional_Data
     (Self           : Godot.GLTFNode.GLTFNode;
      Extension_Name : Godot.StringName) return Godot.Variant;

   --  Sets additional arbitrary data in this GLTFNode instance. This can be used to keep per-node state data in
   --  GLTFDocumentExtension classes, which is important because they are stateless.
   --  The first argument should be the GLTFDocumentExtension name (does not have to match the extension name in
   --  the glTF file), and the second argument can be anything you want.
   procedure Set_Additional_Data
     (Self            : Godot.GLTFNode.GLTFNode;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant);

   --  Returns the NodePath that this GLTF node will have in the Godot scene tree after being imported. This is
   --  useful when importing glTF object model pointers with GLTFObjectModelProperty, for handling extensions
   --  such as KHR_animation_pointer or KHR_interactivity.
   --  If Handle_Skeletons is true, paths to skeleton bone glTF nodes will be resolved properly. For example, a
   --  path that would be ^"A/B/C/Bone1/Bone2/Bone3" if false will become ^"A/B/C/Skeleton3D:Bone3".
   function Get_Scene_Node_Path
     (Self             : Godot.GLTFNode.GLTFNode;
      Gltf_State       : Godot.GLTFState.GLTFState'Class;
      Handle_Skeletons : Boolean := True) return Godot.NodePath;

   --  Make Extended, an Ada type derived from GLTFNode, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFNode.GLTFNode with private;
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
        (Extended, Name, "GLTFNode", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GLTFNode;
