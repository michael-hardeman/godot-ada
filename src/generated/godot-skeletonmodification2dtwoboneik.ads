--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DTwoBoneIK is

   --  A modification that rotates two bones using the law of cosines to reach the target.
   --
   --  This SkeletonModification2D uses an algorithm typically called TwoBoneIK. This algorithm works by
   --  leveraging the law of cosines and the lengths of the bones to figure out what rotation the bones currently
   --  have, and what rotation they need to make a complete triangle, where the first bone, the second bone, and
   --  the target form the three vertices of the triangle. Because the algorithm works by making a triangle, it
   --  can only operate on two bones.
   --  TwoBoneIK is great for arms, legs, and really any joints that can be represented by just two bones that
   --  bend to reach a target. This solver is more lightweight than SkeletonModification2DFABRIK, but gives
   --  similar, natural looking results.
   type SkeletonModification2DTwoBoneIK is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DTwoBoneIK, like SkeletonModification2DTwoBoneIK.new () in GDScript.
   function Create return SkeletonModification2DTwoBoneIK'Class;

   --  The NodePath to the node that is the target for the TwoBoneIK modification. This node is what the
   --  modification will use when bending the Bone2D nodes.
   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Target_Nodepath : Godot.NodePath);

   --  The NodePath to the node that is the target for the TwoBoneIK modification. This node is what the
   --  modification will use when bending the Bone2D nodes.
   function Get_Target_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath;

   --  The minimum distance the target can be at. If the target is closer than this distance, the modification
   --  will solve as if it's at this minimum distance. When set to 0, the modification will solve without
   --  distance constraints.
   procedure Set_Target_Minimum_Distance
     (Self             : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Minimum_Distance : Float);

   --  The minimum distance the target can be at. If the target is closer than this distance, the modification
   --  will solve as if it's at this minimum distance. When set to 0, the modification will solve without
   --  distance constraints.
   function Get_Target_Minimum_Distance
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Float;

   --  The maximum distance the target can be at. If the target is farther than this distance, the modification
   --  will solve as if it's at this maximum distance. When set to 0, the modification will solve without
   --  distance constraints.
   procedure Set_Target_Maximum_Distance
     (Self             : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Maximum_Distance : Float);

   --  The maximum distance the target can be at. If the target is farther than this distance, the modification
   --  will solve as if it's at this maximum distance. When set to 0, the modification will solve without
   --  distance constraints.
   function Get_Target_Maximum_Distance
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Float;

   --  If true, the bones in the modification will bend outward as opposed to inwards when contracting. If false,
   --  the bones will bend inwards when contracting.
   procedure Set_Flip_Bend_Direction
     (Self           : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Flip_Direction : Boolean);

   --  If true, the bones in the modification will bend outward as opposed to inwards when contracting. If false,
   --  the bones will bend inwards when contracting.
   function Get_Flip_Bend_Direction
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Boolean;

   --  Sets the Bone2D node that is being used as the first bone in the TwoBoneIK modification.
   procedure Set_Joint_One_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_2d_Node : Godot.NodePath);

   --  Returns the Bone2D node that is being used as the first bone in the TwoBoneIK modification.
   function Get_Joint_One_Bone_2d_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath;

   --  Sets the index of the Bone2D node that is being used as the first bone in the TwoBoneIK modification.
   procedure Set_Joint_One_Bone_Idx
     (Self     : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_Idx : Integer);

   --  Returns the index of the Bone2D node that is being used as the first bone in the TwoBoneIK modification.
   function Get_Joint_One_Bone_Idx
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Integer;

   --  Sets the Bone2D node that is being used as the second bone in the TwoBoneIK modification.
   procedure Set_Joint_Two_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_2d_Node : Godot.NodePath);

   --  Returns the Bone2D node that is being used as the second bone in the TwoBoneIK modification.
   function Get_Joint_Two_Bone_2d_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath;

   --  Sets the index of the Bone2D node that is being used as the second bone in the TwoBoneIK modification.
   procedure Set_Joint_Two_Bone_Idx
     (Self     : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_Idx : Integer);

   --  Returns the index of the Bone2D node that is being used as the second bone in the TwoBoneIK modification.
   function Get_Joint_Two_Bone_Idx
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Integer;

   --  Make Extended, an Ada type derived from SkeletonModification2DTwoBoneIK, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK with private;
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
      --  Executes the given modification. This is where the modification performs whatever function it is
      --  designed to do. (Godot's _execute; in full: Godot.SkeletonModification2D.Extension)
      Execute :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the modification is setup. This is where the modification performs initialization.
      --  (Godot's _setup_modification; in full: Godot.SkeletonModification2D.Extension)
      Setup_Modification :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) := null;
      --  Used for drawing editor-only modification gizmos. This function will only be called in the Godot
      --  editor and can be overridden to draw custom gizmos. (Godot's _draw_editor_gizmo; in full:
      --  Godot.SkeletonModification2D.Extension)
      Draw_Editor_Gizmo :
        access procedure
          (Self : in out Extended) := null;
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
        (Extended, Name, "SkeletonModification2DTwoBoneIK", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
          Icon, Image,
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

end Godot.SkeletonModification2DTwoBoneIK;
