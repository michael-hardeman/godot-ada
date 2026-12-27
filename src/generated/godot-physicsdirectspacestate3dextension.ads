--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PhysicsDirectSpaceState3D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
with System;

package Godot.PhysicsDirectSpaceState3DExtension is

   --  Provides virtual methods that can be overridden to create custom PhysicsDirectSpaceState3D
   --  implementations.
   --
   --  This class extends PhysicsDirectSpaceState3D by providing additional virtual methods that can be
   --  overridden. When these methods are overridden, they will be called instead of the internal methods of the
   --  physics server.
   --  Intended for use with GDExtension to create custom implementations of PhysicsDirectSpaceState3D.
   type PhysicsDirectSpaceState3DExtension is new Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D
     with null record;

   --  A new PhysicsDirectSpaceState3DExtension, like PhysicsDirectSpaceState3DExtension.new () in GDScript.
   function Create return PhysicsDirectSpaceState3DExtension'Class;

   function Is_Body_Excluded_From_Query
     (Self       : Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension;
      Body_Value : Godot.RID) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsDirectSpaceState3DExtension, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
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
      Intersect_Ray :
        access function
          (Self                : in out Extended;
           From                : Godot.Vector3;
           To                  : Godot.Vector3;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           Hit_From_Inside     : Boolean;
           Hit_Back_Faces      : Boolean;
           Pick_Ray            : Boolean;
           R_Result            : System.Address)
          return Boolean := null;
      Intersect_Point :
        access function
          (Self                : in out Extended;
           Position            : Godot.Vector3;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer)
          return Integer := null;
      Intersect_Shape :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Result_Count      : System.Address;
           Max_Results         : Integer)
          return Integer := null;
      Cast_Motion :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Closest_Safe      : System.Address;
           R_Closest_Unsafe    : System.Address;
           R_Info              : System.Address)
          return Boolean := null;
      Collide_Shape :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer;
           R_Result_Count      : System.Address)
          return Boolean := null;
      Rest_Info :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Rest_Info         : System.Address)
          return Boolean := null;
      Get_Closest_Point_To_Object_Volume :
        access function
          (Self   : in out Extended;
           Object : Godot.RID;
           Point  : Godot.Vector3)
          return Godot.Vector3 := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PhysicsDirectSpaceState3DExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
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

end Godot.PhysicsDirectSpaceState3DExtension;
