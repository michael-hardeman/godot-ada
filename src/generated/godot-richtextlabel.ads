--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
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

   type RichTextLabel is new Godot.Control.Control with null record;

   type ListType is
     (LIST_NUMBERS,
      LIST_LETTERS,
      LIST_ROMAN,
      LIST_DOTS);
   for ListType use
     (LIST_NUMBERS => 0,
      LIST_LETTERS => 1,
      LIST_ROMAN => 2,
      LIST_DOTS => 3);
   for ListType'Size use 64;

   type MenuItems is
     (MENU_COPY,
      MENU_SELECT_ALL,
      MENU_MAX);
   for MenuItems use
     (MENU_COPY => 0,
      MENU_SELECT_ALL => 1,
      MENU_MAX => 2);
   for MenuItems'Size use 64;

   type MetaUnderline is
     (META_UNDERLINE_NEVER,
      META_UNDERLINE_ALWAYS,
      META_UNDERLINE_ON_HOVER);
   for MetaUnderline use
     (META_UNDERLINE_NEVER => 0,
      META_UNDERLINE_ALWAYS => 1,
      META_UNDERLINE_ON_HOVER => 2);
   for MetaUnderline'Size use 64;

   type ImageUpdateMask is new Interfaces.Unsigned_64;
   UPDATE_TEXTURE    : constant ImageUpdateMask := 1;
   UPDATE_SIZE       : constant ImageUpdateMask := 2;
   UPDATE_COLOR      : constant ImageUpdateMask := 4;
   UPDATE_ALIGNMENT  : constant ImageUpdateMask := 8;
   UPDATE_REGION     : constant ImageUpdateMask := 16;
   UPDATE_PAD        : constant ImageUpdateMask := 32;
   UPDATE_TOOLTIP    : constant ImageUpdateMask := 64;
   UPDATE_WIDTH_UNIT : constant ImageUpdateMask := 128;

   type ResourceAccessFlag is new Interfaces.Unsigned_64;
   RESOURCE_ACCESS_RESOURCES  : constant ResourceAccessFlag := 1;
   RESOURCE_ACCESS_USERDATA   : constant ResourceAccessFlag := 2;
   RESOURCE_ACCESS_FILESYSTEM : constant ResourceAccessFlag := 4;
   RESOURCE_ACCESS_PIPE       : constant ResourceAccessFlag := 8;
   RESOURCE_ACCESS_NETWORK    : constant ResourceAccessFlag := 16;

   type ImageUnit is
     (IMAGE_UNIT_PIXEL,
      IMAGE_UNIT_PERCENT,
      IMAGE_UNIT_EM);
   for ImageUnit use
     (IMAGE_UNIT_PIXEL => 0,
      IMAGE_UNIT_PERCENT => 1,
      IMAGE_UNIT_EM => 2);
   for ImageUnit'Size use 64;

   --  A new RichTextLabel, like RichTextLabel.new () in GDScript.
   function Create return RichTextLabel'Class;

   function Get_Parsed_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   procedure Add_Text (Self : Godot.RichTextLabel.RichTextLabel; Text : Godot.GString);

   procedure Set_Text (Self : Godot.RichTextLabel.RichTextLabel; Text : Godot.GString);

   procedure Add_Hr
     (Self              : Godot.RichTextLabel.RichTextLabel;
      Width             : Integer := 90;
      Height            : Integer := 2;
      Color_Value       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Alignment         : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_CENTER;
      Width_In_Percent  : Boolean := True;
      Height_In_Percent : Boolean := False);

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

   procedure Newline (Self : Godot.RichTextLabel.RichTextLabel);

   function Remove_Paragraph
     (Self          : Godot.RichTextLabel.RichTextLabel;
      Paragraph     : Integer;
      No_Invalidate : Boolean := False) return Boolean;

   function Invalidate_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer) return Boolean;

   procedure Push_Font
     (Self       : Godot.RichTextLabel.RichTextLabel;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer := 0);

   procedure Push_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Font_Size : Integer);

   procedure Push_Normal (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Push_Bold (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Push_Bold_Italics (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Push_Italics (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Push_Mono (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Push_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color);

   procedure Push_Outline_Size (Self : Godot.RichTextLabel.RichTextLabel; Outline_Size : Integer);

   procedure Push_Outline_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color);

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

   procedure Push_Indent (Self : Godot.RichTextLabel.RichTextLabel; Level : Integer);

   procedure Push_List
     (Self       : Godot.RichTextLabel.RichTextLabel;
      Level      : Integer;
      Type_Value : Godot.RichTextLabel.ListType;
      Capitalize : Boolean;
      Bullet     : Godot.GString := "•");

   procedure Push_Meta
     (Self           : Godot.RichTextLabel.RichTextLabel;
      Data           : Godot.Variant;
      Underline_Mode : Godot.RichTextLabel.MetaUnderline := Godot.RichTextLabel.META_UNDERLINE_ALWAYS;
      Tooltip        : Godot.GString := "");

   procedure Push_Hint (Self : Godot.RichTextLabel.RichTextLabel; Description : Godot.GString);

   procedure Push_Language (Self : Godot.RichTextLabel.RichTextLabel; Language : Godot.GString);

   procedure Push_Underline
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Color_Value : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0));

   procedure Push_Strikethrough
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Color_Value : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0));

   procedure Push_Table
     (Self         : Godot.RichTextLabel.RichTextLabel;
      Columns      : Integer;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_TOP_TO;
      Align_To_Row : Integer := -1;
      Name         : Godot.GString := "");

   procedure Push_Dropcap
     (Self            : Godot.RichTextLabel.RichTextLabel;
      String          : Godot.GString;
      Font_Value      : Godot.Font.Font'Class;
      Size            : Integer;
      Dropcap_Margins : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Color_Value     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline_Size    : Integer := 0;
      Outline_Color   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0));

   procedure Set_Table_Column_Expand
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Column : Integer;
      Expand : Boolean;
      Ratio  : Integer := 1;
      Shrink : Boolean := True);

   procedure Set_Table_Column_Name
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Column : Integer;
      Name   : Godot.GString);

   procedure Set_Cell_Row_Background_Color
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Odd_Row_Bg  : Godot.Color;
      Even_Row_Bg : Godot.Color);

   procedure Set_Cell_Border_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color);

   procedure Set_Cell_Size_Override
     (Self     : Godot.RichTextLabel.RichTextLabel;
      Min_Size : Godot.Vector2;
      Max_Size : Godot.Vector2);

   procedure Set_Cell_Padding (Self : Godot.RichTextLabel.RichTextLabel; Padding : Godot.Rect2);

   procedure Push_Cell (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Push_Fgcolor (Self : Godot.RichTextLabel.RichTextLabel; Fgcolor : Godot.Color);

   procedure Push_Bgcolor (Self : Godot.RichTextLabel.RichTextLabel; Bgcolor : Godot.Color);

   procedure Push_Customfx
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Effect : Godot.RichTextEffect.RichTextEffect'Class;
      Env    : Godot.Dictionary);

   procedure Push_Context (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Pop_Context (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Pop (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Pop_All (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Clear (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options
     (Self : Godot.RichTextLabel.RichTextLabel;
      Args : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GArray;

   procedure Set_Text_Direction (Self : Godot.RichTextLabel.RichTextLabel; Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Control.TextDirection;

   procedure Set_Language (Self : Godot.RichTextLabel.RichTextLabel; Language : Godot.GString);

   function Get_Language (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.RichTextLabel.RichTextLabel;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Horizontal_Alignment
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Vertical_Alignment
     (Self      : Godot.RichTextLabel.RichTextLabel;
      Alignment : Godot.Global_Scope.VerticalAlignment);

   function Get_Vertical_Alignment
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Global_Scope.VerticalAlignment;

   procedure Set_Justification_Flags
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   function Get_Justification_Flags
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.JustificationFlag;

   procedure Set_Tab_Stops (Self : Godot.RichTextLabel.RichTextLabel; Tab_Stops : Godot.PackedFloat32Array);

   function Get_Tab_Stops (Self : Godot.RichTextLabel.RichTextLabel) return Godot.PackedFloat32Array;

   procedure Set_Autowrap_Mode
     (Self          : Godot.RichTextLabel.RichTextLabel;
      Autowrap_Mode : Godot.TextServer.AutowrapMode);

   function Get_Autowrap_Mode (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.AutowrapMode;

   procedure Set_Autowrap_Trim_Flags
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag);

   function Get_Autowrap_Trim_Flags (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.LineBreakFlag;

   procedure Set_Meta_Underline (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   function Is_Meta_Underlined (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Hint_Underline (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   function Is_Hint_Underlined (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Scroll_Active (Self : Godot.RichTextLabel.RichTextLabel; Active : Boolean);

   function Is_Scroll_Active (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Scroll_Follow_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel; Follow : Boolean);

   function Is_Scroll_Following_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Scroll_Follow (Self : Godot.RichTextLabel.RichTextLabel; Follow : Boolean);

   function Is_Scroll_Following (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   function Get_V_Scroll_Bar (Self : Godot.RichTextLabel.RichTextLabel) return Godot.VScrollBar.VScrollBar'Class;

   procedure Scroll_To_Line (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer);

   procedure Scroll_To_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer);

   procedure Scroll_To_Selection (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Set_Tab_Size (Self : Godot.RichTextLabel.RichTextLabel; Spaces : Integer);

   function Get_Tab_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   procedure Set_Fit_Content (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   function Is_Fit_Content_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Resize_Font_To_Fit (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   function Is_Resize_Font_To_Fit_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Minimum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Size : Integer);

   function Get_Minimum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   procedure Set_Maximum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Size : Integer);

   function Get_Maximum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Rendered_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   procedure Set_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   function Is_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Context_Menu_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   function Is_Context_Menu_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Shortcut_Keys_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean);

   function Is_Shortcut_Keys_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   function Get_Selection_From (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Selection_To (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Selection_Line_Offset (Self : Godot.RichTextLabel.RichTextLabel) return Float;

   procedure Select_All (Self : Godot.RichTextLabel.RichTextLabel);

   function Get_Selected_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   procedure Deselect (Self : Godot.RichTextLabel.RichTextLabel);

   procedure Parse_Bbcode (Self : Godot.RichTextLabel.RichTextLabel; Bbcode : Godot.GString);

   procedure Append_Text (Self : Godot.RichTextLabel.RichTextLabel; Bbcode : Godot.GString);

   function Get_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString;

   function Is_Ready (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   function Is_Finished (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Threaded (Self : Godot.RichTextLabel.RichTextLabel; Threaded : Boolean);

   function Is_Threaded (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Set_Progress_Bar_Delay (Self : Godot.RichTextLabel.RichTextLabel; Delay_Ms : Integer);

   function Get_Progress_Bar_Delay (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   procedure Set_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel; Amount : Integer);

   function Get_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Visible_Characters_Behavior
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.VisibleCharactersBehavior;

   procedure Set_Visible_Characters_Behavior
     (Self     : Godot.RichTextLabel.RichTextLabel;
      Behavior : Godot.TextServer.VisibleCharactersBehavior);

   procedure Set_Visible_Ratio (Self : Godot.RichTextLabel.RichTextLabel; Ratio : Float);

   function Get_Visible_Ratio (Self : Godot.RichTextLabel.RichTextLabel) return Float;

   function Get_Character_Line (Self : Godot.RichTextLabel.RichTextLabel; Character : Integer) return Integer;

   function Get_Character_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Character : Integer) return Integer;

   function Get_Total_Character_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   procedure Set_Use_Bbcode (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean);

   function Is_Using_Bbcode (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   function Get_Line_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Line_Range (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Godot.Vector2i;

   function Get_Visible_Line_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Paragraph_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Visible_Paragraph_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Content_Height (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Content_Width (Self : Godot.RichTextLabel.RichTextLabel) return Integer;

   function Get_Line_Height (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Integer;

   function Get_Line_Width (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Integer;

   function Get_Visible_Content_Rect (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Rect2i;

   function Get_Line_Offset (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Float;

   function Get_Paragraph_Offset (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer) return Float;

   function Parse_Expressions_For_Values
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Expressions : Godot.PackedStringArray) return Godot.Dictionary;

   procedure Set_Effects (Self : Godot.RichTextLabel.RichTextLabel; Effects : Godot.GArray);

   function Get_Effects (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GArray;

   procedure Install_Effect (Self : Godot.RichTextLabel.RichTextLabel; Effect : Godot.Variant);

   procedure Reload_Effects (Self : Godot.RichTextLabel.RichTextLabel);

   function Get_Menu (Self : Godot.RichTextLabel.RichTextLabel) return Godot.PopupMenu.PopupMenu'Class;

   function Is_Menu_Visible (Self : Godot.RichTextLabel.RichTextLabel) return Boolean;

   procedure Menu_Option (Self : Godot.RichTextLabel.RichTextLabel; Option : Integer);

   function Get_Resource_Access_Flags
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.RichTextLabel.ResourceAccessFlag;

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
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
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

end Godot.RichTextLabel;
