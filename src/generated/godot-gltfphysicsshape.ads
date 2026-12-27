--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.CollisionShape3D;
limited with Godot.ImporterMesh;
limited with Godot.Shape3D;

package Godot.GLTFPhysicsShape is

   --  Represents a glTF physics shape.
   --
   --  Represents a physics shape as defined by the OMI_physics_shape or OMI_collider glTF extensions. This class
   --  is an intermediary between the glTF data and Godot's nodes, and it's abstracted in a way that allows
   --  adding support for different glTF physics extensions in the future.
   type GLTFPhysicsShape is new Godot.Resource.Resource with null record;

   --  A new GLTFPhysicsShape, like GLTFPhysicsShape.new () in GDScript.
   function Create return GLTFPhysicsShape'Class;

   --  Creates a new GLTFPhysicsShape instance from the given Godot CollisionShape3D node.
   function From_Node
     (Shape_Node : Godot.CollisionShape3D.CollisionShape3D'Class)
     return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   --  Converts this GLTFPhysicsShape instance into a Godot CollisionShape3D node.
   function To_Node
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.CollisionShape3D.CollisionShape3D'Class;

   --  Creates a new GLTFPhysicsShape instance from the given Godot Shape3D resource.
   function From_Resource
     (Shape_Resource : Godot.Shape3D.Shape3D'Class) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   --  Converts this GLTFPhysicsShape instance into a Godot Shape3D resource.
   function To_Resource
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.Shape3D.Shape3D'Class;

   --  Creates a new GLTFPhysicsShape instance by parsing the given Dictionary.
   function From_Dictionary
     (Dictionary_Value : Godot.Dictionary) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   --  Serializes this GLTFPhysicsShape instance into a Dictionary in the format defined by OMI_physics_shape.
   function To_Dictionary (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Dictionary;

   --  The type of shape this shape represents. Valid values are "box", "capsule", "cylinder", "sphere",
   --  "convex", and "trimesh".
   function Get_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.GString;

   --  The type of shape this shape represents. Valid values are "box", "capsule", "cylinder", "sphere",
   --  "convex", and "trimesh".
   procedure Set_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Shape_Type : Godot.GString);

   --  The size of the shape, in meters. This is only used when the shape type is "box", and it represents the
   --  "diameter" of the box. This value should not be negative.
   function Get_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Vector3;

   --  The size of the shape, in meters. This is only used when the shape type is "box", and it represents the
   --  "diameter" of the box. This value should not be negative.
   procedure Set_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Size : Godot.Vector3);

   --  The radius of the shape, in meters. This is only used when the shape type is "capsule", "cylinder", or
   --  "sphere". This value should not be negative.
   function Get_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float;

   --  The radius of the shape, in meters. This is only used when the shape type is "capsule", "cylinder", or
   --  "sphere". This value should not be negative.
   procedure Set_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Radius : Float);

   --  The height of the shape, in meters. This is only used when the shape type is "capsule" or "cylinder". This
   --  value should not be negative, and for "capsule" it should be at least twice the radius.
   function Get_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float;

   --  The height of the shape, in meters. This is only used when the shape type is "capsule" or "cylinder". This
   --  value should not be negative, and for "capsule" it should be at least twice the radius.
   procedure Set_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Height : Float);

   --  If true, indicates that this shape is a trigger. For Godot, this means that the shape should be a child of
   --  an Area3D node.
   --  This is the only variable not used in the To_Node method, it's intended to be used alongside when deciding
   --  where to add the generated node as a child.
   function Get_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Boolean;

   --  If true, indicates that this shape is a trigger. For Godot, this means that the shape should be a child of
   --  an Area3D node.
   --  This is the only variable not used in the To_Node method, it's intended to be used alongside when deciding
   --  where to add the generated node as a child.
   procedure Set_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Is_Trigger : Boolean);

   --  The index of the shape's mesh in the glTF file. This is only used when the shape type is "convex" (convex
   --  hull) or "trimesh" (concave trimesh).
   function Get_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Integer;

   --  The index of the shape's mesh in the glTF file. This is only used when the shape type is "convex" (convex
   --  hull) or "trimesh" (concave trimesh).
   procedure Set_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Mesh_Index : Integer);

   --  The ImporterMesh resource of the shape. This is only used when the shape type is "convex" (convex hull) or
   --  "trimesh" (concave trimesh).
   function Get_Importer_Mesh
     (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.ImporterMesh.ImporterMesh'Class;

   --  The ImporterMesh resource of the shape. This is only used when the shape type is "convex" (convex hull) or
   --  "trimesh" (concave trimesh).
   procedure Set_Importer_Mesh
     (Self          : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Importer_Mesh : Godot.ImporterMesh.ImporterMesh'Class);

   --  Make Extended, an Ada type derived from GLTFPhysicsShape, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFPhysicsShape.GLTFPhysicsShape with private;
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
        (Extended, Name, "GLTFPhysicsShape", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GLTFPhysicsShape;
