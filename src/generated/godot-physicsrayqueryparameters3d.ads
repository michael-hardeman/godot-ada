--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.PhysicsRayQueryParameters3D is

   --  Provides parameters for PhysicsDirectSpaceState3D.Intersect_Ray.
   --
   --  By changing various properties of this object, such as the ray position, you can configure the parameters
   --  for PhysicsDirectSpaceState3D.Intersect_Ray.
   --  Note: For optimal performance results, it is recommended to create this object in advance, store it, and
   --  reuse it for every subsequent query.
   type PhysicsRayQueryParameters3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsRayQueryParameters3D, like PhysicsRayQueryParameters3D.new () in GDScript.
   function Create return PhysicsRayQueryParameters3D'Class;

   --  Returns a new, pre-configured PhysicsRayQueryParameters3D object. Use it to quickly create query
   --  parameters using the most common options.
   --
   --    var query = PhysicsRayQueryParameters3D.create(position, position + Vector3(0, -10, 0))
   --    var collision = get_world_3d().direct_space_state.intersect_ray(query)
   --  Godot types: Exclude is Array[RID].
   function Create
     (From           : Godot.Vector3;
      To             : Godot.Vector3;
      Collision_Mask : Interfaces.Unsigned_32 := 4294967295;
      Exclude        : Godot.GArray := Godot.Empty)
     return Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class;

   --  The starting point of the ray being queried for, in global coordinates.
   procedure Set_From (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D; From : Godot.Vector3);

   --  The starting point of the ray being queried for, in global coordinates.
   function Get_From (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.Vector3;

   --  The ending point of the ray being queried for, in global coordinates.
   procedure Set_To (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D; To : Godot.Vector3);

   --  The ending point of the ray being queried for, in global coordinates.
   function Get_To (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.Vector3;

   --  The physics layers the query will detect (as a bitmask). By default, all collision layers are detected.
   --  See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Collision_Mask : Interfaces.Unsigned_32);

   --  The physics layers the query will detect (as a bitmask). By default, all collision layers are detected.
   --  See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Mask
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Interfaces.Unsigned_32;

   --  The list of object RIDs that will be excluded from collisions. Use CollisionObject3D.Get_Rid to get the
   --  RID associated with a CollisionObject3D-derived node.
   --  Note: The returned array is copied and any changes to it will not update the original property value. To
   --  update the value you need to modify the returned array, and then assign it to the property again.
   --  Godot types: Exclude is Array[RID].
   procedure Set_Exclude
     (Self    : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Exclude : Godot.GArray);

   --  The list of object RIDs that will be excluded from collisions. Use CollisionObject3D.Get_Rid to get the
   --  RID associated with a CollisionObject3D-derived node.
   --  Note: The returned array is copied and any changes to it will not update the original property value. To
   --  update the value you need to modify the returned array, and then assign it to the property again.
   --  Godot types: the result is Array[RID].
   function Get_Exclude (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.GArray;

   --  If true, the query will take PhysicsBody3Ds into account.
   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   --  If true, the query will take PhysicsBody3Ds into account.
   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   --  If true, the query will take Area3Ds into account.
   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   --  If true, the query will take Area3Ds into account.
   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   --  If true, the query will detect a hit when starting inside shapes. In this case the collision normal will
   --  be Vector3(0, 0, 0). Does not affect concave polygon shapes or heightmap shapes.
   procedure Set_Hit_From_Inside
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   --  If true, the query will detect a hit when starting inside shapes. In this case the collision normal will
   --  be Vector3(0, 0, 0). Does not affect concave polygon shapes or heightmap shapes.
   function Is_Hit_From_Inside_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   --  If true, the query will hit back faces with concave polygon shapes with back face enabled or heightmap
   --  shapes.
   procedure Set_Hit_Back_Faces
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean);

   --  If true, the query will hit back faces with concave polygon shapes with back face enabled or heightmap
   --  shapes.
   function Is_Hit_Back_Faces_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsRayQueryParameters3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PhysicsRayQueryParameters3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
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

end Godot.PhysicsRayQueryParameters3D;
