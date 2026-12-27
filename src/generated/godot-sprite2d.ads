--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Sprite2D is

   --  General-purpose sprite node.
   --
   --  A node that displays a 2D texture. The texture displayed can be a region from a larger atlas texture, or a
   --  frame from a sprite sheet animation.
   type Sprite2D is new Godot.Node2D.Node2D with null record;

   --  A new Sprite2D, like Sprite2D.new () in GDScript.
   function Create return Sprite2D'Class;

   --  Texture2D object to draw.
   procedure Set_Texture (Self : Godot.Sprite2D.Sprite2D; Texture : Godot.Texture2D.Texture2D'Class);

   --  Texture2D object to draw.
   function Get_Texture (Self : Godot.Sprite2D.Sprite2D) return Godot.Texture2D.Texture2D'Class;

   --  If true, texture is centered.
   --  Note: For games with a pixel art aesthetic, textures may appear deformed when centered. This is caused by
   --  their position being between pixels. To prevent this, set this property to false, or consider enabling
   --  ProjectSettings.rendering/2d/snap/snap_2d_vertices_to_pixel and
   --  ProjectSettings.rendering/2d/snap/snap_2d_transforms_to_pixel.
   procedure Set_Centered (Self : Godot.Sprite2D.Sprite2D; Centered : Boolean);

   --  If true, texture is centered.
   --  Note: For games with a pixel art aesthetic, textures may appear deformed when centered. This is caused by
   --  their position being between pixels. To prevent this, set this property to false, or consider enabling
   --  ProjectSettings.rendering/2d/snap/snap_2d_vertices_to_pixel and
   --  ProjectSettings.rendering/2d/snap/snap_2d_transforms_to_pixel.
   function Is_Centered (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   --  The texture's drawing offset.
   --  Note: When you increase offset.y in Sprite2D, the sprite moves downward on screen (i.e., +Y is down).
   procedure Set_Offset (Self : Godot.Sprite2D.Sprite2D; Offset : Godot.Vector2);

   --  The texture's drawing offset.
   --  Note: When you increase offset.y in Sprite2D, the sprite moves downward on screen (i.e., +Y is down).
   function Get_Offset (Self : Godot.Sprite2D.Sprite2D) return Godot.Vector2;

   --  If true, texture is flipped horizontally.
   procedure Set_Flip_H (Self : Godot.Sprite2D.Sprite2D; Flip_H : Boolean);

   --  If true, texture is flipped horizontally.
   function Is_Flipped_H (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   --  If true, texture is flipped vertically.
   procedure Set_Flip_V (Self : Godot.Sprite2D.Sprite2D; Flip_V : Boolean);

   --  If true, texture is flipped vertically.
   function Is_Flipped_V (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   --  If true, texture is cut from a larger atlas texture. See region_rect.
   --  Note: When using a custom Shader on a Sprite2D, the UV shader built-in will refer to the entire texture
   --  space. Use the REGION_RECT built-in to get the currently visible region defined in region_rect instead.
   --  See CanvasItem shaders ($DOCS_URL/tutorials/shaders/shader_reference/canvas_item_shader.html) for details.
   procedure Set_Region_Enabled (Self : Godot.Sprite2D.Sprite2D; Enabled : Boolean);

   --  If true, texture is cut from a larger atlas texture. See region_rect.
   --  Note: When using a custom Shader on a Sprite2D, the UV shader built-in will refer to the entire texture
   --  space. Use the REGION_RECT built-in to get the currently visible region defined in region_rect instead.
   --  See CanvasItem shaders ($DOCS_URL/tutorials/shaders/shader_reference/canvas_item_shader.html) for details.
   function Is_Region_Enabled (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   --  Returns true if the pixel at the given position is opaque, false otherwise. Also returns false if the
   --  given position is out of bounds or this sprite's texture is null. Pos is in local coordinates.
   function Is_Pixel_Opaque (Self : Godot.Sprite2D.Sprite2D; Pos : Godot.Vector2) return Boolean;

   --  The region of the atlas texture to display. region_enabled must be true.
   procedure Set_Region_Rect (Self : Godot.Sprite2D.Sprite2D; Rect : Godot.Rect2);

   --  The region of the atlas texture to display. region_enabled must be true.
   function Get_Region_Rect (Self : Godot.Sprite2D.Sprite2D) return Godot.Rect2;

   --  If true, the area outside of the region_rect is clipped to avoid bleeding of the surrounding texture
   --  pixels. region_enabled must be true.
   procedure Set_Region_Filter_Clip_Enabled (Self : Godot.Sprite2D.Sprite2D; Enabled : Boolean);

   --  If true, the area outside of the region_rect is clipped to avoid bleeding of the surrounding texture
   --  pixels. region_enabled must be true.
   function Is_Region_Filter_Clip_Enabled (Self : Godot.Sprite2D.Sprite2D) return Boolean;

   --  Current frame to display from sprite sheet. hframes or vframes must be greater than 1. This property is
   --  automatically adjusted when hframes or vframes are changed to keep pointing to the same visual frame (same
   --  column and row). If that's impossible, this value is reset to 0.
   procedure Set_Frame (Self : Godot.Sprite2D.Sprite2D; Frame : Integer);

   --  Current frame to display from sprite sheet. hframes or vframes must be greater than 1. This property is
   --  automatically adjusted when hframes or vframes are changed to keep pointing to the same visual frame (same
   --  column and row). If that's impossible, this value is reset to 0.
   function Get_Frame (Self : Godot.Sprite2D.Sprite2D) return Integer;

   --  Coordinates of the frame to display from sprite sheet. This is as an alias for the frame property. hframes
   --  or vframes must be greater than 1.
   procedure Set_Frame_Coords (Self : Godot.Sprite2D.Sprite2D; Coords : Godot.Vector2i);

   --  Coordinates of the frame to display from sprite sheet. This is as an alias for the frame property. hframes
   --  or vframes must be greater than 1.
   function Get_Frame_Coords (Self : Godot.Sprite2D.Sprite2D) return Godot.Vector2i;

   --  The number of rows in the sprite sheet. When this property is changed, frame is adjusted so that the same
   --  visual frame is maintained (same row and column). If that's impossible, frame is reset to 0.
   procedure Set_Vframes (Self : Godot.Sprite2D.Sprite2D; Vframes : Integer);

   --  The number of rows in the sprite sheet. When this property is changed, frame is adjusted so that the same
   --  visual frame is maintained (same row and column). If that's impossible, frame is reset to 0.
   function Get_Vframes (Self : Godot.Sprite2D.Sprite2D) return Integer;

   --  The number of columns in the sprite sheet. When this property is changed, frame is adjusted so that the
   --  same visual frame is maintained (same row and column). If that's impossible, frame is reset to 0.
   procedure Set_Hframes (Self : Godot.Sprite2D.Sprite2D; Hframes : Integer);

   --  The number of columns in the sprite sheet. When this property is changed, frame is adjusted so that the
   --  same visual frame is maintained (same row and column). If that's impossible, frame is reset to 0.
   function Get_Hframes (Self : Godot.Sprite2D.Sprite2D) return Integer;

   --  Returns a Rect2 representing the Sprite2D's boundary in local coordinates.
   --  Example: Detect if the Sprite2D was clicked:
   --
   --    func _input(event):
   --        if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
   --            if get_rect().has_point(to_local(event.position)):
   --                print("A click!")
   function Get_Rect (Self : Godot.Sprite2D.Sprite2D) return Godot.Rect2;

   --  Make Extended, an Ada type derived from Sprite2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Sprite2D.Sprite2D with private;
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
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
        access procedure
          (Self : in out Extended) := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Sprite2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Sprite2D;
