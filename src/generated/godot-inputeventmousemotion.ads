--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.InputEventMouse;
with Godot.Properties;
with Godot.Signals;

package Godot.InputEventMouseMotion is

   --  Represents a mouse or a pen movement.
   --
   --  Stores information about a mouse or a pen motion. This includes relative position, absolute position, and
   --  velocity. See Node.Input.
   --  Note: By default, this event is only emitted once per frame rendered at most. If you need more precise
   --  input reporting, set Input.use_accumulated_input to false to make events emitted as often as possible. If
   --  you use InputEventMouseMotion to draw lines, consider using Geometry2D.Bresenham_Line as well to avoid
   --  visible gaps in lines if the user is moving the mouse quickly.
   --  Note: This event may be emitted even when the mouse hasn't moved, either by the operating system or by
   --  Godot itself. If you really need to know if the mouse has moved (e.g. to suppress displaying a tooltip),
   --  you should check that relative.is_zero_approx() is false.
   type InputEventMouseMotion is new Godot.InputEventMouse.InputEventMouse with null record;

   --  A new InputEventMouseMotion, like InputEventMouseMotion.new () in GDScript.
   function Create return InputEventMouseMotion'Class;

   --  Represents the angles of tilt of the pen. Positive X-coordinate value indicates a tilt to the right.
   --  Positive Y-coordinate value indicates a tilt toward the user. Ranges from -1.0 to 1.0 for both axes.
   procedure Set_Tilt (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Tilt : Godot.Vector2);

   --  Represents the angles of tilt of the pen. Positive X-coordinate value indicates a tilt to the right.
   --  Positive Y-coordinate value indicates a tilt toward the user. Ranges from -1.0 to 1.0 for both axes.
   function Get_Tilt (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   --  Represents the pressure the user puts on the pen. Ranges from 0.0 to 1.0.
   procedure Set_Pressure (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Pressure : Float);

   --  Represents the pressure the user puts on the pen. Ranges from 0.0 to 1.0.
   function Get_Pressure (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Float;

   --  Returns true when using the eraser end of a stylus pen.
   --  Note: This property is implemented on Linux, macOS and Windows.
   procedure Set_Pen_Inverted (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Pen_Inverted : Boolean);

   --  Returns true when using the eraser end of a stylus pen.
   --  Note: This property is implemented on Linux, macOS and Windows.
   function Get_Pen_Inverted (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Boolean;

   --  The mouse position relative to the previous position (position at the last frame).
   --  Note: Since InputEventMouseMotion may only be emitted when the mouse moves, it is not possible to reliably
   --  detect when the mouse has stopped moving by checking this property. A separate, short timer may be
   --  necessary.
   --  Note: relative is automatically scaled according to the content scale factor, which is defined by the
   --  project's stretch mode settings. This means mouse sensitivity will appear different depending on
   --  resolution when using relative in a script that handles mouse aiming with the Input.MOUSE_MODE_CAPTURED
   --  mouse mode. To avoid this, use screen_relative instead.
   procedure Set_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Relative : Godot.Vector2);

   --  The mouse position relative to the previous position (position at the last frame).
   --  Note: Since InputEventMouseMotion may only be emitted when the mouse moves, it is not possible to reliably
   --  detect when the mouse has stopped moving by checking this property. A separate, short timer may be
   --  necessary.
   --  Note: relative is automatically scaled according to the content scale factor, which is defined by the
   --  project's stretch mode settings. This means mouse sensitivity will appear different depending on
   --  resolution when using relative in a script that handles mouse aiming with the Input.MOUSE_MODE_CAPTURED
   --  mouse mode. To avoid this, use screen_relative instead.
   function Get_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   --  The unscaled mouse position relative to the previous position in the coordinate system of the screen
   --  (position at the last frame).
   --  Note: Since InputEventMouseMotion may only be emitted when the mouse moves, it is not possible to reliably
   --  detect when the mouse has stopped moving by checking this property. A separate, short timer may be
   --  necessary.
   --  Note: This coordinate is not scaled according to the content scale factor or calls to
   --  InputEvent.Xformed_By. This should be preferred over relative for mouse aiming when using the
   --  Input.MOUSE_MODE_CAPTURED mouse mode, regardless of the project's stretch mode.
   procedure Set_Screen_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Relative : Godot.Vector2);

   --  The unscaled mouse position relative to the previous position in the coordinate system of the screen
   --  (position at the last frame).
   --  Note: Since InputEventMouseMotion may only be emitted when the mouse moves, it is not possible to reliably
   --  detect when the mouse has stopped moving by checking this property. A separate, short timer may be
   --  necessary.
   --  Note: This coordinate is not scaled according to the content scale factor or calls to
   --  InputEvent.Xformed_By. This should be preferred over relative for mouse aiming when using the
   --  Input.MOUSE_MODE_CAPTURED mouse mode, regardless of the project's stretch mode.
   function Get_Screen_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   --  The mouse velocity in pixels per second.
   --  Note: velocity is automatically scaled according to the content scale factor, which is defined by the
   --  project's stretch mode settings. That means mouse sensitivity may appear different depending on
   --  resolution.
   --  Note: In Input.MOUSE_MODE_CAPTURED mode, velocity returns (0, 0) because the mouse cursor is hidden and
   --  locked. Use screen_relative for mouse aiming using the Input.MOUSE_MODE_CAPTURED mouse mode.
   procedure Set_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Velocity : Godot.Vector2);

   --  The mouse velocity in pixels per second.
   --  Note: velocity is automatically scaled according to the content scale factor, which is defined by the
   --  project's stretch mode settings. That means mouse sensitivity may appear different depending on
   --  resolution.
   --  Note: In Input.MOUSE_MODE_CAPTURED mode, velocity returns (0, 0) because the mouse cursor is hidden and
   --  locked. Use screen_relative for mouse aiming using the Input.MOUSE_MODE_CAPTURED mouse mode.
   function Get_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   --  The unscaled mouse velocity in pixels per second in screen coordinates. This velocity is not scaled
   --  according to the content scale factor or calls to InputEvent.Xformed_By.
   --  Note: In Input.MOUSE_MODE_CAPTURED mode, screen_velocity returns (0, 0) because the mouse cursor is hidden
   --  and locked. Use screen_relative for mouse aiming using the Input.MOUSE_MODE_CAPTURED mouse mode.
   procedure Set_Screen_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Velocity : Godot.Vector2);

   --  The unscaled mouse velocity in pixels per second in screen coordinates. This velocity is not scaled
   --  according to the content scale factor or calls to InputEvent.Xformed_By.
   --  Note: In Input.MOUSE_MODE_CAPTURED mode, screen_velocity returns (0, 0) because the mouse cursor is hidden
   --  and locked. Use screen_relative for mouse aiming using the Input.MOUSE_MODE_CAPTURED mouse mode.
   function Get_Screen_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   --  Make Extended, an Ada type derived from InputEventMouseMotion, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventMouseMotion.InputEventMouseMotion with private;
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
        (Extended, Name, "InputEventMouseMotion", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.InputEventMouseMotion;
