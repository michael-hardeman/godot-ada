--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.Font;
limited with Godot.TextServer;

package Godot.TextLine is

   type TextLine is new Godot.RefCounted.RefCounted with null record;

   --  A new TextLine, like TextLine.new () in GDScript.
   function Create return TextLine'Class;

   procedure Clear (Self : Godot.TextLine.TextLine);

   function Duplicate (Self : Godot.TextLine.TextLine) return Godot.TextLine.TextLine'Class;

   procedure Set_Direction (Self : Godot.TextLine.TextLine; Direction_Value : Godot.TextServer.Direction);

   function Get_Direction (Self : Godot.TextLine.TextLine) return Godot.TextServer.Direction;

   function Get_Inferred_Direction (Self : Godot.TextLine.TextLine) return Godot.TextServer.Direction;

   procedure Set_Orientation (Self : Godot.TextLine.TextLine; Orientation_Value : Godot.TextServer.Orientation);

   function Get_Orientation (Self : Godot.TextLine.TextLine) return Godot.TextServer.Orientation;

   procedure Set_Preserve_Invalid (Self : Godot.TextLine.TextLine; Enabled : Boolean);

   function Get_Preserve_Invalid (Self : Godot.TextLine.TextLine) return Boolean;

   procedure Set_Preserve_Control (Self : Godot.TextLine.TextLine; Enabled : Boolean);

   function Get_Preserve_Control (Self : Godot.TextLine.TextLine) return Boolean;

   procedure Set_Bidi_Override (Self : Godot.TextLine.TextLine; Override : Godot.GArray);

   function Add_String
     (Self       : Godot.TextLine.TextLine;
      Text       : Godot.GString;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer;
      Language   : Godot.GString := +"";
      Meta       : Godot.Variant := Godot.NIL) return Boolean;

   function Add_Object
     (Self         : Godot.TextLine.TextLine;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Integer := 1;
      Baseline     : Float := 0.0) return Boolean;

   function Resize_Object
     (Self         : Godot.TextLine.TextLine;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Float := 0.0) return Boolean;

   function Has_Object (Self : Godot.TextLine.TextLine; Key : Godot.Variant) return Boolean;

   procedure Set_Width (Self : Godot.TextLine.TextLine; Width : Float);

   function Get_Width (Self : Godot.TextLine.TextLine) return Float;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.TextLine.TextLine;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Horizontal_Alignment (Self : Godot.TextLine.TextLine) return Godot.Global_Scope.HorizontalAlignment;

   procedure Tab_Align (Self : Godot.TextLine.TextLine; Tab_Stops : Godot.PackedFloat32Array);

   procedure Set_Flags (Self : Godot.TextLine.TextLine; Flags : Godot.TextServer.JustificationFlag);

   function Get_Flags (Self : Godot.TextLine.TextLine) return Godot.TextServer.JustificationFlag;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TextLine.TextLine;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Text_Overrun_Behavior (Self : Godot.TextLine.TextLine) return Godot.TextServer.OverrunBehavior;

   procedure Set_Ellipsis_Char (Self : Godot.TextLine.TextLine; Char : Godot.GString);

   function Get_Ellipsis_Char (Self : Godot.TextLine.TextLine) return Godot.GString;

   function Get_Objects (Self : Godot.TextLine.TextLine) return Godot.GArray;

   function Get_Object_Rect (Self : Godot.TextLine.TextLine; Key : Godot.Variant) return Godot.Rect2;

   function Get_Size (Self : Godot.TextLine.TextLine) return Godot.Vector2;

   function Get_Rid (Self : Godot.TextLine.TextLine) return Godot.RID;

   function Get_Line_Ascent (Self : Godot.TextLine.TextLine) return Float;

   function Get_Line_Descent (Self : Godot.TextLine.TextLine) return Float;

   function Get_Line_Width (Self : Godot.TextLine.TextLine) return Float;

   function Get_Line_Underline_Position (Self : Godot.TextLine.TextLine) return Float;

   function Get_Line_Underline_Thickness (Self : Godot.TextLine.TextLine) return Float;

   procedure Draw
     (Self         : Godot.TextLine.TextLine;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Draw_Outline
     (Self         : Godot.TextLine.TextLine;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   function Hit_Test (Self : Godot.TextLine.TextLine; Coords : Float) return Integer;

   --  Make Extended, an Ada type derived from TextLine, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextLine.TextLine with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TextLine;
