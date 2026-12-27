--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.StyleBox;

package Godot.StyleBoxFlat is

   --  A customizable StyleBox that doesn't use a texture.
   --
   --  By configuring various properties of this style box, you can achieve many common looks without the need of
   --  a texture. This includes optionally rounded borders, antialiasing, shadows, and skew.
   --  Setting corner radius to high values is allowed. As soon as corners overlap, the stylebox will switch to a
   --  relative system:
   --
   --    height = 30
   --    corner_radius_top_left = 50
   --    corner_radius_bottom_left = 100
   --
   --  The relative system now would take the 1:2 ratio of the two left corners to calculate the actual corner
   --  width. Both corners added will never be more than the height. Result:
   --
   --    corner_radius_top_left: 10
   --    corner_radius_bottom_left: 20
   type StyleBoxFlat is new Godot.StyleBox.StyleBox with null record;

   --  A new StyleBoxFlat, like StyleBoxFlat.new () in GDScript.
   function Create return StyleBoxFlat'Class;

   --  The background color of the stylebox.
   procedure Set_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   --  The background color of the stylebox.
   function Get_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   --  Sets the color of the border.
   procedure Set_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   --  Sets the color of the border.
   function Get_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   --  Sets the border width to Width pixels for all sides.
   procedure Set_Border_Width_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Width : Integer);

   --  Returns the smallest border width out of all four borders.
   function Get_Border_Width_Min (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   --  Sets the specified Side's border width to Width pixels.
   procedure Set_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Width  : Integer);

   --  Returns the specified Side's border width.
   function Get_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side) return Integer;

   --  If true, the border will fade into the background color.
   procedure Set_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat; Blend : Boolean);

   --  If true, the border will fade into the background color.
   function Get_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   --  Sets the corner radius to Radius pixels for all corners.
   procedure Set_Corner_Radius_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Radius : Integer);

   --  Sets the corner radius to Radius pixels for the given Corner.
   procedure Set_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner;
      Radius       : Integer);

   --  Returns the given Corner's radius.
   function Get_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner) return Integer;

   --  Sets the expand margin to Size pixels for the specified Side.
   procedure Set_Expand_Margin
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Size   : Float);

   --  Sets the expand margin to Size pixels for all sides.
   procedure Set_Expand_Margin_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float);

   --  Returns the size of the specified Side's expand margin.
   function Get_Expand_Margin (Self : Godot.StyleBoxFlat.StyleBoxFlat; Margin : Godot.Global_Scope.Side) return Float;

   --  Toggles drawing of the inner part of the stylebox.
   procedure Set_Draw_Center (Self : Godot.StyleBoxFlat.StyleBoxFlat; Draw_Center : Boolean);

   --  Toggles drawing of the inner part of the stylebox.
   function Is_Draw_Center_Enabled (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   --  If set to a non-zero value on either axis, skew distorts the StyleBox horizontally and/or vertically. This
   --  can be used for "futuristic"-style UIs. Positive values skew the StyleBox towards the right (X axis) and
   --  upwards (Y axis), while negative values skew the StyleBox towards the left (X axis) and downwards (Y
   --  axis).
   --  Note: To ensure text does not touch the StyleBox's edges, consider increasing the StyleBox's content
   --  margin (see StyleBox.content_margin_bottom). It is preferable to increase the content margin instead of
   --  the expand margin (see expand_margin_bottom), as increasing the expand margin does not increase the size
   --  of the clickable area for Controls.
   procedure Set_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat; Skew : Godot.Vector2);

   --  If set to a non-zero value on either axis, skew distorts the StyleBox horizontally and/or vertically. This
   --  can be used for "futuristic"-style UIs. Positive values skew the StyleBox towards the right (X axis) and
   --  upwards (Y axis), while negative values skew the StyleBox towards the left (X axis) and downwards (Y
   --  axis).
   --  Note: To ensure text does not touch the StyleBox's edges, consider increasing the StyleBox's content
   --  margin (see StyleBox.content_margin_bottom). It is preferable to increase the content margin instead of
   --  the expand margin (see expand_margin_bottom), as increasing the expand margin does not increase the size
   --  of the clickable area for Controls.
   function Get_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2;

   --  The color of the shadow. This has no effect if shadow_size is lower than 1.
   procedure Set_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   --  The color of the shadow. This has no effect if shadow_size is lower than 1.
   function Get_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   --  The shadow size in pixels.
   procedure Set_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Integer);

   --  The shadow size in pixels.
   function Get_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   --  The shadow offset in pixels. Adjusts the position of the shadow relatively to the stylebox.
   procedure Set_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat; Offset : Godot.Vector2);

   --  The shadow offset in pixels. Adjusts the position of the shadow relatively to the stylebox.
   function Get_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2;

   --  Antialiasing draws a small ring around the edges, which fades to transparency. As a result, edges look
   --  much smoother. This is only noticeable when using rounded corners or skew.
   --  Note: When using beveled corners with 45-degree angles (corner_detail = 1), it is recommended to set
   --  anti_aliasing to false to ensure crisp visuals and avoid possible visual glitches.
   procedure Set_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat; Anti_Aliased : Boolean);

   --  Antialiasing draws a small ring around the edges, which fades to transparency. As a result, edges look
   --  much smoother. This is only noticeable when using rounded corners or skew.
   --  Note: When using beveled corners with 45-degree angles (corner_detail = 1), it is recommended to set
   --  anti_aliasing to false to ensure crisp visuals and avoid possible visual glitches.
   function Is_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   --  This changes the size of the antialiasing effect. 1.0 is recommended for an optimal result at 100% scale,
   --  identical to how rounded rectangles are rendered in web browsers and most vector drawing software.
   --  Note: Higher values may produce a blur effect but can also create undesired artifacts on small boxes with
   --  large-radius corners.
   procedure Set_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float);

   --  This changes the size of the antialiasing effect. 1.0 is recommended for an optimal result at 100% scale,
   --  identical to how rounded rectangles are rendered in web browsers and most vector drawing software.
   --  Note: Higher values may produce a blur effect but can also create undesired artifacts on small boxes with
   --  large-radius corners.
   function Get_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Float;

   --  This sets the number of vertices used for each corner. Higher values result in rounder corners but take
   --  more processing power to compute. When choosing a value, you should take the corner radius
   --  (Set_Corner_Radius_All) into account.
   --  For corner radii less than 10, 4 or 5 should be enough. For corner radii less than 30, values between 8
   --  and 12 should be enough.
   --  A corner detail of 1 will result in chamfered corners instead of rounded corners, which is useful for some
   --  artistic effects.
   procedure Set_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat; Detail : Integer);

   --  This sets the number of vertices used for each corner. Higher values result in rounder corners but take
   --  more processing power to compute. When choosing a value, you should take the corner radius
   --  (Set_Corner_Radius_All) into account.
   --  For corner radii less than 10, 4 or 5 should be enough. For corner radii less than 30, values between 8
   --  and 12 should be enough.
   --  A corner detail of 1 will result in chamfered corners instead of rounded corners, which is useful for some
   --  artistic effects.
   function Get_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   --  Make Extended, an Ada type derived from StyleBoxFlat, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StyleBoxFlat.StyleBoxFlat with private;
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
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2) := null;
      Get_Draw_Rect :
        access function
          (Self : in out Extended;
           Rect : Godot.Rect2)
          return Godot.Rect2 := null;
      --  Virtual method to be implemented by the user. Returns a custom minimum size that the stylebox must
      --  respect when drawing. By default Get_Minimum_Size only takes content margins into account. This
      --  method can be overridden to add another size restriction. A combination of the default behavior and
      --  the output of this method will be used, to account for both sizes. (Godot's _get_minimum_size; in
      --  full: Godot.StyleBox.Extension)
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Test_Mask :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2;
           Rect  : Godot.Rect2)
          return Boolean := null;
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
        (Extended, Name, "StyleBoxFlat", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.StyleBoxFlat;
