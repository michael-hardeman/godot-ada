--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DJiggle is

   --  A modification that jiggles Bone2D nodes as they move towards a target.
   --
   --  This modification moves a series of bones, typically called a bone chain, towards a target. What makes
   --  this modification special is that it calculates the velocity and acceleration for each bone in the bone
   --  chain, and runs a very light physics-like calculation using the inputted values. This allows the bones to
   --  overshoot the target and "jiggle" around. It can be configured to act more like a spring, or sway around
   --  like cloth might.
   --  This modification is useful for adding additional motion to things like hair, the edges of clothing, and
   --  more. It has several settings to that allow control over how the joint moves when the target moves.
   --  Note: The Jiggle modifier has jiggle_joints, which are the data objects that hold the data for each joint
   --  in the Jiggle chain. This is different from than Bone2D nodes! Jiggle joints hold the data needed for each
   --  Bone2D in the bone chain used by the Jiggle modification.
   type SkeletonModification2DJiggle is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DJiggle, like SkeletonModification2DJiggle.new () in GDScript.
   function Create return SkeletonModification2DJiggle'Class;

   --  The NodePath to the node that is the target for the Jiggle modification. This node is what the Jiggle
   --  chain will attempt to rotate the bone chain to.
   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Target_Nodepath : Godot.NodePath);

   --  The NodePath to the node that is the target for the Jiggle modification. This node is what the Jiggle
   --  chain will attempt to rotate the bone chain to.
   function Get_Target_Node
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Godot.NodePath;

   --  The amount of Jiggle joints in the Jiggle modification.
   procedure Set_Jiggle_Data_Chain_Length
     (Self   : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Length : Integer);

   --  The amount of Jiggle joints in the Jiggle modification.
   function Get_Jiggle_Data_Chain_Length
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Integer;

   --  The default amount of stiffness assigned to the Jiggle joints, if they are not overridden. Higher values
   --  act more like springs, quickly moving into the correct position.
   procedure Set_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Stiffness : Float);

   --  The default amount of stiffness assigned to the Jiggle joints, if they are not overridden. Higher values
   --  act more like springs, quickly moving into the correct position.
   function Get_Stiffness (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float;

   --  The default amount of mass assigned to the Jiggle joints, if they are not overridden. Higher values lead
   --  to faster movements and more overshooting.
   procedure Set_Mass (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle; Mass : Float);

   --  The default amount of mass assigned to the Jiggle joints, if they are not overridden. Higher values lead
   --  to faster movements and more overshooting.
   function Get_Mass (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float;

   --  The default amount of damping applied to the Jiggle joints, if they are not overridden. Higher values lead
   --  to more of the calculated velocity being applied.
   procedure Set_Damping (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle; Damping : Float);

   --  The default amount of damping applied to the Jiggle joints, if they are not overridden. Higher values lead
   --  to more of the calculated velocity being applied.
   function Get_Damping (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float;

   --  Whether the gravity vector, gravity, should be applied to the Jiggle joints, assuming they are not
   --  overriding the default settings.
   procedure Set_Use_Gravity
     (Self        : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Use_Gravity : Boolean);

   --  Whether the gravity vector, gravity, should be applied to the Jiggle joints, assuming they are not
   --  overriding the default settings.
   function Get_Use_Gravity (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Boolean;

   --  The default amount of gravity applied to the Jiggle joints, if they are not overridden.
   procedure Set_Gravity
     (Self    : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Gravity : Godot.Vector2);

   --  The default amount of gravity applied to the Jiggle joints, if they are not overridden.
   function Get_Gravity (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Godot.Vector2;

   --  If true, the Jiggle modifier will take colliders into account, keeping them from entering into these
   --  collision objects.
   procedure Set_Use_Colliders
     (Self          : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Use_Colliders : Boolean);

   --  Returns whether the jiggle modifier is taking physics colliders into account when solving.
   function Get_Use_Colliders (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Boolean;

   --  Sets the collision mask that the Jiggle modifier will use when reacting to colliders, if the Jiggle
   --  modifier is set to take colliders into account.
   procedure Set_Collision_Mask
     (Self           : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Collision_Mask : Integer);

   --  Returns the collision mask used by the Jiggle modifier when collisions are enabled.
   function Get_Collision_Mask
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Integer;

   --  Resets the internal jiggle simulation state to the current bone positions, clearing velocity,
   --  acceleration, and accumulated forces.
   procedure Reset (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle);

   --  Sets the Bone2D node assigned to the Jiggle joint at Joint_Idx.
   procedure Set_Jiggle_Joint_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx    : Integer;
      Bone_2d_Node : Godot.NodePath);

   --  Returns the Bone2D node assigned to the Jiggle joint at Joint_Idx.
   function Get_Jiggle_Joint_Bone_2d_Node
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Godot.NodePath;

   --  Sets the bone index, Bone_Idx, of the Jiggle joint at Joint_Idx. When possible, this will also update the
   --  bone2d_node of the Jiggle joint based on data provided by the linked skeleton.
   procedure Set_Jiggle_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Bone_Idx  : Integer);

   --  Returns the index of the Bone2D node assigned to the Jiggle joint at Joint_Idx.
   function Get_Jiggle_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Integer;

   --  Sets whether the Jiggle joint at Joint_Idx should override the default Jiggle joint settings. Setting this
   --  to true will make the joint use its own settings rather than the default ones attached to the
   --  modification.
   procedure Set_Jiggle_Joint_Override
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Override  : Boolean);

   --  Returns a boolean that indicates whether the joint at Joint_Idx is overriding the default Jiggle joint
   --  data defined in the modification.
   function Get_Jiggle_Joint_Override
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Boolean;

   --  Sets the of stiffness of the Jiggle joint at Joint_Idx.
   procedure Set_Jiggle_Joint_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Stiffness : Float);

   --  Returns the stiffness of the Jiggle joint at Joint_Idx.
   function Get_Jiggle_Joint_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float;

   --  Sets the of mass of the Jiggle joint at Joint_Idx.
   procedure Set_Jiggle_Joint_Mass
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Mass      : Float);

   --  Returns the amount of mass of the jiggle joint at Joint_Idx.
   function Get_Jiggle_Joint_Mass
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float;

   --  Sets the amount of damping of the Jiggle joint at Joint_Idx.
   procedure Set_Jiggle_Joint_Damping
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Damping   : Float);

   --  Returns the amount of damping of the Jiggle joint at Joint_Idx.
   function Get_Jiggle_Joint_Damping
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float;

   --  Sets whether the Jiggle joint at Joint_Idx should use gravity.
   procedure Set_Jiggle_Joint_Use_Gravity
     (Self        : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx   : Integer;
      Use_Gravity : Boolean);

   --  Returns a boolean that indicates whether the joint at Joint_Idx is using gravity or not.
   function Get_Jiggle_Joint_Use_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Boolean;

   --  Sets the gravity vector of the Jiggle joint at Joint_Idx.
   procedure Set_Jiggle_Joint_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Gravity   : Godot.Vector2);

   --  Returns a Vector2 representing the amount of gravity the Jiggle joint at Joint_Idx is influenced by.
   function Get_Jiggle_Joint_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Godot.Vector2;

   --  Make Extended, an Ada type derived from SkeletonModification2DJiggle, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle with private;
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
        (Extended, Name, "SkeletonModification2DJiggle", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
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

end Godot.SkeletonModification2DJiggle;
