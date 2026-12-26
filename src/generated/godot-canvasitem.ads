--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "CanvasItem", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.CanvasItem;
