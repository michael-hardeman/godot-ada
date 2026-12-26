--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
with Interfaces;
limited with Godot.CanvasLayer;
limited with Godot.Font;
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.MultiMesh;
limited with Godot.StyleBox;
limited with Godot.TextServer;
limited with Godot.Texture2D;
limited with Godot.World2D;

package Godot.CanvasItem is

   type CanvasItem is new Godot.Node.Node with null record;

   NOTIFICATION_TRANSFORM_CHANGED : constant := 2000;
   NOTIFICATION_LOCAL_TRANSFORM_CHANGED : constant := 35;
   NOTIFICATION_DRAW : constant := 30;
   NOTIFICATION_VISIBILITY_CHANGED : constant := 31;
   NOTIFICATION_ENTER_CANVAS : constant := 32;
   NOTIFICATION_EXIT_CANVAS : constant := 33;
   NOTIFICATION_WORLD_2D_CHANGED : constant := 36;

   type TextureFilter is
     (TEXTURE_FILTER_PARENT_NODE,
      TEXTURE_FILTER_NEAREST,
      TEXTURE_FILTER_LINEAR,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC,
      TEXTURE_FILTER_MAX);
   for TextureFilter use
     (TEXTURE_FILTER_PARENT_NODE => 0,
      TEXTURE_FILTER_NEAREST => 1,
      TEXTURE_FILTER_LINEAR => 2,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS => 3,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS => 4,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC => 5,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC => 6,
      TEXTURE_FILTER_MAX => 7);
   for TextureFilter'Size use 64;

   type TextureRepeat is
     (TEXTURE_REPEAT_PARENT_NODE,
      TEXTURE_REPEAT_DISABLED,
      TEXTURE_REPEAT_ENABLED,
      TEXTURE_REPEAT_MIRROR,
      TEXTURE_REPEAT_MAX);
   for TextureRepeat use
     (TEXTURE_REPEAT_PARENT_NODE => 0,
      TEXTURE_REPEAT_DISABLED => 1,
      TEXTURE_REPEAT_ENABLED => 2,
      TEXTURE_REPEAT_MIRROR => 3,
      TEXTURE_REPEAT_MAX => 4);
   for TextureRepeat'Size use 64;

   type ClipChildrenMode is
     (CLIP_CHILDREN_DISABLED,
      CLIP_CHILDREN_ONLY,
      CLIP_CHILDREN_AND_DRAW,
      CLIP_CHILDREN_MAX);
   for ClipChildrenMode use
     (CLIP_CHILDREN_DISABLED => 0,
      CLIP_CHILDREN_ONLY => 1,
      CLIP_CHILDREN_AND_DRAW => 2,
      CLIP_CHILDREN_MAX => 3);
   for ClipChildrenMode'Size use 64;

   type OversamplingWithScale is
     (OVERSAMPLING_WITH_SCALE_PARENT_NODE,
      OVERSAMPLING_WITH_SCALE_DISABLED,
      OVERSAMPLING_WITH_SCALE_ENABLED,
      OVERSAMPLING_WITH_SCALE_MAX);
   for OversamplingWithScale use
     (OVERSAMPLING_WITH_SCALE_PARENT_NODE => 0,
      OVERSAMPLING_WITH_SCALE_DISABLED => 1,
      OVERSAMPLING_WITH_SCALE_ENABLED => 2,
      OVERSAMPLING_WITH_SCALE_MAX => 3);
   for OversamplingWithScale'Size use 64;

   function Get_Canvas_Item (Self : Godot.CanvasItem.CanvasItem) return Godot.RID;

   procedure Set_Visible (Self : Godot.CanvasItem.CanvasItem; Visible : Boolean);

   function Is_Visible (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   function Is_Visible_In_Tree (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Show (Self : Godot.CanvasItem.CanvasItem);

   procedure Hide (Self : Godot.CanvasItem.CanvasItem);

   procedure Queue_Redraw (Self : Godot.CanvasItem.CanvasItem);

   procedure Move_To_Front (Self : Godot.CanvasItem.CanvasItem);

   procedure Set_As_Top_Level (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   function Is_Set_As_Top_Level (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Set_Light_Mask (Self : Godot.CanvasItem.CanvasItem; Light_Mask : Integer);

   function Get_Light_Mask (Self : Godot.CanvasItem.CanvasItem) return Integer;

   procedure Set_Modulate (Self : Godot.CanvasItem.CanvasItem; Modulate : Godot.Color);

   function Get_Modulate (Self : Godot.CanvasItem.CanvasItem) return Godot.Color;

   procedure Set_Self_Modulate (Self : Godot.CanvasItem.CanvasItem; Self_Modulate : Godot.Color);

   function Get_Self_Modulate (Self : Godot.CanvasItem.CanvasItem) return Godot.Color;

   procedure Set_Z_Index (Self : Godot.CanvasItem.CanvasItem; Z_Index : Integer);

   function Get_Z_Index (Self : Godot.CanvasItem.CanvasItem) return Integer;

   procedure Set_Z_As_Relative (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   function Is_Z_Relative (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Set_Y_Sort_Enabled (Self : Godot.CanvasItem.CanvasItem; Enabled : Boolean);

   function Is_Y_Sort_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Set_Draw_Behind_Parent (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   function Is_Draw_Behind_Parent_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Draw_Line
     (Self        : Godot.CanvasItem.CanvasItem;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Dashed_Line
     (Self        : Godot.CanvasItem.CanvasItem;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Dash        : Float := 2.0;
      Aligned     : Boolean := True;
      Antialiased : Boolean := False);

   procedure Draw_Polyline
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Polyline_Colors
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Ellipse_Arc
     (Self        : Godot.CanvasItem.CanvasItem;
      Center      : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Start_Angle : Float;
      End_Angle   : Float;
      Point_Count : Integer;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Arc
     (Self        : Godot.CanvasItem.CanvasItem;
      Center      : Godot.Vector2;
      Radius      : Float;
      Start_Angle : Float;
      End_Angle   : Float;
      Point_Count : Integer;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Multiline
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Multiline_Colors
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Rect
     (Self        : Godot.CanvasItem.CanvasItem;
      Rect        : Godot.Rect2;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Circle
     (Self        : Godot.CanvasItem.CanvasItem;
      Position    : Godot.Vector2;
      Radius      : Float;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Ellipse
     (Self        : Godot.CanvasItem.CanvasItem;
      Position    : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   procedure Draw_Texture
     (Self     : Godot.CanvasItem.CanvasItem;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Position : Godot.Vector2;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Draw_Texture_Rect
     (Self      : Godot.CanvasItem.CanvasItem;
      Texture   : Godot.Texture2D.Texture2D'Class;
      Rect      : Godot.Rect2;
      Tile      : Boolean;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False);

   procedure Draw_Texture_Rect_Region
     (Self      : Godot.CanvasItem.CanvasItem;
      Texture   : Godot.Texture2D.Texture2D'Class;
      Rect      : Godot.Rect2;
      Src_Rect  : Godot.Rect2;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False;
      Clip_Uv   : Boolean := True);

   procedure Draw_Msdf_Texture_Rect_Region
     (Self        : Godot.CanvasItem.CanvasItem;
      Texture     : Godot.Texture2D.Texture2D'Class;
      Rect        : Godot.Rect2;
      Src_Rect    : Godot.Rect2;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline     : Long_Float := 0.0;
      Pixel_Range : Long_Float := 4.0;
      Scale       : Long_Float := 1.0);

   procedure Draw_Lcd_Texture_Rect_Region
     (Self     : Godot.CanvasItem.CanvasItem;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Rect     : Godot.Rect2;
      Src_Rect : Godot.Rect2;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Draw_Style_Box
     (Self      : Godot.CanvasItem.CanvasItem;
      Style_Box : Godot.StyleBox.StyleBox'Class;
      Rect      : Godot.Rect2);

   procedure Draw_Primitive
     (Self    : Godot.CanvasItem.CanvasItem;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Draw_Primitive with Texture at its default.
   procedure Draw_Primitive
     (Self   : Godot.CanvasItem.CanvasItem;
      Points : Godot.PackedVector2Array;
      Colors : Godot.PackedColorArray;
      Uvs    : Godot.PackedVector2Array);

   procedure Draw_Polygon
     (Self    : Godot.CanvasItem.CanvasItem;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Draw_Polygon with Texture at its default.
   procedure Draw_Polygon
     (Self   : Godot.CanvasItem.CanvasItem;
      Points : Godot.PackedVector2Array;
      Colors : Godot.PackedColorArray;
      Uvs    : Godot.PackedVector2Array := Godot.Empty);

   procedure Draw_Colored_Polygon
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Uvs         : Godot.PackedVector2Array := Godot.Empty;
      Texture     : Godot.Texture2D.Texture2D'Class);

   --  Draw_Colored_Polygon with Texture at its default.
   procedure Draw_Colored_Polygon
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Uvs         : Godot.PackedVector2Array := Godot.Empty);

   procedure Draw_String
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_String with Direction_Value, Justification_Flags, Orientation_Value at their defaults.
   procedure Draw_String
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Multiline_String
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_Multiline_String with Brk_Flags, Direction_Value, Justification_Flags, Orientation_Value at their
   --  defaults.
   procedure Draw_Multiline_String
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_String_Outline
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_String_Outline with Direction_Value, Justification_Flags, Orientation_Value at their defaults.
   procedure Draw_String_Outline
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Multiline_String_Outline
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   --  Draw_Multiline_String_Outline with Brk_Flags, Direction_Value, Justification_Flags, Orientation_Value at
   --  their defaults.
   procedure Draw_Multiline_String_Outline
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Char
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Char         : Godot.GString;
      Font_Size    : Integer := 16;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Char_Outline
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Char         : Godot.GString;
      Font_Size    : Integer := 16;
      Size         : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Mesh
     (Self       : Godot.CanvasItem.CanvasItem;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Texture    : Godot.Texture2D.Texture2D'Class;
      Transform  : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Modulate   : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Draw_Multimesh
     (Self            : Godot.CanvasItem.CanvasItem;
      Multimesh_Value : Godot.MultiMesh.MultiMesh'Class;
      Texture         : Godot.Texture2D.Texture2D'Class);

   procedure Draw_Set_Transform
     (Self     : Godot.CanvasItem.CanvasItem;
      Position : Godot.Vector2;
      Rotation : Float := 0.0;
      Scale    : Godot.Vector2 := Godot.Vector2'(1.0, 1.0));

   procedure Draw_Set_Transform_Matrix (Self : Godot.CanvasItem.CanvasItem; Xform : Godot.Transform2D);

   procedure Draw_Animation_Slice
     (Self             : Godot.CanvasItem.CanvasItem;
      Animation_Length : Long_Float;
      Slice_Begin      : Long_Float;
      Slice_End        : Long_Float;
      Offset           : Long_Float := 0.0);

   procedure Draw_End_Animation (Self : Godot.CanvasItem.CanvasItem);

   function Get_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   function Get_Global_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   function Get_Global_Transform_With_Canvas (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   function Get_Viewport_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   function Get_Viewport_Rect (Self : Godot.CanvasItem.CanvasItem) return Godot.Rect2;

   function Get_Canvas_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   function Get_Screen_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   function Get_Local_Mouse_Position (Self : Godot.CanvasItem.CanvasItem) return Godot.Vector2;

   function Get_Global_Mouse_Position (Self : Godot.CanvasItem.CanvasItem) return Godot.Vector2;

   function Get_Canvas (Self : Godot.CanvasItem.CanvasItem) return Godot.RID;

   function Get_Canvas_Layer_Node (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasLayer.CanvasLayer'Class;

   function Get_World_2d (Self : Godot.CanvasItem.CanvasItem) return Godot.World2D.World2D'Class;

   procedure Set_Material (Self : Godot.CanvasItem.CanvasItem; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.CanvasItem.CanvasItem) return Godot.Material.Material'Class;

   procedure Set_Instance_Shader_Parameter
     (Self  : Godot.CanvasItem.CanvasItem;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   function Get_Instance_Shader_Parameter
     (Self : Godot.CanvasItem.CanvasItem;
      Name : Godot.StringName) return Godot.Variant;

   procedure Set_Use_Parent_Material (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   function Get_Use_Parent_Material (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Set_Notify_Local_Transform (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   function Is_Local_Transform_Notification_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Set_Notify_Transform (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   function Is_Transform_Notification_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   procedure Force_Update_Transform (Self : Godot.CanvasItem.CanvasItem);

   function Make_Canvas_Position_Local
     (Self           : Godot.CanvasItem.CanvasItem;
      Viewport_Point : Godot.Vector2) return Godot.Vector2;

   function Make_Input_Local
     (Self  : Godot.CanvasItem.CanvasItem;
      Event : Godot.InputEvent.InputEvent'Class) return Godot.InputEvent.InputEvent'Class;

   procedure Set_Visibility_Layer (Self : Godot.CanvasItem.CanvasItem; Layer : Interfaces.Unsigned_32);

   function Get_Visibility_Layer (Self : Godot.CanvasItem.CanvasItem) return Interfaces.Unsigned_32;

   procedure Set_Visibility_Layer_Bit
     (Self    : Godot.CanvasItem.CanvasItem;
      Layer   : Interfaces.Unsigned_32;
      Enabled : Boolean);

   function Get_Visibility_Layer_Bit
     (Self  : Godot.CanvasItem.CanvasItem;
      Layer : Interfaces.Unsigned_32) return Boolean;

   procedure Set_Texture_Filter (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.TextureFilter);

   function Get_Texture_Filter (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.TextureFilter;

   procedure Set_Texture_Repeat (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.TextureRepeat);

   function Get_Texture_Repeat (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.TextureRepeat;

   procedure Set_Clip_Children_Mode (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.ClipChildrenMode);

   function Get_Clip_Children_Mode (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.ClipChildrenMode;

   procedure Set_Oversampling_With_Scale
     (Self    : Godot.CanvasItem.CanvasItem;
      Enabled : Godot.CanvasItem.OversamplingWithScale);

   function Get_Oversampling_With_Scale
     (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.OversamplingWithScale;

   --  Make Extended, an Ada type derived from CanvasItem, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CanvasItem.CanvasItem with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.CanvasItem;
