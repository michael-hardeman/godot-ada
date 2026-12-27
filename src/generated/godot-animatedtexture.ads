--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.Texture2D;
limited with Godot.Image;

package Godot.AnimatedTexture is

   --  Proxy texture for simple frame-based animations.
   --
   --  AnimatedTexture is a resource format for frame-based animations, where multiple textures can be chained
   --  automatically with a predefined delay for each frame. Unlike AnimationPlayer or AnimatedSprite2D, it isn't
   --  a Node, but has the advantage of being usable anywhere a Texture2D resource can be used, e.g. in a
   --  TileSet.
   --  The playback of the animation is controlled by the speed_scale property, as well as each frame's duration
   --  (see Set_Frame_Duration). The animation loops, i.e. it will restart at frame 0 automatically after playing
   --  the last frame.
   --  AnimatedTexture currently requires all frame textures to have the same size, otherwise the bigger ones
   --  will be cropped to match the smallest one.
   --  Note: AnimatedTexture doesn't support using AtlasTextures. Each frame needs to be a separate Texture2D.
   --  Warning: The current implementation is not efficient for the modern renderers.
   type AnimatedTexture is new Godot.Texture2D.Texture2D with null record;

   --  The maximum number of frames supported by AnimatedTexture. If you need more frames in your animation, use
   --  AnimationPlayer or AnimatedSprite2D.
   MAX_FRAMES : constant := 256;

   --  A new AnimatedTexture, like AnimatedTexture.new () in GDScript.
   function Create return AnimatedTexture'Class;

   --  Number of frames to use in the animation. While you can create the frames independently with
   --  Set_Frame_Texture, you need to set this value for the animation to take new frames into account. The
   --  maximum number of frames is MAX_FRAMES.
   procedure Set_Frames (Self : Godot.AnimatedTexture.AnimatedTexture; Frames : Integer);

   --  Number of frames to use in the animation. While you can create the frames independently with
   --  Set_Frame_Texture, you need to set this value for the animation to take new frames into account. The
   --  maximum number of frames is MAX_FRAMES.
   function Get_Frames (Self : Godot.AnimatedTexture.AnimatedTexture) return Integer;

   --  Sets the currently visible frame of the texture. Setting this frame while playing resets the current frame
   --  time, so the newly selected frame plays for its whole configured frame duration.
   procedure Set_Current_Frame (Self : Godot.AnimatedTexture.AnimatedTexture; Frame : Integer);

   --  Sets the currently visible frame of the texture. Setting this frame while playing resets the current frame
   --  time, so the newly selected frame plays for its whole configured frame duration.
   function Get_Current_Frame (Self : Godot.AnimatedTexture.AnimatedTexture) return Integer;

   --  If true, the animation will pause where it currently is (i.e. at current_frame). The animation will
   --  continue from where it was paused when changing this property to false.
   procedure Set_Pause (Self : Godot.AnimatedTexture.AnimatedTexture; Pause : Boolean);

   --  If true, the animation will pause where it currently is (i.e. at current_frame). The animation will
   --  continue from where it was paused when changing this property to false.
   function Get_Pause (Self : Godot.AnimatedTexture.AnimatedTexture) return Boolean;

   --  If true, the animation will only play once and will not loop back to the first frame after reaching the
   --  end. Note that reaching the end will not set pause to true.
   procedure Set_One_Shot (Self : Godot.AnimatedTexture.AnimatedTexture; One_Shot : Boolean);

   --  If true, the animation will only play once and will not loop back to the first frame after reaching the
   --  end. Note that reaching the end will not set pause to true.
   function Get_One_Shot (Self : Godot.AnimatedTexture.AnimatedTexture) return Boolean;

   --  The animation speed is multiplied by this value. If set to a negative value, the animation is played in
   --  reverse.
   procedure Set_Speed_Scale (Self : Godot.AnimatedTexture.AnimatedTexture; Scale : Float);

   --  The animation speed is multiplied by this value. If set to a negative value, the animation is played in
   --  reverse.
   function Get_Speed_Scale (Self : Godot.AnimatedTexture.AnimatedTexture) return Float;

   --  Assigns a Texture2D to the given frame. Frame IDs start at 0, so the first frame has ID 0, and the last
   --  frame of the animation has ID frames - 1.
   --  You can define any number of textures up to MAX_FRAMES, but keep in mind that only frames from 0 to frames
   --  - 1 will be part of the animation.
   procedure Set_Frame_Texture
     (Self    : Godot.AnimatedTexture.AnimatedTexture;
      Frame   : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Returns the given frame's Texture2D.
   function Get_Frame_Texture
     (Self  : Godot.AnimatedTexture.AnimatedTexture;
      Frame : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the duration of any given Frame. The final duration is affected by the speed_scale. If set to 0, the
   --  frame is skipped during playback.
   procedure Set_Frame_Duration
     (Self     : Godot.AnimatedTexture.AnimatedTexture;
      Frame    : Integer;
      Duration : Float);

   --  Returns the given Frame's duration, in seconds.
   function Get_Frame_Duration (Self : Godot.AnimatedTexture.AnimatedTexture; Frame : Integer) return Float;

   --  Make Extended, an Ada type derived from AnimatedTexture, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimatedTexture.AnimatedTexture with private;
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
      --  Called when Get_Image is called. (Godot's _get_image; in full: Godot.Texture2D.Extension)
      Get_Image :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := null;
      --  Called when Get_Format is called. (Godot's _get_format; in full: Godot.Texture2D.Extension)
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      --  Called when Get_Mipmap_Count is called. (Godot's _get_mipmap_count; in full:
      --  Godot.Texture2D.Extension)
      Get_Mipmap_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the Texture2D's width is queried. (Godot's _get_width; in full:
      --  Godot.Texture2D.Extension)
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when the Texture2D's height is queried. (Godot's _get_height; in full:
      --  Godot.Texture2D.Extension)
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Called when a pixel's opaque state in the Texture2D is queried at the specified (x, y) position.
      --  (Godot's _is_pixel_opaque; in full: Godot.Texture2D.Extension)
      Is_Pixel_Opaque :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := null;
      --  Called when the presence of an alpha channel in the Texture2D is queried. (Godot's _has_alpha; in
      --  full: Godot.Texture2D.Extension)
      Has_Alpha :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when Has_Mipmaps is called. (Godot's _has_mipmaps; in full: Godot.Texture2D.Extension)
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when the entire Texture2D is requested to be drawn over a CanvasItem, with the top-left
      --  offset specified in Pos. Modulate specifies a multiplier for the colors being drawn, while Transpose
      --  specifies whether drawing should be performed in column-major order instead of row-major order
      --  (resulting in 90-degree clockwise rotation). (Godot's _draw; in full: Godot.Texture2D.Extension)
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      --  Called when the Texture2D is requested to be drawn onto CanvasItem's specified Rect. Modulate
      --  specifies a multiplier for the colors being drawn, while Transpose specifies whether drawing should
      --  be performed in column-major order instead of row-major order (resulting in 90-degree clockwise
      --  rotation). (Godot's _draw_rect; in full: Godot.Texture2D.Extension)
      Draw_Rect :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      --  Called when a part of the Texture2D specified by Src_Rect's coordinates is requested to be drawn
      --  onto CanvasItem's specified Rect. Modulate specifies a multiplier for the colors being drawn, while
      --  Transpose specifies whether drawing should be performed in column-major order instead of row-major
      --  order (resulting in 90-degree clockwise rotation). (Godot's _draw_rect_region; in full:
      --  Godot.Texture2D.Extension)
      Draw_Rect_Region :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := null;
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
        (Extended, Name, "AnimatedTexture", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AnimatedTexture;
