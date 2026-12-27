--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Font;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;
limited with Godot.RichTextEffect;
limited with Godot.TextServer;
limited with Godot.Texture2D;
limited with Godot.VScrollBar;

package Godot.RichTextLabel is

   --  A control for displaying text that can contain different font styles, images, and basic formatting.
   --
   --  A control for displaying text that can contain custom fonts, images, and basic formatting. RichTextLabel
   --  manages these as an internal tag stack. It also adapts itself to given width/heights.
   --  Note: Newline, Push_Paragraph, "\n", "\r\n", the p tag, and alignment tags start a new paragraph. Each
   --  paragraph is processed independently, in its own BiDi context. If you want to force line wrapping within a
   --  paragraph, any other line breaking character can be used, for example, Form Feed (U+000C), Next Line
   --  (U+0085), Line Separator (U+2028).
   --  Note: Assignments to text clear the tag stack and reconstruct it from the property's contents. Any edits
   --  made to text will erase previous edits made from other manual sources such as Append_Text and the push_* /
   --  Pop methods.
   --  Note: RichTextLabel doesn't support entangled BBCode tags. For example, instead of using [code
   --  skip-lint]boldbold italicitalic[/code], use [code skip-lint]boldbold italicitalic[/code].
   --  Note: push_*/pop_* functions won't affect BBCode.
   --  Note: While bbcode_enabled is enabled, alignment tags such as [code skip-lint][/code] will take priority
   --  over the horizontal_alignment setting which determines the default text alignment.
   type RichTextLabel is new Godot.Control.Control with null record;

   type ListType is
      --  Each list item has a number marker.
     (LIST_NUMBERS,
      --  Each list item has a letter marker.
      LIST_LETTERS,
      --  Each list item has a Roman numeral marker.
      LIST_ROMAN,
      --  Each list item has a filled circle marker.
      LIST_DOTS);
   for ListType use
     (LIST_NUMBERS => 0,
      LIST_LETTERS => 1,
      LIST_ROMAN => 2,
      LIST_DOTS => 3);
   for ListType'Size use 64;

   type MenuItems is
      --  Copies the selected text.
     (MENU_COPY,
      --  Selects the whole RichTextLabel text.
      MENU_SELECT_ALL,
      --  Represents the size of the MenuItems enum.
      MENU_MAX);
   for MenuItems use
     (MENU_COPY => 0,
      MENU_SELECT_ALL => 1,
      MENU_MAX => 2);
   for MenuItems'Size use 64;

   type MetaUnderline is
      --  The meta tag does not display an underline, even if meta_underlined is true.
     (META_UNDERLINE_NEVER,
      --  If meta_underlined is true, the meta tag always displays an underline.
      META_UNDERLINE_ALWAYS,
      --  If meta_underlined is true, the meta tag displays an underline when hovered by the mouse cursor.
      META_UNDERLINE_ON_HOVER);
   for MetaUnderline use
     (META_UNDERLINE_NEVER => 0,
      META_UNDERLINE_ALWAYS => 1,
      META_UNDERLINE_ON_HOVER => 2);
   for MetaUnderline'Size use 64;

   type ImageUpdateMask is new Interfaces.Unsigned_64;
   --  If this bit is set, Update_Image changes image texture.
   UPDATE_TEXTURE    : constant ImageUpdateMask := 1;
   --  If this bit is set, Update_Image changes image size.
   UPDATE_SIZE       : constant ImageUpdateMask := 2;
   --  If this bit is set, Update_Image changes image color.
   UPDATE_COLOR      : constant ImageUpdateMask := 4;
   --  If this bit is set, Update_Image changes image inline alignment.
   UPDATE_ALIGNMENT  : constant ImageUpdateMask := 8;
   --  If this bit is set, Update_Image changes image texture region.
   UPDATE_REGION     : constant ImageUpdateMask := 16;
   --  If this bit is set, Update_Image changes image padding.
   UPDATE_PAD        : constant ImageUpdateMask := 32;
   --  If this bit is set, Update_Image changes image tooltip.
   UPDATE_TOOLTIP    : constant ImageUpdateMask := 64;
   --  If this bit is set, Update_Image changes the units used to calculate image size.
   UPDATE_WIDTH_UNIT : constant ImageUpdateMask := 128;

   type ResourceAccessFlag is new Interfaces.Unsigned_64;
   --  Allows accessing files under the Resource path (res://).
   RESOURCE_ACCESS_RESOURCES  : constant ResourceAccessFlag := 1;
   --  Allows accessing files under the user data path (user://).
   RESOURCE_ACCESS_USERDATA   : constant ResourceAccessFlag := 2;
   --  Allows accessing files on the whole local file system.
   RESOURCE_ACCESS_FILESYSTEM : constant ResourceAccessFlag := 4;
   --  Allows accessing named pipes (pipe://).
   RESOURCE_ACCESS_PIPE       : constant ResourceAccessFlag := 8;
   --  Allows accessing files on network shares.
   RESOURCE_ACCESS_NETWORK    : constant ResourceAccessFlag := 16;

   type ImageUnit is
      --  Image size is given in pixels.
     (IMAGE_UNIT_PIXEL,
      --  Image size is given as a percentage of the RichTextLabel's width.
      IMAGE_UNIT_PERCENT,
      --  Image size is given as a multiplier of the surrounding font size.
      IMAGE_UNIT_EM);
   for ImageUnit use
     (IMAGE_UNIT_PIXEL => 0,
      IMAGE_UNIT_PERCENT => 1,
      IMAGE_UNIT_EM => 2);
   for ImageUnit'Size use 64;

   --  A new RichTextLabel, like RichTextLabel.new () in GDScript.
   function Create return RichTextLabel'Class;

   --  Returns the text without BBCode mark-up.
   function Get_Parsed_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   --  Adds raw non-BBCode-parsed text to the tag stack.
   procedure Add_Text (Self : Godot.RichTextLabel.RichTextLabel; Text : Godot.GString);

   --  The label's text in BBCode format. Is not representative of manual modifications to the internal tag
   --  stack. Erases changes made by other methods when edited.
   --  Note: If bbcode_enabled is true, it is recommended not to use the += operator with text (e.g., text +=
   --  "some string") as it replaces the whole text and can cause slowdowns. It will also erase all BBCode that
   --  was added to the stack using the push_* methods. Use Append_Text for adding text instead, unless you
   --  absolutely need to close a tag that was opened in an earlier method call.
   procedure Set_Text (Self : Godot.RichTextLabel.RichTextLabel; Text : Godot.GString);

   --  Adds a horizontal rule that can be used to separate content.
   --  If Width_In_Percent is set, Width values are percentages of the control width instead of pixels.
   --  If Height_In_Percent is set, Height values are percentages of the control width instead of pixels.
   procedure Add_Hr
     (Self              : Godot.RichTextLabel.RichTextLabel;
      Width             : Integer := 90;
      Height            : Integer := 2;
      Color_Value       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Alignment         : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_CENTER;
      Width_In_Percent  : Boolean := True;
      Height_In_Percent : Boolean := False);

   --  Adds an image's opening and closing tags to the tag stack, optionally providing a Width and Height to
   --  resize the image, a Color to tint the image and a Region to only use parts of the image.
   --  If Width or Height is set to 0, the image size will be adjusted in order to keep the original aspect
   --  ratio.
   --  If Width and Height are not set, but Region is, the region's rect will be used.
   --  Key is an optional identifier, that can be used to modify the image via Update_Image.
   --  If Pad is set, and the image is smaller than the size specified by Width and Height, the image padding is
   --  added to match the size instead of upscaling.
   --  Parameters Width_Unit and Height_Unit determine the units used to calculate the image width and height,
   --  respectively.
   --  Alt_Text is used as the image description for assistive apps.
   procedure Add_Image
     (Self         : Godot.RichTextLabel.RichTextLabel;
      Image        : Godot.Texture2D.Texture2D'Class;
      Width        : Float := 0.0;
      Height       : Float := 0.0;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Region       : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Key          : Godot.Variant := Godot.NIL;
      Pad          : Boolean := False;
      Tooltip      : Godot.GString := "";
      Width_Unit   : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL;
      Height_Unit  : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL;
      Alt_Text     : Godot.GString := "");

   --  Updates the existing images with the key Key. Only properties specified by Mask bits are updated. See
   --  Add_Image.
   procedure Update_Image
     (Self         : Godot.RichTextLabel.RichTextLabel;
      Key          : Godot.Variant;
      Mask         : Godot.RichTextLabel.ImageUpdateMask;
      Image        : Godot.Texture2D.Texture2D'Class;
      Width        : Float := 0.0;
      Height       : Float := 0.0;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Region       : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Pad          : Boolean := False;
      Tooltip      : Godot.GString := "";
      Width_Unit   : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL;
      Height_Unit  : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL);

   --  Adds a newline tag to the tag stack.
   procedure Newline (Self : Godot.RichTextLabel.RichTextLabel);

   --  Removes a paragraph of content from the label. Returns true if the paragraph exists.
   --  The Paragraph argument is the index of the paragraph to remove, it can take values in the interval [0,
   --  get_paragraph_count() - 1].
   --  If No_Invalidate is set to true, the cache for the subsequent paragraphs is not invalidated. Use it for
   --  faster updates if the deleted paragraph is fully self-contained (has no unclosed tags), or this call is
   --  part of a complex edit operation and Invalidate_Paragraph will be called at the end of the operation.
   function Remove_Paragraph
     (Self          : Godot.RichTextLabel.RichTextLabel;
      Paragraph     : Integer;
      No_Invalidate : Boolean := False) return Boolean;

   --  Invalidates Paragraph and all subsequent paragraphs cache.
   function Invalidate_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer) return Boolean;

   --  Adds a [code skip-lint][/code] tag to the tag stack. Overrides default fonts for its duration.
   --  Passing 0 to Font_Size will use the existing default font size.
   procedure Push_Font
     (Self       : Godot.RichTextLabel.RichTextLabel;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer := 0);

   --  Adds a [code skip-lint][/code] tag to the tag stack. Overrides default font size for its duration.
   procedure Push_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Font_Size : Integer);

   --  Adds a [code skip-lint][/code] tag with a normal font to the tag stack.
   procedure Push_Normal (Self : Godot.RichTextLabel.RichTextLabel);

   --  Adds a [code skip-lint][/code] tag with a bold font to the tag stack. This is the same as adding a [code
   --  skip-lint][/code] tag if not currently in a [code skip-lint][/code] tag.
   procedure Push_Bold (Self : Godot.RichTextLabel.RichTextLabel);

   --  Adds a [code skip-lint][/code] tag with a bold italics font to the tag stack.
   procedure Push_Bold_Italics (Self : Godot.RichTextLabel.RichTextLabel);

   --  Adds a [code skip-lint][/code] tag with an italics font to the tag stack. This is the same as adding an
   --  [code skip-lint][/code] tag if not currently in a [code skip-lint][/code] tag.
   procedure Push_Italics (Self : Godot.RichTextLabel.RichTextLabel);

   --  Adds a [code skip-lint][/code] tag with a monospace font to the tag stack.
   procedure Push_Mono (Self : Godot.RichTextLabel.RichTextLabel);

   --  Adds a [code skip-lint][/code] tag to the tag stack.
   procedure Push_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color);

   --  Adds a [code skip-lint][outline_size][/code] tag to the tag stack. Overrides default text outline size for
   --  its duration.
   procedure Push_Outline_Size (Self : Godot.RichTextLabel.RichTextLabel; Outline_Size : Integer);

   --  Adds a [code skip-lint][outline_color][/code] tag to the tag stack. Adds text outline for its duration.
   procedure Push_Outline_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color);

   --  Adds a [code skip-lint][p][/code] tag to the tag stack.
   procedure Push_Paragraph
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Alignment           : Godot.Global_Scope.HorizontalAlignment;
      Base_Direction      : Godot.Control.TextDirection := Godot.Control.TEXT_DIRECTION_AUTO;
      Language            : Godot.GString := "";
      St_Parser           : Godot.TextServer.StructuredTextParser;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Tab_Stops           : Godot.PackedFloat32Array := Godot.Empty);

   --  Push_Paragraph with Justification_Flags, St_Parser at their defaults.
   procedure Push_Paragraph
     (Self           : Godot.RichTextLabel.RichTextLabel;
      Alignment      : Godot.Global_Scope.HorizontalAlignment;
      Base_Direction : Godot.Control.TextDirection := Godot.Control.TEXT_DIRECTION_AUTO;
      Language       : Godot.GString := "";
      Tab_Stops      : Godot.PackedFloat32Array := Godot.Empty);

   --  Adds an [code skip-lint][indent][/code] tag to the tag stack. Multiplies Level by current tab_size to
   --  determine new margin length.
   procedure Push_Indent (Self : Godot.RichTextLabel.RichTextLabel; Level : Integer);

   --  Adds [code skip-lint][ol][/code] or [code skip-lint][ul][/code] tag to the tag stack. Multiplies Level by
   --  current tab_size to determine new margin length.
   procedure Push_List
     (Self       : Godot.RichTextLabel.RichTextLabel;
      Level      : Integer;
      Type_Value : Godot.RichTextLabel.ListType;
      Capitalize : Boolean;
      Bullet     : Godot.GString := "•");

   --  Adds a meta tag to the tag stack. Similar to the BBCode [code skip-lint]{text} (something)[/code], but
   --  supports non-String metadata types.
   --  If meta_underlined is true, meta tags display an underline. This behavior can be customized with
   --  Underline_Mode.
   --  Note: Meta tags do nothing by default when clicked. To assign behavior when clicked, connect meta_clicked
   --  to a function that is called when the meta tag is clicked.
   procedure Push_Meta
     (Self           : Godot.RichTextLabel.RichTextLabel;
      Data           : Godot.Variant;
      Underline_Mode : Godot.RichTextLabel.MetaUnderline := Godot.RichTextLabel.META_UNDERLINE_ALWAYS;
      Tooltip        : Godot.GString := "");

   --  Adds a [code skip-lint][hint][/code] tag to the tag stack. Same as BBCode [code
   --  skip-lint][hint=something]{text}[/hint][/code].
   procedure Push_Hint (Self : Godot.RichTextLabel.RichTextLabel; Description : Godot.GString);

   --  Adds language code used for text shaping algorithm and Open-Type font features.
   procedure Push_Language (Self : Godot.RichTextLabel.RichTextLabel; Language : Godot.GString);

   --  Adds a [code skip-lint][/code] tag to the tag stack. If Color's alpha value is 0.0, the current font's
   --  color with its alpha multiplied by underline_alpha is used.
   procedure Push_Underline
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Color_Value : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0));

   --  Adds a [code skip-lint][/code] tag to the tag stack. If Color's alpha value is 0.0, the current font's
   --  color with its alpha multiplied by strikethrough_alpha is used.
   procedure Push_Strikethrough
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Color_Value : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0));

   --  Adds a [code skip-lint][table=columns,inline_align][/code] tag to the tag stack. Use
   --  Set_Table_Column_Expand to set column expansion ratio. Use Push_Cell to add cells. Name is used as the
   --  table name for assistive apps.
   procedure Push_Table
     (Self         : Godot.RichTextLabel.RichTextLabel;
      Columns      : Integer;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_TOP_TO;
      Align_To_Row : Integer := -1;
      Name         : Godot.GString := "");

   --  Adds a [code skip-lint][dropcap][/code] tag to the tag stack. Drop cap (dropped capital) is a decorative
   --  element at the beginning of a paragraph that is larger than the rest of the text.
   procedure Push_Dropcap
     (Self            : Godot.RichTextLabel.RichTextLabel;
      String          : Godot.GString;
      Font_Value      : Godot.Font.Font'Class;
      Size            : Integer;
      Dropcap_Margins : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Color_Value     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline_Size    : Integer := 0;
      Outline_Color   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0));

   --  Edits the selected column's expansion options. If Expand is true, the column expands in proportion to its
   --  expansion ratio versus the other columns' ratios.
   --  For example, 2 columns with ratios 3 and 4 plus 70 pixels in available width would expand 30 and 40
   --  pixels, respectively.
   --  If Expand is false, the column will not contribute to the total ratio.
   procedure Set_Table_Column_Expand
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Column : Integer;
      Expand : Boolean;
      Ratio  : Integer := 1;
      Shrink : Boolean := True);

   --  Sets table column name for assistive apps.
   procedure Set_Table_Column_Name
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Column : Integer;
      Name   : Godot.GString);

   --  Sets the color of a table cell. Separate colors for alternating rows can be specified.
   procedure Set_Cell_Row_Background_Color
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Odd_Row_Bg  : Godot.Color;
      Even_Row_Bg : Godot.Color);

   --  Sets the color of a table cell's border.
   procedure Set_Cell_Border_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color);

   --  Sets minimum and maximum size overrides for a table cell.
   procedure Set_Cell_Size_Override
     (Self     : Godot.RichTextLabel.RichTextLabel;
      Min_Size : Godot.Vector2;
      Max_Size : Godot.Vector2);

   --  Sets inner padding of a table cell.
   procedure Set_Cell_Padding (Self : Godot.RichTextLabel.RichTextLabel; Padding : Godot.Rect2);

   --  Adds a [code skip-lint][cell][/code] tag to the tag stack. Must be inside a [code skip-lint][table][/code]
   --  tag. See Push_Table for details. Use Set_Table_Column_Expand to set column expansion ratio,
   --  Set_Cell_Border_Color to set cell border, Set_Cell_Row_Background_Color to set cell background,
   --  Set_Cell_Size_Override to override cell size, and Set_Cell_Padding to set padding.
   procedure Push_Cell (Self : Godot.RichTextLabel.RichTextLabel);

   --  Adds a [code skip-lint][fgcolor][/code] tag to the tag stack.
   --  Note: The foreground color has padding applied by default, which is controlled using
   --  text_highlight_h_padding and text_highlight_v_padding. This can lead to overlapping highlights if
   --  foreground colors are placed on neighboring lines/columns, so consider setting those theme items to 0 if
   --  you want to avoid this.
   procedure Push_Fgcolor (Self : Godot.RichTextLabel.RichTextLabel; Fgcolor : Godot.Color);

   --  Adds a [code skip-lint][bgcolor][/code] tag to the tag stack.
   --  Note: The background color has padding applied by default, which is controlled using
   --  text_highlight_h_padding and text_highlight_v_padding. This can lead to overlapping highlights if
   --  background colors are placed on neighboring lines/columns, so consider setting those theme items to 0 if
   --  you want to avoid this.
   procedure Push_Bgcolor (Self : Godot.RichTextLabel.RichTextLabel; Bgcolor : Godot.Color);

   --  Adds a custom effect tag to the tag stack. The effect does not need to be in custom_effects. The
   --  environment is directly passed to the effect.
   procedure Push_Customfx
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Effect : Godot.RichTextEffect.RichTextEffect'Class;
      Env    : Godot.Dictionary);

   --  Adds a context marker to the tag stack. See Pop_Context.
   procedure Push_Context (Self : Godot.RichTextLabel.RichTextLabel);

   --  Terminates tags opened after the last Push_Context call (including context marker), or all tags if there's
   --  no context marker on the stack.
   procedure Pop_Context (Self : Godot.RichTextLabel.RichTextLabel);

   --  Terminates the current tag. Use after push_* methods to close BBCodes manually. Does not need to follow
   --  add_* methods.
   procedure Pop (Self : Godot.RichTextLabel.RichTextLabel);

   --  Terminates all tags opened by push_* methods.
   procedure Pop_All (Self : Godot.RichTextLabel.RichTextLabel);

   --  Clears the tag stack, causing the label to display nothing.
   --  Note: This method does not affect text, and its contents will show again if the label is redrawn. However,
   --  setting text to an empty String also clears the stack.
   procedure Clear (Self : Godot.RichTextLabel.RichTextLabel);

   --  Set BiDi algorithm override for the structured text.
   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Parser : Godot.TextServer.StructuredTextParser);

   --  Set BiDi algorithm override for the structured text.
   function Get_Structured_Text_Bidi_Override
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.StructuredTextParser;

   --  Set additional options for BiDi override.
   procedure Set_Structured_Text_Bidi_Override_Options
     (Self : Godot.RichTextLabel.RichTextLabel;
      Args : Godot.GArray);

   --  Set additional options for BiDi override.
   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GArray;

   --  Base text writing direction.
   procedure Set_Text_Direction (Self : Godot.RichTextLabel.RichTextLabel; Direction : Godot.Control.TextDirection);

   --  Base text writing direction.
   function Get_Text_Direction (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Control.TextDirection;

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   procedure Set_Language (Self : Godot.RichTextLabel.RichTextLabel; Language : Godot.GString);

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   function Get_Language (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   procedure Set_Horizontal_Alignment
     (Self      : Godot.RichTextLabel.RichTextLabel;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   function Get_Horizontal_Alignment
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Global_Scope.HorizontalAlignment;

   --  Controls the text's vertical alignment. Supports top, center, bottom, and fill.
   procedure Set_Vertical_Alignment
     (Self      : Godot.RichTextLabel.RichTextLabel;
      Alignment : Godot.Global_Scope.VerticalAlignment);

   --  Controls the text's vertical alignment. Supports top, center, bottom, and fill.
   function Get_Vertical_Alignment
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Global_Scope.VerticalAlignment;

   --  Line fill alignment rules.
   procedure Set_Justification_Flags
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   --  Line fill alignment rules.
   function Get_Justification_Flags
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.JustificationFlag;

   --  Aligns text to the given tab-stops.
   procedure Set_Tab_Stops (Self : Godot.RichTextLabel.RichTextLabel; Tab_Stops : Godot.PackedFloat32Array);

   --  Aligns text to the given tab-stops.
   function Get_Tab_Stops (Self : Godot.RichTextLabel.RichTextLabel) return Godot.PackedFloat32Array;

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle.
   --  Note: RichTextLabels with autowrapping and fit_content enabled must have a custom maximum width configured
   --  to work correctly, either through the RichTextLabel's own Control.custom_maximum_size or as a result of a
   --  propagated maximum size from a parent Control with Control.propagate_maximum_size enabled.
   procedure Set_Autowrap_Mode
     (Self          : Godot.RichTextLabel.RichTextLabel;
      Autowrap_Mode : Godot.TextServer.AutowrapMode);

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle.
   --  Note: RichTextLabels with autowrapping and fit_content enabled must have a custom maximum width configured
   --  to work correctly, either through the RichTextLabel's own Control.custom_maximum_size or as a result of a
   --  propagated maximum size from a parent Control with Control.propagate_maximum_size enabled.
   function Get_Autowrap_Mode (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.AutowrapMode;

   --  Autowrap space trimming flags. See TextServer.BREAK_TRIM_START_EDGE_SPACES and
   --  TextServer.BREAK_TRIM_END_EDGE_SPACES for more info.
   procedure Set_Autowrap_Trim_Flags
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag);

   --  Autowrap space trimming flags. See TextServer.BREAK_TRIM_START_EDGE_SPACES and
   --  TextServer.BREAK_TRIM_END_EDGE_SPACES for more info.
   function Get_Autowrap_Trim_Flags (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.LineBreakFlag;

   --  If true, the label underlines meta tags such as [code skip-lint]{text}[/code]. These tags can call a
   --  function when clicked if meta_clicked is connected to a function.
   procedure Set_Meta_Underline (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   --  If true, the label underlines meta tags such as [code skip-lint]{text}[/code]. These tags can call a
   --  function when clicked if meta_clicked is connected to a function.
   function Is_Meta_Underlined (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, the label underlines hint tags such as [code skip-lint][hint=description]{text}[/hint][/code].
   procedure Set_Hint_Underline (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   --  If true, the label underlines hint tags such as [code skip-lint][hint=description]{text}[/hint][/code].
   function Is_Hint_Underlined (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, the scrollbar is visible. Setting this to false does not block scrolling completely. See
   --  Scroll_To_Line.
   procedure Set_Scroll_Active (Self : Godot.RichTextLabel.RichTextLabel; Active : Boolean);

   --  If true, the scrollbar is visible. Setting this to false does not block scrolling completely. See
   --  Scroll_To_Line.
   function Is_Scroll_Active (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, the window scrolls to display the last visible line when visible_characters or visible_ratio is
   --  changed.
   procedure Set_Scroll_Follow_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel; Follow : Boolean);

   --  If true, the window scrolls to display the last visible line when visible_characters or visible_ratio is
   --  changed.
   function Is_Scroll_Following_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, the window scrolls down to display new content automatically.
   procedure Set_Scroll_Follow (Self : Godot.RichTextLabel.RichTextLabel; Follow : Boolean);

   --  If true, the window scrolls down to display new content automatically.
   function Is_Scroll_Following (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  Returns the vertical scrollbar.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their CanvasItem.visible property.
   function Get_V_Scroll_Bar (Self : Godot.RichTextLabel.RichTextLabel) return Godot.VScrollBar.VScrollBar'Class;

   --  Scrolls the window's top line to match Line.
   procedure Scroll_To_Line (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer);

   --  Scrolls the window's top line to match the first line of the Paragraph.
   procedure Scroll_To_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer);

   --  Scrolls to the beginning of the current selection.
   procedure Scroll_To_Selection (Self : Godot.RichTextLabel.RichTextLabel);

   --  The number of spaces associated with a single tab length. Does not affect \t in text tags, only indent
   --  tags.
   procedure Set_Tab_Size (Self : Godot.RichTextLabel.RichTextLabel; Spaces : Integer);

   --  The number of spaces associated with a single tab length. Does not affect \t in text tags, only indent
   --  tags.
   function Get_Tab_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  If true, the label's minimum size will be automatically updated to fit its content, matching the behavior
   --  of Label.
   --  Note: RichTextLabels with autowrapping and fit_content enabled must have a custom maximum width configured
   --  to work correctly, either through the RichTextLabel's own Control.custom_maximum_size or as a result of a
   --  propagated maximum size from a parent Control with Control.propagate_maximum_size enabled.
   procedure Set_Fit_Content (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   --  If true, the label's minimum size will be automatically updated to fit its content, matching the behavior
   --  of Label.
   --  Note: RichTextLabels with autowrapping and fit_content enabled must have a custom maximum width configured
   --  to work correctly, either through the RichTextLabel's own Control.custom_maximum_size or as a result of a
   --  propagated maximum size from a parent Control with Control.propagate_maximum_size enabled.
   function Is_Fit_Content_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, the text size will automatically shrink or grow to fit within the node's bounding rectangle. It
   --  will pick the largest font size between minimum_font_size and maximum_font_size that doesn't cause the
   --  text to be truncated.
   --  Font sizes that are overridden with the [code skip-lint][/code] tag are scaled relative to the theme font
   --  size. For example, if the theme font size is 16 and [code skip-lint][/code] is used with an automatic font
   --  size determined to be 32, text in the overridden block will be in size 48.
   procedure Set_Resize_Font_To_Fit (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   --  If true, the text size will automatically shrink or grow to fit within the node's bounding rectangle. It
   --  will pick the largest font size between minimum_font_size and maximum_font_size that doesn't cause the
   --  text to be truncated.
   --  Font sizes that are overridden with the [code skip-lint][/code] tag are scaled relative to the theme font
   --  size. For example, if the theme font size is 16 and [code skip-lint][/code] is used with an automatic font
   --  size determined to be 32, text in the overridden block will be in size 48.
   function Is_Resize_Font_To_Fit_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  The minimum font size used when resize_font_to_fit is enabled. Also determines the minimum vertical size
   --  of this RichTextLabel, potentially used by a parent Container. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   procedure Set_Minimum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Size : Integer);

   --  The minimum font size used when resize_font_to_fit is enabled. Also determines the minimum vertical size
   --  of this RichTextLabel, potentially used by a parent Container. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   function Get_Minimum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  The maximum font size used when resize_font_to_fit is enabled. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   procedure Set_Maximum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Size : Integer);

   --  The maximum font size used when resize_font_to_fit is enabled. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   function Get_Maximum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the font size that is currently used for rendering. When resize_font_to_fit is enabled, this
   --  returns the automatically calculated font size. Otherwise, it returns the theme font size.
   function Get_Rendered_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  If true, the label allows text selection.
   procedure Set_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   --  If true, the label allows text selection.
   function Is_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, a right-click displays the context menu.
   procedure Set_Context_Menu_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   --  If true, a right-click displays the context menu.
   function Is_Context_Menu_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, shortcut keys for context menu items are enabled, even if the context menu is disabled.
   procedure Set_Shortcut_Keys_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   --  If true, shortcut keys for context menu items are enabled, even if the context menu is disabled.
   function Is_Shortcut_Keys_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, the selected text will be deselected when focus is lost.
   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   --  If true, the selected text will be deselected when focus is lost.
   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, allow drag and drop of selected text.
   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   --  If true, allow drag and drop of selected text.
   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  Returns the current selection's first character index if a selection is active, -1 otherwise. Does not
   --  include BBCodes.
   function Get_Selection_From (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the current selection's last character index if a selection is active, -1 otherwise. Does not
   --  include BBCodes.
   function Get_Selection_To (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the current selection's vertical line offset if a selection is active, -1.0 otherwise.
   function Get_Selection_Line_Offset (Self : Godot.RichTextLabel.RichTextLabel) return Float;

   --  Selects all the text.
   --  If selection_enabled is false, no selection occurs.
   procedure Select_All (Self : Godot.RichTextLabel.RichTextLabel);

   --  Returns the current selection text. Does not include BBCodes.
   function Get_Selected_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   --  Clears the current selection.
   procedure Deselect (Self : Godot.RichTextLabel.RichTextLabel);

   --  The assignment version of Append_Text. Clears the tag stack and inserts the new content.
   procedure Parse_Bbcode (Self : Godot.RichTextLabel.RichTextLabel; Bbcode : Godot.GString);

   --  Parses Bbcode and adds tags to the tag stack as needed.
   --  Note: Using this method, you can't close a tag that was opened in a previous Append_Text call. This is
   --  done to improve performance, especially when updating large RichTextLabels since rebuilding the whole
   --  BBCode every time would be slower. If you absolutely need to close a tag in a future method call, append
   --  the text instead of using Append_Text.
   procedure Append_Text (Self : Godot.RichTextLabel.RichTextLabel; Bbcode : Godot.GString);

   --  The label's text in BBCode format. Is not representative of manual modifications to the internal tag
   --  stack. Erases changes made by other methods when edited.
   --  Note: If bbcode_enabled is true, it is recommended not to use the += operator with text (e.g., text +=
   --  "some string") as it replaces the whole text and can cause slowdowns. It will also erase all BBCode that
   --  was added to the stack using the push_* methods. Use Append_Text for adding text instead, unless you
   --  absolutely need to close a tag that was opened in an earlier method call.
   function Get_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   --  If threaded is enabled, returns true if the background thread has finished text processing, otherwise
   --  always returns true.
   function Is_Ready (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If threaded is enabled, returns true if the background thread has finished text processing, otherwise
   --  always returns true.
   function Is_Finished (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  If true, text processing is done in a background thread.
   procedure Set_Threaded (Self : Godot.RichTextLabel.RichTextLabel; Threaded : Boolean);

   --  If true, text processing is done in a background thread.
   function Is_Threaded (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  The delay after which the loading progress bar is displayed, in milliseconds. Set to -1 to disable the
   --  progress bar entirely.
   --  Note: The progress bar is displayed only if threaded is enabled.
   procedure Set_Progress_Bar_Delay (Self : Godot.RichTextLabel.RichTextLabel; Delay_Ms : Integer);

   --  The delay after which the loading progress bar is displayed, in milliseconds. Set to -1 to disable the
   --  progress bar entirely.
   --  Note: The progress bar is displayed only if threaded is enabled.
   function Get_Progress_Bar_Delay (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  The number of characters to display. If set to -1, all characters are displayed. This can be useful when
   --  animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_ratio accordingly.
   --  Note: Characters are counted as Unicode codepoints. A single visible grapheme may contain multiple
   --  codepoints (e.g. certain emoji use three codepoints). A single codepoint may contain two UTF-16
   --  characters, which are used in C# strings.
   procedure Set_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel; Amount : Integer);

   --  The number of characters to display. If set to -1, all characters are displayed. This can be useful when
   --  animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_ratio accordingly.
   --  Note: Characters are counted as Unicode codepoints. A single visible grapheme may contain multiple
   --  codepoints (e.g. certain emoji use three codepoints). A single codepoint may contain two UTF-16
   --  characters, which are used in C# strings.
   function Get_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  The clipping behavior when visible_characters or visible_ratio is set.
   function Get_Visible_Characters_Behavior
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.VisibleCharactersBehavior;

   --  The clipping behavior when visible_characters or visible_ratio is set.
   procedure Set_Visible_Characters_Behavior
     (Self     : Godot.RichTextLabel.RichTextLabel;
      Behavior : Godot.TextServer.VisibleCharactersBehavior);

   --  The fraction of characters to display, relative to the total number of characters (see
   --  Get_Total_Character_Count). If set to 1.0, all characters are displayed. If set to 0.5, only half of the
   --  characters are displayed. This can be useful when animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_characters accordingly.
   procedure Set_Visible_Ratio (Self : Godot.RichTextLabel.RichTextLabel; Ratio : Float);

   --  The fraction of characters to display, relative to the total number of characters (see
   --  Get_Total_Character_Count). If set to 1.0, all characters are displayed. If set to 0.5, only half of the
   --  characters are displayed. This can be useful when animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_characters accordingly.
   function Get_Visible_Ratio (Self : Godot.RichTextLabel.RichTextLabel) return Float;

   --  Returns the line number of the character position provided. Line and character numbers are both
   --  zero-indexed.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Character_Line (Self : Godot.RichTextLabel.RichTextLabel; Character : Integer) return Integer;

   --  Returns the paragraph number of the character position provided. Paragraph and character numbers are both
   --  zero-indexed.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Character_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Character : Integer) return Integer;

   --  Returns the total number of characters from text tags. Does not include BBCodes.
   function Get_Total_Character_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  If true, the label uses BBCode formatting.
   --  Note: This only affects the contents of text, not the tag stack.
   procedure Set_Use_Bbcode (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   --  If true, the label uses BBCode formatting.
   --  Note: This only affects the contents of text, not the tag stack.
   function Is_Using_Bbcode (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  Returns the total number of lines in the text. Wrapped text is counted as multiple lines.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Line_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the indexes of the first and last visible characters for the given Line, as a Vector2i.
   --  Note: If visible_characters_behavior is set to TextServer.VC_CHARS_BEFORE_SHAPING only visible wrapped
   --  lines are counted.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Line_Range (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Godot.Vector2i;

   --  Returns the number of visible lines.
   --  Note: This method returns a correct value only after the label has been drawn.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Visible_Line_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the total number of paragraphs (newlines or p tags in the tag stack's text tags). Considers
   --  wrapped text as one paragraph.
   function Get_Paragraph_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the number of visible paragraphs. A paragraph is considered visible if at least one of its lines
   --  is visible.
   --  Note: This method returns a correct value only after the label has been drawn.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Visible_Paragraph_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the height of the content.
   --  Note: This method always returns the full content size, and is not affected by visible_ratio and
   --  visible_characters. To get the visible content size, use Get_Visible_Content_Rect.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Content_Height (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the width of the content.
   --  Note: This method always returns the full content size, and is not affected by visible_ratio and
   --  visible_characters. To get the visible content size, use Get_Visible_Content_Rect.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Content_Width (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   --  Returns the height of the line found at the provided index.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Line_Height (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Integer;

   --  Returns the width of the line found at the provided index.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Line_Width (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Integer;

   --  Returns the bounding rectangle of the visible content.
   --  Note: This method returns a correct value only after the label has been drawn.
   --
   --    extends RichTextLabel
   --
   --    @export var background_panel: Panel
   --
   --    func _ready():
   --        await draw
   --        background_panel.position = get_visible_content_rect().position
   --        background_panel.size = get_visible_content_rect().size
   function Get_Visible_Content_Rect (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Rect2i;

   --  Returns the vertical offset of the line found at the provided index.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Line_Offset (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Float;

   --  Returns the vertical offset of the paragraph found at the provided index.
   --  Note: If threaded is enabled, this method returns a value for the loaded part of the document. Use
   --  Is_Finished or finished to determine whether the document is fully loaded.
   function Get_Paragraph_Offset (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer) return Float;

   --  Parses BBCode parameter Expressions into a dictionary.
   function Parse_Expressions_For_Values
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Expressions : Godot.PackedStringArray) return Godot.Dictionary;

   --  The currently installed custom effects. This is an array of RichTextEffects.
   --  To add a custom effect, it's more convenient to use Install_Effect.
   procedure Set_Effects (Self : Godot.RichTextLabel.RichTextLabel; Effects : Godot.GArray);

   --  The currently installed custom effects. This is an array of RichTextEffects.
   --  To add a custom effect, it's more convenient to use Install_Effect.
   function Get_Effects (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GArray;

   --  Installs a custom effect. This can also be done in the Inspector through the custom_effects property.
   --  Effect should be a valid RichTextEffect.
   --  Example: With the following script extending from RichTextEffect:
   --
   --    # effect.gd
   --    class_name MyCustomEffect
   --    extends RichTextEffect
   --
   --    var bbcode = "my_custom_effect"
   --
   --    # ...
   --
   --  The above effect can be installed in RichTextLabel from a script:
   --
   --    # rich_text_label.gd
   --    extends RichTextLabel
   --
   --    func _ready():
   --        install_effect(MyCustomEffect.new())
   --
   --        # Alternatively, if not using `class_name` in the script that extends RichTextEffect:
   --        install_effect(preload("res://effect.gd").new())
   procedure Install_Effect (Self : Godot.RichTextLabel.RichTextLabel; Effect : Godot.Variant);

   --  Reloads custom effects. Useful when custom_effects is modified manually.
   procedure Reload_Effects (Self : Godot.RichTextLabel.RichTextLabel);

   --  Returns the PopupMenu of this RichTextLabel. By default, this menu is displayed when right-clicking on the
   --  RichTextLabel.
   --  You can add custom menu items or remove standard ones. Make sure your IDs don't conflict with the standard
   --  ones (see MenuItems). For example:
   --
   --    func _ready():
   --        var menu = get_menu()
   --        # Remove "Select All" item.
   --        menu.remove_item(MENU_SELECT_ALL)
   --        # Add custom items.
   --        menu.add_separator()
   --        menu.add_item("Duplicate Text", MENU_MAX + 1)
   --        # Connect callback.
   --        menu.id_pressed.connect(_on_item_pressed)
   --
   --    func _on_item_pressed(id):
   --        if id == MENU_MAX + 1:
   --            add_text("\n" + get_parsed_text())
   --
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their Window.visible property.
   function Get_Menu (Self : Godot.RichTextLabel.RichTextLabel) return Godot.PopupMenu.PopupMenu'Class;

   --  Returns whether the menu is visible. Use this instead of get_menu().visible to improve performance (so the
   --  creation of the menu is avoided).
   function Is_Menu_Visible (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   --  Executes a given action as defined in the MenuItems enum.
   procedure Menu_Option (Self : Godot.RichTextLabel.RichTextLabel; Option : Integer);

   --  The set of locations BBCode is allowed to load resource files from.
   function Get_Resource_Access_Flags
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.RichTextLabel.ResourceAccessFlag;

   --  The set of locations BBCode is allowed to load resource files from.
   procedure Set_Resource_Access_Flags
     (Self  : Godot.RichTextLabel.RichTextLabel;
      Flags : Godot.RichTextLabel.ResourceAccessFlag);

   --  Make Extended, an Ada type derived from RichTextLabel, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RichTextLabel.RichTextLabel with private;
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
      --  Virtual method to be implemented by the user. Returns whether the given Point is inside this
      --  control. (Godot's _has_point; in full: Godot.Control.Extension)
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      --  User defined BiDi algorithm override function. (Godot's _structured_text_parser; in full:
      --  Godot.Control.Extension)
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      --  Virtual method to be implemented by the user. Returns the maximum size for this control. Alternative
      --  to custom_maximum_size for controlling maximum size via code. The actual maximum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_maximum_size; in full:
      --  Godot.Control.Extension)
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the minimum size for this control. Alternative
      --  to custom_minimum_size for controlling minimum size via code. The actual minimum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_minimum_size; in full:
      --  Godot.Control.Extension)
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the tooltip text for the position At_Position
      --  in the control's local coordinates, which will typically appear when the cursor is resting over this
      --  control. See Get_Tooltip. (Godot's _get_tooltip; in full: Godot.Control.Extension)
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      --  Return the auto-translation mode at the given At_Position. If not implemented, the
      --  tooltip_auto_translate_mode property will be used instead. (Godot's
      --  _get_tooltip_auto_translate_mode_at; in full: Godot.Control.Extension)
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      --  Godot calls this method to get data that can be dragged and dropped onto controls that expect drop
      --  data. Returns null if there is no data to drag. Controls that want to receive drop data should
      --  implement Can_Drop_Data and Drop_Data. At_Position is local to this control. Drag may be forced with
      --  Force_Drag. (Godot's _get_drag_data; in full: Godot.Control.Extension)
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      --  Godot calls this method to test if Data from a control's Get_Drag_Data can be dropped at
      --  At_Position. At_Position is local to this control. (Godot's _can_drop_data; in full:
      --  Godot.Control.Extension)
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      --  Godot calls this method to pass you the Data from a control's Get_Drag_Data result. Godot first
      --  calls Can_Drop_Data to test if Data is allowed to drop at At_Position where At_Position is local to
      --  this control. (Godot's _drop_data; in full: Godot.Control.Extension)
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      --  Virtual method to be implemented by the user. Returns a Control node that should be used as a
      --  tooltip instead of the default one. For_Text is the return value of Get_Tooltip. (Godot's
      --  _make_custom_tooltip; in full: Godot.Control.Extension)
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      --  Virtual method to be implemented by the user. Returns the cursor shape for the position At_Position
      --  in the control's local coordinates, which will typically be used while hovering over this control.
      --  See Get_Cursor_Shape. (Godot's _get_cursor_shape; in full: Godot.Control.Extension)
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      --  Return the description of the keyboard shortcuts and other contextual help for this control.
      --  (Godot's _accessibility_get_contextual_info; in full: Godot.Control.Extension)
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to return a human-readable description of the position of the child Node in the
      --  custom container, added to the accessibility_name. (Godot's _get_accessibility_container_name; in
      --  full: Godot.Control.Extension)
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      --  Virtual method to be implemented by the user. Override this method to handle and accept inputs on UI
      --  elements. See also Accept_Event. (Godot's _gui_input; in full: Godot.Control.Extension)
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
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
        (Extended, Name, "RichTextLabel", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RichTextLabel;
