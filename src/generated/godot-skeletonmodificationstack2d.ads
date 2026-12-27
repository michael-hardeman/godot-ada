--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Skeleton2D;
limited with Godot.SkeletonModification2D;

package Godot.SkeletonModificationStack2D is

   --  A resource that holds a stack of SkeletonModification2Ds.
   --
   --  This resource is used by the Skeleton and holds a stack of SkeletonModification2Ds.
   --  This controls the order of the modifications and how they are applied. Modification order is especially
   --  important for full-body IK setups, as you need to execute the modifications in the correct order to get
   --  the desired results. For example, you want to execute a modification on the spine before the arms on a
   --  humanoid skeleton.
   --  This resource also controls how strongly all of the modifications are applied to the Skeleton2D.
   type SkeletonModificationStack2D is new Godot.Resource.Resource with null record;

   --  A new SkeletonModificationStack2D, like SkeletonModificationStack2D.new () in GDScript.
   function Create return SkeletonModificationStack2D'Class;

   --  Sets up the modification stack so it can execute. This function should be called by Skeleton2D and
   --  shouldn't be manually called unless you know what you are doing.
   procedure Setup (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D);

   --  Executes all of the SkeletonModification2Ds in the stack that use the same execution mode as the passed-in
   --  Execution_Mode, starting from index 0 to modification_count.
   --  Note: The order of the modifications can matter depending on the modifications. For example, modifications
   --  on a spine should operate before modifications on the arms in order to get proper results.
   procedure Execute
     (Self           : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Delta_Value    : Float;
      Execution_Mode : Integer);

   --  Enables all SkeletonModification2Ds in the stack.
   procedure Enable_All_Modifications
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Enabled : Boolean);

   --  Returns the SkeletonModification2D at the passed-in index, Mod_Idx.
   function Get_Modification
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx : Integer) return Godot.SkeletonModification2D.SkeletonModification2D'Class;

   --  Adds the passed-in SkeletonModification2D to the stack.
   procedure Add_Modification
     (Self         : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Modification : Godot.SkeletonModification2D.SkeletonModification2D'Class);

   --  Deletes the SkeletonModification2D at the index position Mod_Idx, if it exists.
   procedure Delete_Modification
     (Self    : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx : Integer);

   --  Sets the modification at Mod_Idx to the passed-in modification, Modification.
   procedure Set_Modification
     (Self         : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Mod_Idx      : Integer;
      Modification : Godot.SkeletonModification2D.SkeletonModification2D'Class);

   --  The number of modifications in the stack.
   procedure Set_Modification_Count
     (Self  : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D;
      Count : Integer);

   --  The number of modifications in the stack.
   function Get_Modification_Count
     (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Integer;

   --  Returns a boolean that indicates whether the modification stack is setup and can execute.
   function Get_Is_Setup (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Boolean;

   --  If true, the modifications in the stack will be called. This is handled automatically through the
   --  Skeleton2D node.
   procedure Set_Enabled (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D; Enabled : Boolean);

   --  If true, the modifications in the stack will be called. This is handled automatically through the
   --  Skeleton2D node.
   function Get_Enabled (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Boolean;

   --  The interpolation strength of the modifications in stack. A value of 0 will make it where the
   --  modifications are not applied, a strength of 0.5 will be half applied, and a strength of 1 will allow the
   --  modifications to be fully applied and override the Skeleton2D Bone2D poses.
   procedure Set_Strength (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D; Strength : Float);

   --  The interpolation strength of the modifications in stack. A value of 0 will make it where the
   --  modifications are not applied, a strength of 0.5 will be half applied, and a strength of 1 will allow the
   --  modifications to be fully applied and override the Skeleton2D Bone2D poses.
   function Get_Strength (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Float;

   --  Returns the Skeleton2D node that the SkeletonModificationStack2D is bound to.
   function Get_Skeleton
     (Self : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D) return Godot.Skeleton2D.Skeleton2D'Class;

   --  Make Extended, an Ada type derived from SkeletonModificationStack2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModificationStack2D.SkeletonModificationStack2D with private;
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
        (Extended, Name, "SkeletonModificationStack2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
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

end Godot.SkeletonModificationStack2D;
