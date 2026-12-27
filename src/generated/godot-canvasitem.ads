--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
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

   --  Abstract base class for everything in 2D space.
   --
   --  Abstract base class for everything in 2D space. Canvas items are laid out in a tree; children inherit and
   --  extend their parent's transform. CanvasItem is extended by Control for GUI-related nodes, and by Node2D
   --  for 2D game objects.
   --  Any CanvasItem can draw. For this, Queue_Redraw is called by the engine, then NOTIFICATION_DRAW will be
   --  received on idle time to request a redraw. Because of this, canvas items don't need to be redrawn on every
   --  frame, improving the performance significantly. Several functions for drawing on the CanvasItem are
   --  provided (see draw_* functions). However, they can only be used inside Draw, its corresponding
   --  Object.Notification or methods connected to the draw signal.
   --  Canvas items are drawn in tree order on their canvas layer. By default, children are on top of their
   --  parents, so a root CanvasItem will be drawn behind everything. This behavior can be changed on a per-item
   --  basis.
   --  A CanvasItem can be hidden, which will also hide its children. By adjusting various other properties of a
   --  CanvasItem, you can also modulate its color (via modulate or self_modulate), change its Z-index, blend
   --  mode, and more.
   --  Note that properties like transform, modulation, and visibility are only propagated to direct CanvasItem
   --  child nodes. If there is a non-CanvasItem node in between, like Node or AnimationPlayer, the CanvasItem
   --  nodes below will have an independent position and modulate chain. See also top_level.
   type CanvasItem is new Godot.Node.Node with null record;

   --  Notification received when this node's global transform changes, if Is_Transform_Notification_Enabled is
   --  true. See also Set_Notify_Transform and Get_Transform.
   --  Note: Many canvas items such as Camera2D or CollisionObject2D automatically enable this in order to
   --  function correctly.
   NOTIFICATION_TRANSFORM_CHANGED : constant := 2000;
   --  Notification received when this node's transform changes, if Is_Local_Transform_Notification_Enabled is
   --  true. This is not received when a parent Node2D's transform changes. See also Set_Notify_Local_Transform.
   --  Note: Many canvas items such as Camera2D or CollisionShape2D automatically enable this in order to
   --  function correctly.
   NOTIFICATION_LOCAL_TRANSFORM_CHANGED : constant := 35;
   --  The CanvasItem is requested to draw (see Draw).
   NOTIFICATION_DRAW : constant := 30;
   --  Notification received when this node's visibility changes (see visible and Is_Visible_In_Tree).
   --  This notification is received before the related visibility_changed signal.
   NOTIFICATION_VISIBILITY_CHANGED : constant := 31;
   --  The CanvasItem has entered the canvas.
   NOTIFICATION_ENTER_CANVAS : constant := 32;
   --  The CanvasItem has exited the canvas.
   --  This notification is sent in reversed order.
   NOTIFICATION_EXIT_CANVAS : constant := 33;
   --  Notification received when this CanvasItem is registered to a new World2D (see Get_World_2d).
   NOTIFICATION_WORLD_2D_CHANGED : constant := 36;

   type TextureFilter is
      --  The CanvasItem will inherit the filter from its parent.
     (TEXTURE_FILTER_PARENT_NODE,
      --  The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      TEXTURE_FILTER_NEAREST,
      --  The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      TEXTURE_FILTER_LINEAR,
      --  The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look pixelated from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS,
      --  The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look smooth from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS,
      --  The texture filter reads from the nearest pixel and blends between 2 mipmaps (or uses the nearest
      --  mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is true)
      --  based on the angle between the surface and the camera view. This makes the texture look pixelated
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      --  Note: This texture filter is rarely useful in 2D projects. TEXTURE_FILTER_NEAREST_WITH_MIPMAPS is
      --  usually more appropriate in this case.
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC,
      --  The texture filter blends between the nearest 4 pixels and blends between 2 mipmaps (or uses the
      --  nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is
      --  true) based on the angle between the surface and the camera view. This makes the texture look smooth
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      --  Note: This texture filter is rarely useful in 2D projects. TEXTURE_FILTER_LINEAR_WITH_MIPMAPS is
      --  usually more appropriate in this case.
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC,
      --  Represents the size of the TextureFilter enum.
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
      --  The CanvasItem will inherit the repeat mode from its parent.
     (TEXTURE_REPEAT_PARENT_NODE,
      --  The texture does not repeat. Sampling the texture outside its extents will result in "stretching" of
      --  the edge pixels. You can avoid this by ensuring a 1-pixel fully transparent border on each side of
      --  the texture.
      TEXTURE_REPEAT_DISABLED,
      --  The texture repeats when exceeding the texture's size.
      TEXTURE_REPEAT_ENABLED,
      --  The texture repeats when the exceeding the texture's size in a "2x2 tiled mode". Repeated textures
      --  at even positions are mirrored.
      TEXTURE_REPEAT_MIRROR,
      --  Represents the size of the TextureRepeat enum.
      TEXTURE_REPEAT_MAX);
   for TextureRepeat use
     (TEXTURE_REPEAT_PARENT_NODE => 0,
      TEXTURE_REPEAT_DISABLED => 1,
      TEXTURE_REPEAT_ENABLED => 2,
      TEXTURE_REPEAT_MIRROR => 3,
      TEXTURE_REPEAT_MAX => 4);
   for TextureRepeat'Size use 64;

   type ClipChildrenMode is
      --  Children are drawn over this node and are not clipped.
     (CLIP_CHILDREN_DISABLED,
      --  This node is used as a mask and is not drawn. The mask is based on this node's alpha channel: Opaque
      --  pixels are kept, transparent pixels are discarded, and semi-transparent pixels are blended in
      --  according to their opacity. Children are clipped to this node's drawn area.
      CLIP_CHILDREN_ONLY,
      --  This node is used as a mask and is also drawn. The mask is based on this node's alpha channel:
      --  Opaque pixels are kept, transparent pixels are discarded, and semi-transparent pixels are blended in
      --  according to their opacity. Children are clipped to the parent's drawn area.
      CLIP_CHILDREN_AND_DRAW,
      --  Represents the size of the ClipChildrenMode enum.
      CLIP_CHILDREN_MAX);
   for ClipChildrenMode use
     (CLIP_CHILDREN_DISABLED => 0,
      CLIP_CHILDREN_ONLY => 1,
      CLIP_CHILDREN_AND_DRAW => 2,
      CLIP_CHILDREN_MAX => 3);
   for ClipChildrenMode'Size use 64;

   type OversamplingWithScale is
      --  The CanvasItem will inherit the oversampling mode from its parent.
     (OVERSAMPLING_WITH_SCALE_PARENT_NODE,
      --  The oversampling is not affected by CanvasItem scale, and is equal to the Viewport oversampling.
      OVERSAMPLING_WITH_SCALE_DISABLED,
      --  The oversampling is a product of CanvasItem scale and Viewport oversampling.
      OVERSAMPLING_WITH_SCALE_ENABLED,
      --  Represents the size of the OversamplingWithScale enum.
      OVERSAMPLING_WITH_SCALE_MAX);
   for OversamplingWithScale use
     (OVERSAMPLING_WITH_SCALE_PARENT_NODE => 0,
      OVERSAMPLING_WITH_SCALE_DISABLED => 1,
      OVERSAMPLING_WITH_SCALE_ENABLED => 2,
      OVERSAMPLING_WITH_SCALE_MAX => 3);
   for OversamplingWithScale'Size use 64;

   --  Returns the internal canvas item RID used by the RenderingServer for this node.
   function Get_Canvas_Item (Self : Godot.CanvasItem.CanvasItem) return Godot.RID;

   --  If true, this CanvasItem may be drawn. Whether this CanvasItem is actually drawn depends on the visibility
   --  of all of its CanvasItem ancestors. In other words: this CanvasItem will be drawn when Is_Visible_In_Tree
   --  returns true and all CanvasItem ancestors share at least one visibility_layer with this CanvasItem.
   --  Note: For controls that inherit Popup, the correct way to make them visible is to call one of the multiple
   --  popup*() functions instead.
   procedure Set_Visible (Self : Godot.CanvasItem.CanvasItem; Visible : Boolean);

   --  If true, this CanvasItem may be drawn. Whether this CanvasItem is actually drawn depends on the visibility
   --  of all of its CanvasItem ancestors. In other words: this CanvasItem will be drawn when Is_Visible_In_Tree
   --  returns true and all CanvasItem ancestors share at least one visibility_layer with this CanvasItem.
   --  Note: For controls that inherit Popup, the correct way to make them visible is to call one of the multiple
   --  popup*() functions instead.
   function Is_Visible (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  Returns true if the node is present in the SceneTree, its visible property is true and all its ancestors
   --  are also visible. If any ancestor is hidden, this node will not be visible in the scene tree, and is
   --  therefore not drawn (see Draw).
   --  Visibility is checked only in parent nodes that inherit from CanvasItem, CanvasLayer, and Window. If the
   --  parent is of any other type (such as Node, AnimationPlayer, or Node3D), it is assumed to be visible.
   --  Note: This method does not take visibility_layer into account, so even if this method returns true, the
   --  node might end up not being rendered.
   function Is_Visible_In_Tree (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  Show the CanvasItem if it's currently hidden. This is equivalent to setting visible to true.
   --  Note: For controls that inherit Popup, the correct way to make them visible is to call one of the multiple
   --  popup*() functions instead.
   procedure Show (Self : Godot.CanvasItem.CanvasItem);

   --  Hide the CanvasItem if it's currently visible. This is equivalent to setting visible to false.
   procedure Hide (Self : Godot.CanvasItem.CanvasItem);

   --  Queues the CanvasItem to redraw. During idle time, if CanvasItem is visible, NOTIFICATION_DRAW is sent and
   --  Draw is called. This only occurs once per frame, even if this method has been called multiple times.
   procedure Queue_Redraw (Self : Godot.CanvasItem.CanvasItem);

   --  Moves this node below its siblings, usually causing the node to draw on top of its siblings. Does nothing
   --  if this node does not have a parent. See also Node.Move_Child.
   procedure Move_To_Front (Self : Godot.CanvasItem.CanvasItem);

   --  If true, this CanvasItem will not inherit its transform from parent CanvasItems. Its draw order will also
   --  be changed to make it draw on top of other CanvasItems that do not have top_level set to true. The
   --  CanvasItem will effectively act as if it was placed as a child of a bare Node.
   procedure Set_As_Top_Level (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   --  If true, this CanvasItem will not inherit its transform from parent CanvasItems. Its draw order will also
   --  be changed to make it draw on top of other CanvasItems that do not have top_level set to true. The
   --  CanvasItem will effectively act as if it was placed as a child of a bare Node.
   function Is_Set_As_Top_Level (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  The rendering layers in which this CanvasItem responds to Light2D nodes.
   procedure Set_Light_Mask (Self : Godot.CanvasItem.CanvasItem; Light_Mask : Integer);

   --  The rendering layers in which this CanvasItem responds to Light2D nodes.
   function Get_Light_Mask (Self : Godot.CanvasItem.CanvasItem) return Integer;

   --  The color applied to this CanvasItem. This property does affect child CanvasItems, unlike self_modulate
   --  which only affects the node itself.
   procedure Set_Modulate (Self : Godot.CanvasItem.CanvasItem; Modulate : Godot.Color);

   --  The color applied to this CanvasItem. This property does affect child CanvasItems, unlike self_modulate
   --  which only affects the node itself.
   function Get_Modulate (Self : Godot.CanvasItem.CanvasItem) return Godot.Color;

   --  The color applied to this CanvasItem. This property does not affect child CanvasItems, unlike modulate
   --  which affects both the node itself and its children.
   --  Note: Internal children are also not affected by this property (see the include_internal parameter in
   --  Node.Add_Child). For built-in nodes this includes sliders in ColorPicker, and the tab bar in TabContainer.
   procedure Set_Self_Modulate (Self : Godot.CanvasItem.CanvasItem; Self_Modulate : Godot.Color);

   --  The color applied to this CanvasItem. This property does not affect child CanvasItems, unlike modulate
   --  which affects both the node itself and its children.
   --  Note: Internal children are also not affected by this property (see the include_internal parameter in
   --  Node.Add_Child). For built-in nodes this includes sliders in ColorPicker, and the tab bar in TabContainer.
   function Get_Self_Modulate (Self : Godot.CanvasItem.CanvasItem) return Godot.Color;

   --  The order in which this node is drawn. A node with a higher Z index will display in front of others. Must
   --  be between RenderingServer.CANVAS_ITEM_Z_MIN and RenderingServer.CANVAS_ITEM_Z_MAX (inclusive).
   --  Note: The Z index does not affect the order in which CanvasItem nodes are processed, or the way input
   --  events are handled. This is especially important to keep in mind for Control nodes.
   procedure Set_Z_Index (Self : Godot.CanvasItem.CanvasItem; Z_Index : Integer);

   --  The order in which this node is drawn. A node with a higher Z index will display in front of others. Must
   --  be between RenderingServer.CANVAS_ITEM_Z_MIN and RenderingServer.CANVAS_ITEM_Z_MAX (inclusive).
   --  Note: The Z index does not affect the order in which CanvasItem nodes are processed, or the way input
   --  events are handled. This is especially important to keep in mind for Control nodes.
   function Get_Z_Index (Self : Godot.CanvasItem.CanvasItem) return Integer;

   --  If true, this node's final Z index is relative to its parent's Z index.
   --  For example, if z_index is 2 and its parent's final Z index is 3, then this node's final Z index will be 5
   --  (2 + 3).
   procedure Set_Z_As_Relative (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   --  If true, this node's final Z index is relative to its parent's Z index.
   --  For example, if z_index is 2 and its parent's final Z index is 3, then this node's final Z index will be 5
   --  (2 + 3).
   function Is_Z_Relative (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  If true, this and child CanvasItem nodes with a higher Y position are rendered in front of nodes with a
   --  lower Y position. If false, this and child CanvasItem nodes are rendered normally in scene tree order.
   --  With Y-sorting enabled on a parent node ('A') but disabled on a child node ('B'), the child node ('B') is
   --  sorted but its children ('C1', 'C2', etc.) render together on the same Y position as the child node ('B').
   --  This allows you to organize the render order of a scene without changing the scene tree.
   --  Nodes sort relative to each other only if they are on the same z_index.
   --  Note: Y-sorting does not affect the order in which CanvasItem nodes are processed, or the way input events
   --  are handled. This is especially important to keep in mind for Control nodes.
   procedure Set_Y_Sort_Enabled (Self : Godot.CanvasItem.CanvasItem; Enabled : Boolean);

   --  If true, this and child CanvasItem nodes with a higher Y position are rendered in front of nodes with a
   --  lower Y position. If false, this and child CanvasItem nodes are rendered normally in scene tree order.
   --  With Y-sorting enabled on a parent node ('A') but disabled on a child node ('B'), the child node ('B') is
   --  sorted but its children ('C1', 'C2', etc.) render together on the same Y position as the child node ('B').
   --  This allows you to organize the render order of a scene without changing the scene tree.
   --  Nodes sort relative to each other only if they are on the same z_index.
   --  Note: Y-sorting does not affect the order in which CanvasItem nodes are processed, or the way input events
   --  are handled. This is especially important to keep in mind for Control nodes.
   function Is_Y_Sort_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  If true, this node draws behind its parent.
   procedure Set_Draw_Behind_Parent (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   --  If true, this node draws behind its parent.
   function Is_Draw_Behind_Parent_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  Draws a line from a 2D point to another, with a given color and width. It can be optionally antialiased.
   --  The From and To positions are defined in local space. See also Draw_Dashed_Line, Draw_Multiline, and
   --  Draw_Polyline.
   --  If Width is negative, then a two-point primitive will be drawn instead of a four-point one. This means
   --  that when the CanvasItem is scaled, the line will remain thin. If this behavior is not desired, then pass
   --  a positive Width like 1.0.
   procedure Draw_Line
     (Self        : Godot.CanvasItem.CanvasItem;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws a dashed line from a 2D point to another, with a given color and width. The From and To positions
   --  are defined in local space. See also Draw_Line, Draw_Multiline, and Draw_Polyline.
   --  If Width is negative, then two-point primitives will be drawn instead of four-point ones. This means that
   --  when the CanvasItem is scaled, the line parts will remain thin. If this behavior is not desired, then pass
   --  a positive Width like 1.0.
   --  Dash is the length of each dash in pixels, with the gap between each dash being the same length. If
   --  Aligned is true, the length of the first and last dashes may be shortened or lengthened to allow the line
   --  to begin and end at the precise points defined by From and To. Both ends are always symmetrical when
   --  Aligned is true. If Aligned is false, all dashes will have the same length, but the line may appear
   --  incomplete at the end due to the dash length not dividing evenly into the line length. Only full dashes
   --  are drawn when Aligned is false.
   --  If Antialiased is true, half transparent "feathers" will be attached to the boundary, making outlines
   --  smooth.
   --  Note: Antialiased is only effective if Width is greater than 0.0.
   procedure Draw_Dashed_Line
     (Self        : Godot.CanvasItem.CanvasItem;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Dash        : Float := 2.0;
      Aligned     : Boolean := True;
      Antialiased : Boolean := False);

   --  Draws interconnected line segments with a uniform Color and Width and optional antialiasing (supported
   --  only for positive Width). The Points array is defined in local space. When drawing large amounts of lines,
   --  this is faster than using individual Draw_Line calls. To draw disconnected lines, use Draw_Multiline
   --  instead. See also Draw_Polygon.
   --  If Width is negative, it will be ignored and the polyline will be drawn using
   --  RenderingServer.PRIMITIVE_LINE_STRIP. This means that when the CanvasItem is scaled, the polyline will
   --  remain thin. If this behavior is not desired, then pass a positive Width like 1.0.
   procedure Draw_Polyline
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws interconnected line segments with a uniform Width, point-by-point coloring, and optional
   --  antialiasing (supported only for positive Width). Colors assigned to line points match by index between
   --  Points and Colors, i.e. each line segment is filled with a gradient between the colors of the endpoints.
   --  The Points array is defined in local space. When drawing large amounts of lines, this is faster than using
   --  individual Draw_Line calls. To draw disconnected lines, use Draw_Multiline_Colors instead. See also
   --  Draw_Polygon.
   --  If Width is negative, it will be ignored and the polyline will be drawn using
   --  RenderingServer.PRIMITIVE_LINE_STRIP. This means that when the CanvasItem is scaled, the polyline will
   --  remain thin. If this behavior is not desired, then pass a positive Width like 1.0.
   procedure Draw_Polyline_Colors
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws an unfilled elliptical arc between the given angles with a uniform Color and Width and optional
   --  antialiasing (supported only for positive Width). The larger the value of Point_Count, the smoother the
   --  curve. For circular arcs, see Draw_Arc. See also Draw_Ellipse.
   --  If Width is negative, it will be ignored and the arc will be drawn using
   --  RenderingServer.PRIMITIVE_LINE_STRIP. This means that when the CanvasItem is scaled, the arc will remain
   --  thin. If this behavior is not desired, then pass a positive Width like 1.0.
   --  The arc is drawn from Start_Angle towards the value of End_Angle so in clockwise direction if start_angle
   --  < end_angle and counter-clockwise otherwise. Passing the same angles but in reversed order will produce
   --  the same arc. If absolute difference of Start_Angle and End_Angle is greater than @GDScript.TAU radians,
   --  then a full ellipse is drawn (i.e. arc will not overlap itself).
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

   --  Draws an unfilled arc between the given angles with a uniform Color and Width and optional antialiasing
   --  (supported only for positive Width). The larger the value of Point_Count, the smoother the curve. Center
   --  is defined in local space. For elliptical arcs, see Draw_Ellipse_Arc. See also Draw_Circle.
   --  If Width is negative, it will be ignored and the arc will be drawn using
   --  RenderingServer.PRIMITIVE_LINE_STRIP. This means that when the CanvasItem is scaled, the arc will remain
   --  thin. If this behavior is not desired, then pass a positive Width like 1.0.
   --  The arc is drawn from Start_Angle towards the value of End_Angle so in clockwise direction if start_angle
   --  < end_angle and counter-clockwise otherwise. Passing the same angles but in reversed order will produce
   --  the same arc. If absolute difference of Start_Angle and End_Angle is greater than @GDScript.TAU radians,
   --  then a full circle arc is drawn (i.e. arc will not overlap itself).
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

   --  Draws multiple disconnected lines with a uniform Width and Color. Each line is defined by two consecutive
   --  points from Points array in local space, i.e. i-th segment consists of points[2 * i], points[2 * i + 1]
   --  endpoints. When drawing large amounts of lines, this is faster than using individual Draw_Line calls. To
   --  draw interconnected lines, use Draw_Polyline instead.
   --  If Width is negative, then two-point primitives will be drawn instead of four-point ones. This means that
   --  when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a
   --  positive Width like 1.0.
   --  Note: Antialiased is only effective if Width is greater than 0.0.
   procedure Draw_Multiline
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws multiple disconnected lines with a uniform Width and segment-by-segment coloring. Each segment is
   --  defined by two consecutive points from Points array in local space and a corresponding color from Colors
   --  array, i.e. i-th segment consists of points[2 * i], points[2 * i + 1] endpoints and has colors[i] color.
   --  When drawing large amounts of lines, this is faster than using individual Draw_Line calls. To draw
   --  interconnected lines, use Draw_Polyline_Colors instead.
   --  If Width is negative, then two-point primitives will be drawn instead of four-point ones. This means that
   --  when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a
   --  positive Width like 1.0.
   --  Note: Antialiased is only effective if Width is greater than 0.0.
   procedure Draw_Multiline_Colors
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws a rectangle. If Filled is true, the rectangle will be filled with the Color specified. If Filled is
   --  false, the rectangle will be drawn as a stroke with the Color and Width specified. The Rect is specified
   --  in local space. See also Draw_Texture_Rect.
   --  If Width is negative, then two-point primitives will be drawn instead of four-point ones. This means that
   --  when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a
   --  positive Width like 1.0.
   --  If Antialiased is true, half transparent "feathers" will be attached to the boundary, making outlines
   --  smooth.
   --  Note: Width is only effective if Filled is false.
   --  Note: Unfilled rectangles drawn with a negative Width may not display perfectly. For example, corners may
   --  be missing or brighter due to overlapping lines (for a translucent Color).
   procedure Draw_Rect
     (Self        : Godot.CanvasItem.CanvasItem;
      Rect        : Godot.Rect2;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws a circle, with Position defined in local space. See also Draw_Ellipse, Draw_Arc, Draw_Polyline, and
   --  Draw_Polygon.
   --  If Filled is true, the circle will be filled with the Color specified. If Filled is false, the circle will
   --  be drawn as a stroke with the Color and Width specified.
   --  If Width is negative, then two-point primitives will be drawn instead of four-point ones. This means that
   --  when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a
   --  positive Width like 1.0.
   --  If Antialiased is true, half transparent "feathers" will be attached to the boundary, making outlines
   --  smooth.
   --  Note: Width is only effective if Filled is false.
   procedure Draw_Circle
     (Self        : Godot.CanvasItem.CanvasItem;
      Position    : Godot.Vector2;
      Radius      : Float;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws an ellipse with semi-major axis Major and semi-minor axis Minor. See also Draw_Circle,
   --  Draw_Ellipse_Arc, Draw_Polyline, and Draw_Polygon.
   --  If Filled is true, the ellipse will be filled with the Color specified. If Filled is false, the ellipse
   --  will be drawn as a stroke with the Color and Width specified.
   --  If Width is negative, then two-point primitives will be drawn instead of four-point ones. This means that
   --  when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a
   --  positive Width like 1.0.
   --  If Antialiased is true, half transparent "feathers" will be attached to the boundary, making outlines
   --  smooth.
   --  Note: Width is only effective if Filled is false.
   procedure Draw_Ellipse
     (Self        : Godot.CanvasItem.CanvasItem;
      Position    : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws a texture at a given position. The Position is defined in local space.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Texture
     (Self     : Godot.CanvasItem.CanvasItem;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Position : Godot.Vector2;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   --  Draws a textured rectangle at a given position, optionally modulated by a color. The Rect is defined in
   --  local space. If Transpose is true, the texture will have its X and Y coordinates swapped. See also
   --  Draw_Rect and Draw_Texture_Rect_Region.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Texture_Rect
     (Self      : Godot.CanvasItem.CanvasItem;
      Texture   : Godot.Texture2D.Texture2D'Class;
      Rect      : Godot.Rect2;
      Tile      : Boolean;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False);

   --  Draws a textured rectangle from a texture's region (specified by Src_Rect) at a given position in local
   --  space, optionally modulated by a color. If Transpose is true, the texture will have its X and Y
   --  coordinates swapped. See also Draw_Texture_Rect.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Texture_Rect_Region
     (Self      : Godot.CanvasItem.CanvasItem;
      Texture   : Godot.Texture2D.Texture2D'Class;
      Rect      : Godot.Rect2;
      Src_Rect  : Godot.Rect2;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False;
      Clip_Uv   : Boolean := True);

   --  Draws a textured rectangle region of the multichannel signed distance field texture at a given position,
   --  optionally modulated by a color. The Rect is defined in local space. See
   --  FontFile.multichannel_signed_distance_field for more information and caveats about MSDF font rendering.
   --  If Outline is positive, each alpha channel value of pixel in region is set to maximum value of true
   --  distance in the Outline radius.
   --  Value of the Pixel_Range should the same that was used during distance field texture generation.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Msdf_Texture_Rect_Region
     (Self        : Godot.CanvasItem.CanvasItem;
      Texture     : Godot.Texture2D.Texture2D'Class;
      Rect        : Godot.Rect2;
      Src_Rect    : Godot.Rect2;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline     : Long_Float := 0.0;
      Pixel_Range : Long_Float := 4.0;
      Scale       : Long_Float := 1.0);

   --  Draws a textured rectangle region of the font texture with LCD subpixel anti-aliasing at a given position,
   --  optionally modulated by a color. The Rect is defined in local space.
   --  Texture is drawn using the following blend operation, blend mode of the CanvasItemMaterial is ignored:
   --
   --    dst.r = texture.r * modulate.r * modulate.a + dst.r * (1.0 - texture.r * modulate.a);
   --    dst.g = texture.g * modulate.g * modulate.a + dst.g * (1.0 - texture.g * modulate.a);
   --    dst.b = texture.b * modulate.b * modulate.a + dst.b * (1.0 - texture.b * modulate.a);
   --    dst.a = modulate.a + dst.a * (1.0 - modulate.a);
   --
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Lcd_Texture_Rect_Region
     (Self     : Godot.CanvasItem.CanvasItem;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Rect     : Godot.Rect2;
      Src_Rect : Godot.Rect2;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   --  Draws a styled rectangle. The Rect is defined in local space.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Style_Box
     (Self      : Godot.CanvasItem.CanvasItem;
      Style_Box : Godot.StyleBox.StyleBox'Class;
      Rect      : Godot.Rect2);

   --  Draws a custom primitive. 1 point for a point, 2 points for a line, 3 points for a triangle, and 4 points
   --  for a quad. If 0 points or more than 4 points are specified, nothing will be drawn and an error message
   --  will be printed. The Points array is defined in local space. See also Draw_Line, Draw_Polyline,
   --  Draw_Polygon, and Draw_Rect.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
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

   --  Draws a solid polygon of any number of points, convex or concave. Unlike Draw_Colored_Polygon, each
   --  point's color can be changed individually. The Points array is defined in local space. See also
   --  Draw_Polyline and Draw_Polyline_Colors. If you need more flexibility (such as being able to use bones),
   --  use RenderingServer.Canvas_Item_Add_Triangle_Array instead.
   --  Note: If you frequently redraw the same polygon with a large number of vertices, consider pre-calculating
   --  the triangulation with Geometry2D.Triangulate_Polygon and using Draw_Mesh, Draw_Multimesh, or
   --  RenderingServer.Canvas_Item_Add_Triangle_Array.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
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

   --  Draws a colored polygon of any number of points, convex or concave. The points in the Points array are
   --  defined in local space. Unlike Draw_Polygon, a single color must be specified for the whole polygon.
   --  Note: If you frequently redraw the same polygon with a large number of vertices, consider pre-calculating
   --  the triangulation with Geometry2D.Triangulate_Polygon and using Draw_Mesh, Draw_Multimesh, or
   --  RenderingServer.Canvas_Item_Add_Triangle_Array.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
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

   --  Draws Text using the specified Font at the Pos in local space (bottom-left corner using the baseline of
   --  the font). The text will have its color multiplied by Modulate. If Width is greater than or equal to 0,
   --  the text will be clipped if it exceeds the specified width. If Oversampling is greater than zero, it is
   --  used as font oversampling factor, otherwise viewport oversampling settings are used.
   --  Example: Draw "Hello world", using the project's default font:
   --
   --    draw_string(ThemeDB.fallback_font, Vector2(64, 64), "Hello world", HORIZONTAL_ALIGNMENT_LEFT, -1, ThemeDB.fallb
   --  ack_font_size)
   --
   --  See also Font.Draw_String.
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

   --  Breaks Text into lines and draws it using the specified Font at the Pos in local space. pos.x indicates
   --  the left side of the column of text (including the full Width even if the text is narrower, and regardless
   --  of Alignment); pos.y indicates the vertical position of the baseline of the first line of text. The text
   --  will have its color multiplied by Modulate. If Width is greater than or equal to 0, the text will be
   --  clipped if it exceeds the specified width. If Oversampling is greater than zero, it is used as font
   --  oversampling factor, otherwise viewport oversampling settings are used.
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

   --  Draws Text outline using the specified Font at the Pos in local space (bottom-left corner using the
   --  baseline of the font). The text will have its color multiplied by Modulate. If Width is greater than or
   --  equal to 0, the text will be clipped if it exceeds the specified width. If Oversampling is greater than
   --  zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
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

   --  Breaks Text to the lines and draws text outline using the specified Font at the Pos in local space
   --  (top-left corner). The text will have its color multiplied by Modulate. If Width is greater than or equal
   --  to 0, the text will be clipped if it exceeds the specified width. If Oversampling is greater than zero, it
   --  is used as font oversampling factor, otherwise viewport oversampling settings are used.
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

   --  Draws a string first character using a custom font. If Oversampling is greater than zero, it is used as
   --  font oversampling factor, otherwise viewport oversampling settings are used. Pos is defined in local
   --  space.
   procedure Draw_Char
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Char         : Godot.GString;
      Font_Size    : Integer := 16;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draws a string first character outline using a custom font. If Oversampling is greater than zero, it is
   --  used as font oversampling factor, otherwise viewport oversampling settings are used. Pos is defined in
   --  local space.
   procedure Draw_Char_Outline
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Char         : Godot.GString;
      Font_Size    : Integer := 16;
      Size         : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   --  Draws a Mesh in 2D, using the provided texture. See MeshInstance2D for related documentation. The
   --  Transform is defined in local space.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Mesh
     (Self       : Godot.CanvasItem.CanvasItem;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Texture    : Godot.Texture2D.Texture2D'Class;
      Transform  : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Modulate   : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   --  Draws a MultiMesh in 2D with the provided texture. See MultiMeshInstance2D for related documentation.
   --  Note: Styleboxes, textures, and meshes stored only inside local variables should not be used with this
   --  method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In
   --  GDScript, when the function with the local variables ends, the local variables get destroyed before the
   --  rendering takes place.
   procedure Draw_Multimesh
     (Self            : Godot.CanvasItem.CanvasItem;
      Multimesh_Value : Godot.MultiMesh.MultiMesh'Class;
      Texture         : Godot.Texture2D.Texture2D'Class);

   --  Sets a custom local transform for drawing via components. Anything drawn afterwards will be transformed by
   --  this.
   --  Note: FontFile.oversampling does not take Scale into account. This means that scaling up/down will cause
   --  bitmap fonts and rasterized (non-MSDF) dynamic fonts to appear blurry or pixelated. To ensure text remains
   --  crisp regardless of scale, you can enable MSDF font rendering by enabling
   --  ProjectSettings.gui/theme/default_font_multichannel_signed_distance_field (applies to the default project
   --  font only), or enabling Multichannel Signed Distance Field in the import options of a DynamicFont for
   --  custom fonts. On system fonts, SystemFont.multichannel_signed_distance_field can be enabled in the
   --  inspector.
   procedure Draw_Set_Transform
     (Self     : Godot.CanvasItem.CanvasItem;
      Position : Godot.Vector2;
      Rotation : Float := 0.0;
      Scale    : Godot.Vector2 := Godot.Vector2'(1.0, 1.0));

   --  Sets a custom local transform for drawing via matrix. Anything drawn afterwards will be transformed by
   --  this.
   procedure Draw_Set_Transform_Matrix (Self : Godot.CanvasItem.CanvasItem; Xform : Godot.Transform2D);

   --  Subsequent drawing commands will be ignored unless they fall within the specified animation slice. This is
   --  a faster way to implement animations that loop on background rather than redrawing constantly.
   procedure Draw_Animation_Slice
     (Self             : Godot.CanvasItem.CanvasItem;
      Animation_Length : Long_Float;
      Slice_Begin      : Long_Float;
      Slice_End        : Long_Float;
      Offset           : Long_Float := 0.0);

   --  After submitting all animations slices via Draw_Animation_Slice, this function can be used to revert
   --  drawing to its default state (all subsequent drawing commands will be visible). If you don't care about
   --  this particular use case, usage of this function after submitting the slices is not required.
   procedure Draw_End_Animation (Self : Godot.CanvasItem.CanvasItem);

   --  Returns the transform matrix of this CanvasItem.
   function Get_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   --  Returns the global transform matrix of this item, i.e. the combined transform up to the topmost CanvasItem
   --  node. The topmost item is a CanvasItem that either has no parent, has non-CanvasItem parent or it has
   --  top_level enabled.
   function Get_Global_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   --  Returns the transform from the local coordinate system of this CanvasItem to the Viewport's coordinate
   --  system.
   function Get_Global_Transform_With_Canvas (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   --  Returns the transform of this node, converted from its registered canvas's coordinate system to its
   --  viewport embedder's coordinate system. See also Viewport.Get_Final_Transform and Node.Get_Viewport.
   function Get_Viewport_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   --  Returns this node's viewport boundaries as a Rect2. See also Node.Get_Viewport.
   function Get_Viewport_Rect (Self : Godot.CanvasItem.CanvasItem) return Godot.Rect2;

   --  Returns the transform of this node, converted from its registered canvas's coordinate system to its
   --  viewport's coordinate system. See also Node.Get_Viewport.
   function Get_Canvas_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   --  Returns the transform of this CanvasItem in global screen coordinates (i.e. taking window position into
   --  account). Mostly useful for editor plugins.
   --  Equivalent to Get_Global_Transform_With_Canvas if the window is embedded (see
   --  Viewport.gui_embed_subwindows).
   function Get_Screen_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D;

   --  Returns the mouse's position in this CanvasItem using the local coordinate system of this CanvasItem.
   function Get_Local_Mouse_Position (Self : Godot.CanvasItem.CanvasItem) return Godot.Vector2;

   --  Returns mouse cursor's global position relative to the CanvasLayer that contains this node.
   --  Note: For screen-space coordinates (e.g. when using a non-embedded Popup), you can use
   --  DisplayServer.Mouse_Get_Position.
   function Get_Global_Mouse_Position (Self : Godot.CanvasItem.CanvasItem) return Godot.Vector2;

   --  Returns the RID of the World2D canvas where this node is registered to, used by the RenderingServer.
   function Get_Canvas (Self : Godot.CanvasItem.CanvasItem) return Godot.RID;

   --  Returns the CanvasLayer that contains this node, or null if the node is not in any CanvasLayer.
   function Get_Canvas_Layer_Node (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasLayer.CanvasLayer'Class;

   --  Returns the World2D this node is registered to.
   --  Usually, this is the same as this node's viewport (see Node.Get_Viewport and Viewport.Find_World_2d).
   function Get_World_2d (Self : Godot.CanvasItem.CanvasItem) return Godot.World2D.World2D'Class;

   --  The material applied to this CanvasItem.
   procedure Set_Material (Self : Godot.CanvasItem.CanvasItem; Material_Value : Godot.Material.Material'Class);

   --  The material applied to this CanvasItem.
   function Get_Material (Self : Godot.CanvasItem.CanvasItem) return Godot.Material.Material'Class;

   --  Set the value of a shader uniform for this instance only (per-instance uniform
   --  ($DOCS_URL/tutorials/shaders/shader_reference/shading_language.html#per-instance-uniforms)). See also
   --  ShaderMaterial.Set_Shader_Parameter to assign a uniform on all instances using the same ShaderMaterial.
   --  Note: For a shader uniform to be assignable on a per-instance basis, it must be defined with instance
   --  uniform ... rather than uniform ... in the shader code.
   --  Note: Name is case-sensitive and must match the name of the uniform in the code exactly (not the
   --  capitalized name in the inspector).
   procedure Set_Instance_Shader_Parameter
     (Self  : Godot.CanvasItem.CanvasItem;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Get the value of a shader parameter as set on this instance.
   function Get_Instance_Shader_Parameter
     (Self : Godot.CanvasItem.CanvasItem;
      Name : Godot.StringName) return Godot.Variant;

   --  If true, the parent CanvasItem's material is used as this node's material.
   procedure Set_Use_Parent_Material (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   --  If true, the parent CanvasItem's material is used as this node's material.
   function Get_Use_Parent_Material (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  If true, the node will receive NOTIFICATION_LOCAL_TRANSFORM_CHANGED whenever its local transform changes.
   --  Note: Many canvas items such as Bone2D or CollisionShape2D automatically enable this in order to function
   --  correctly.
   procedure Set_Notify_Local_Transform (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   --  Returns true if the node receives NOTIFICATION_LOCAL_TRANSFORM_CHANGED whenever its local transform
   --  changes. This is enabled with Set_Notify_Local_Transform.
   function Is_Local_Transform_Notification_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  If true, the node will receive NOTIFICATION_TRANSFORM_CHANGED whenever its global transform changes.
   --  Note: Many canvas items such as Camera2D or Light2D automatically enable this in order to function
   --  correctly.
   procedure Set_Notify_Transform (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean);

   --  Returns true if the node receives NOTIFICATION_TRANSFORM_CHANGED whenever its global transform changes.
   --  This is enabled with Set_Notify_Transform.
   function Is_Transform_Notification_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean;

   --  Forces the node's transform to update. Fails if the node is not inside the tree. See also Get_Transform.
   --  Note: For performance reasons, transform changes are usually accumulated and applied once at the end of
   --  the frame. The update propagates through CanvasItem children, as well. Therefore, use this method only
   --  when you need an up-to-date transform (such as during physics operations).
   procedure Force_Update_Transform (Self : Godot.CanvasItem.CanvasItem);

   --  Transforms Viewport_Point from the viewport's coordinates to this node's local coordinates.
   --  For the opposite operation, use Get_Global_Transform_With_Canvas.
   --
   --    var viewport_point = get_global_transform_with_canvas() * local_point
   function Make_Canvas_Position_Local
     (Self           : Godot.CanvasItem.CanvasItem;
      Viewport_Point : Godot.Vector2) return Godot.Vector2;

   --  Returns a copy of the given Event with its coordinates converted from global space to this CanvasItem's
   --  local space. If not possible, returns the same InputEvent unchanged.
   function Make_Input_Local
     (Self  : Godot.CanvasItem.CanvasItem;
      Event : Godot.InputEvent.InputEvent'Class) return Godot.InputEvent.InputEvent'Class;

   --  The rendering layer in which this CanvasItem is rendered by Viewport nodes. A Viewport will render a
   --  CanvasItem if it and all its parents share a layer with the Viewport's canvas cull mask. For an easier way
   --  to change this value from a script, see Set_Visibility_Layer_Bit.
   --  Note: A CanvasItem does not inherit its parents' visibility layers. This means that if a parent CanvasItem
   --  does not have all the same layers as its child, the child may not be visible even if both the parent and
   --  child have visible set to true. For example, if a parent has layer 1 and a child has layer 2, the child
   --  will not be visible in a Viewport with the canvas cull mask set to layer 1 or 2 (see
   --  Viewport.canvas_cull_mask). To ensure that both the parent and child are visible, the parent must have
   --  both layers 1 and 2, or the child must have top_level set to true.
   procedure Set_Visibility_Layer (Self : Godot.CanvasItem.CanvasItem; Layer : Interfaces.Unsigned_32);

   --  The rendering layer in which this CanvasItem is rendered by Viewport nodes. A Viewport will render a
   --  CanvasItem if it and all its parents share a layer with the Viewport's canvas cull mask. For an easier way
   --  to change this value from a script, see Set_Visibility_Layer_Bit.
   --  Note: A CanvasItem does not inherit its parents' visibility layers. This means that if a parent CanvasItem
   --  does not have all the same layers as its child, the child may not be visible even if both the parent and
   --  child have visible set to true. For example, if a parent has layer 1 and a child has layer 2, the child
   --  will not be visible in a Viewport with the canvas cull mask set to layer 1 or 2 (see
   --  Viewport.canvas_cull_mask). To ensure that both the parent and child are visible, the parent must have
   --  both layers 1 and 2, or the child must have top_level set to true.
   function Get_Visibility_Layer (Self : Godot.CanvasItem.CanvasItem) return Interfaces.Unsigned_32;

   --  Set/clear individual bits on the rendering visibility layer (Layer is between 0 and 31). This simplifies
   --  editing this CanvasItem's visibility layer compared to assigning the visibility_layer property directly.
   procedure Set_Visibility_Layer_Bit
     (Self    : Godot.CanvasItem.CanvasItem;
      Layer   : Interfaces.Unsigned_32;
      Enabled : Boolean);

   --  Returns true if the layer at the given index is set in visibility_layer.
   function Get_Visibility_Layer_Bit
     (Self  : Godot.CanvasItem.CanvasItem;
      Layer : Interfaces.Unsigned_32) return Boolean;

   --  The filtering mode used to render this CanvasItem's texture(s).
   procedure Set_Texture_Filter (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.TextureFilter);

   --  The filtering mode used to render this CanvasItem's texture(s).
   function Get_Texture_Filter (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.TextureFilter;

   --  The repeating mode used to render this CanvasItem's texture(s). It affects what happens when the texture
   --  is sampled outside its extents, for example by setting a Sprite2D.region_rect that is larger than the
   --  texture or assigning Polygon2D UV points outside the texture.
   --  Note: TextureRect is not affected by texture_repeat, as it uses its own texture repeating implementation.
   procedure Set_Texture_Repeat (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.TextureRepeat);

   --  The repeating mode used to render this CanvasItem's texture(s). It affects what happens when the texture
   --  is sampled outside its extents, for example by setting a Sprite2D.region_rect that is larger than the
   --  texture or assigning Polygon2D UV points outside the texture.
   --  Note: TextureRect is not affected by texture_repeat, as it uses its own texture repeating implementation.
   function Get_Texture_Repeat (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.TextureRepeat;

   --  The mode in which this node clips its children, acting as a mask.
   --  Note: Clipping nodes cannot be nested or placed within a CanvasGroup. If an ancestor of this node clips
   --  its children or is a CanvasGroup, then this node's clip mode should be set to CLIP_CHILDREN_DISABLED to
   --  avoid unexpected behavior.
   procedure Set_Clip_Children_Mode (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.ClipChildrenMode);

   --  The mode in which this node clips its children, acting as a mask.
   --  Note: Clipping nodes cannot be nested or placed within a CanvasGroup. If an ancestor of this node clips
   --  its children or is a CanvasGroup, then this node's clip mode should be set to CLIP_CHILDREN_DISABLED to
   --  avoid unexpected behavior.
   function Get_Clip_Children_Mode (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.ClipChildrenMode;

   --  If enabled, oversampling for this CanvasItem is automatically adjusted with scale. This makes fonts and
   --  DPITexture images automatically re-render to match the actual scale they are drawn at, for crisper
   --  visuals. This has a performance impact on the CPU every time the node's scale changes, so it is disabled
   --  by default.
   --  Note: For Control nodes with Control.offset_transform_enabled set to true, scale-based oversampling is
   --  only effective if Control.offset_transform_visual_only is false. This ensures there is no performance
   --  overhead when using visual-only offset transforms (as often used in animations).
   procedure Set_Oversampling_With_Scale
     (Self    : Godot.CanvasItem.CanvasItem;
      Enabled : Godot.CanvasItem.OversamplingWithScale);

   --  If enabled, oversampling for this CanvasItem is automatically adjusted with scale. This makes fonts and
   --  DPITexture images automatically re-render to match the actual scale they are drawn at, for crisper
   --  visuals. This has a performance impact on the CPU every time the node's scale changes, so it is disabled
   --  by default.
   --  Note: For Control nodes with Control.offset_transform_enabled set to true, scale-based oversampling is
   --  only effective if Control.offset_transform_visual_only is false. This ensures there is no performance
   --  overhead when using visual-only offset transforms (as often used in animations).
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
      --  or by the engine).
      --  Corresponds to the NOTIFICATION_DRAW notification in Object.Notification.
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
        (Extended, Name, "CanvasItem", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CanvasItem;
