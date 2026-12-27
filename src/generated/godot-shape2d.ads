--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.Shape2D is

   --  Abstract base class for 2D shapes used for physics collision.
   --
   --  Abstract base class for all 2D shapes, intended for use in physics.
   --  Performance: Primitive shapes, especially CircleShape2D, are fast to check collisions against.
   --  ConvexPolygonShape2D is slower, and ConcavePolygonShape2D is the slowest.
   type Shape2D is new Godot.Resource.Resource with null record;

   --  The shape's custom solver bias. Defines how much bodies react to enforce contact separation when this
   --  shape is involved.
   --  When set to 0, the default value from ProjectSettings.physics/2d/solver/default_contact_bias is used.
   procedure Set_Custom_Solver_Bias (Self : Godot.Shape2D.Shape2D; Bias : Float);

   --  The shape's custom solver bias. Defines how much bodies react to enforce contact separation when this
   --  shape is involved.
   --  When set to 0, the default value from ProjectSettings.physics/2d/solver/default_contact_bias is used.
   function Get_Custom_Solver_Bias (Self : Godot.Shape2D.Shape2D) return Float;

   --  Returns true if this shape is colliding with another.
   --  This method needs the transformation matrix for this shape (Local_Xform), the shape to check collisions
   --  with (With_Shape), and the transformation matrix of that shape (Shape_Xform).
   function Collide
     (Self        : Godot.Shape2D.Shape2D;
      Local_Xform : Godot.Transform2D;
      With_Shape  : Godot.Shape2D.Shape2D'Class;
      Shape_Xform : Godot.Transform2D) return Boolean;

   --  Returns whether this shape would collide with another, if a given movement was applied.
   --  This method needs the transformation matrix for this shape (Local_Xform), the movement to test on this
   --  shape (Local_Motion), the shape to check collisions with (With_Shape), the transformation matrix of that
   --  shape (Shape_Xform), and the movement to test onto the other object (Shape_Motion).
   function Collide_With_Motion
     (Self         : Godot.Shape2D.Shape2D;
      Local_Xform  : Godot.Transform2D;
      Local_Motion : Godot.Vector2;
      With_Shape   : Godot.Shape2D.Shape2D'Class;
      Shape_Xform  : Godot.Transform2D;
      Shape_Motion : Godot.Vector2) return Boolean;

   --  Returns a list of contact point pairs where this shape touches another.
   --  If there are no collisions, the returned list is empty. Otherwise, the returned list contains contact
   --  points arranged in pairs, with entries alternating between points on the boundary of this shape and points
   --  on the boundary of With_Shape.
   --  A collision pair A, B can be used to calculate the collision normal with (B - A).normalized(), and the
   --  collision depth with (B - A).length(). This information is typically used to separate shapes, particularly
   --  in collision solvers.
   --  This method needs the transformation matrix for this shape (Local_Xform), the shape to check collisions
   --  with (With_Shape), and the transformation matrix of that shape (Shape_Xform).
   function Collide_And_Get_Contacts
     (Self        : Godot.Shape2D.Shape2D;
      Local_Xform : Godot.Transform2D;
      With_Shape  : Godot.Shape2D.Shape2D'Class;
      Shape_Xform : Godot.Transform2D) return Godot.PackedVector2Array;

   --  Returns a list of contact point pairs where this shape would touch another, if a given movement was
   --  applied.
   --  If there would be no collisions, the returned list is empty. Otherwise, the returned list contains contact
   --  points arranged in pairs, with entries alternating between points on the boundary of this shape and points
   --  on the boundary of With_Shape.
   --  A collision pair A, B can be used to calculate the collision normal with (B - A).normalized(), and the
   --  collision depth with (B - A).length(). This information is typically used to separate shapes, particularly
   --  in collision solvers.
   --  This method needs the transformation matrix for this shape (Local_Xform), the movement to test on this
   --  shape (Local_Motion), the shape to check collisions with (With_Shape), the transformation matrix of that
   --  shape (Shape_Xform), and the movement to test onto the other object (Shape_Motion).
   function Collide_With_Motion_And_Get_Contacts
     (Self         : Godot.Shape2D.Shape2D;
      Local_Xform  : Godot.Transform2D;
      Local_Motion : Godot.Vector2;
      With_Shape   : Godot.Shape2D.Shape2D'Class;
      Shape_Xform  : Godot.Transform2D;
      Shape_Motion : Godot.Vector2) return Godot.PackedVector2Array;

   --  Draws a solid shape onto a CanvasItem with the RenderingServer API filled with the specified Color. The
   --  exact drawing method is specific for each shape and cannot be configured.
   procedure Draw
     (Self        : Godot.Shape2D.Shape2D;
      Canvas_Item : Godot.RID;
      Color_Value : Godot.Color);

   --  Returns a Rect2 representing the shapes boundary.
   function Get_Rect (Self : Godot.Shape2D.Shape2D) return Godot.Rect2;

   --  Make Extended, an Ada type derived from Shape2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Shape2D.Shape2D with private;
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
        (Extended, Name, "Shape2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Shape2D;
