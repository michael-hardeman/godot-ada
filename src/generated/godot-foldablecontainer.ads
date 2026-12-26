--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Container;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
limited with Godot.FoldableGroup;
limited with Godot.InputEvent;
limited with Godot.TextServer;

package Godot.FoldableContainer is

   type FoldableContainer is new Godot.Container.Container with null record;

   type TitlePosition is
     (POSITION_TOP,
      POSITION_BOTTOM);
   for TitlePosition use
     (POSITION_TOP => 0,
      POSITION_BOTTOM => 1);
   for TitlePosition'Size use 64;

   --  A new FoldableContainer, like FoldableContainer.new () in GDScript.
   function Create return FoldableContainer'Class;

   procedure Fold (Self : Godot.FoldableContainer.FoldableContainer);

   procedure Expand (Self : Godot.FoldableContainer.FoldableContainer);

   procedure Set_Folded (Self : Godot.FoldableContainer.FoldableContainer; Folded : Boolean);

   function Is_Folded (Self : Godot.FoldableContainer.FoldableContainer) return Boolean;

   procedure Set_Foldable_Group
     (Self         : Godot.FoldableContainer.FoldableContainer;
      Button_Group : Godot.FoldableGroup.FoldableGroup'Class);

   function Get_Foldable_Group
     (Self : Godot.FoldableContainer.FoldableContainer) return Godot.FoldableGroup.FoldableGroup'Class;

   procedure Set_Title (Self : Godot.FoldableContainer.FoldableContainer; Text : Godot.GString);

   function Get_Title (Self : Godot.FoldableContainer.FoldableContainer) return Godot.GString;

   procedure Set_Title_Alignment
     (Self      : Godot.FoldableContainer.FoldableContainer;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Title_Alignment
     (Self : Godot.FoldableContainer.FoldableContainer) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Language (Self : Godot.FoldableContainer.FoldableContainer; Language : Godot.GString);

   function Get_Language (Self : Godot.FoldableContainer.FoldableContainer) return Godot.GString;

   procedure Set_Title_Text_Direction
     (Self           : Godot.FoldableContainer.FoldableContainer;
      Text_Direction : Godot.Control.TextDirection);

   function Get_Title_Text_Direction
     (Self : Godot.FoldableContainer.FoldableContainer) return Godot.Control.TextDirection;

   procedure Set_Title_Text_Overrun_Behavior
     (Self             : Godot.FoldableContainer.FoldableContainer;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   function Get_Title_Text_Overrun_Behavior
     (Self : Godot.FoldableContainer.FoldableContainer) return Godot.TextServer.OverrunBehavior;

   procedure Set_Title_Position
     (Self           : Godot.FoldableContainer.FoldableContainer;
      Title_Position : Godot.FoldableContainer.TitlePosition);

   function Get_Title_Position
     (Self : Godot.FoldableContainer.FoldableContainer) return Godot.FoldableContainer.TitlePosition;

   procedure Add_Title_Bar_Control
     (Self          : Godot.FoldableContainer.FoldableContainer;
      Control_Value : Godot.Control.Control'Class);

   function Get_Title_Bar_Control
     (Self  : Godot.FoldableContainer.FoldableContainer;
      Index : Long_Long_Integer) return Godot.Control.Control'Class;

   function Get_Title_Bar_Control_Count (Self : Godot.FoldableContainer.FoldableContainer) return Integer;

   procedure Remove_Title_Bar_Control
     (Self          : Godot.FoldableContainer.FoldableContainer;
      Control_Value : Godot.Control.Control'Class);

   --  Make Extended, an Ada type derived from FoldableContainer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FoldableContainer.FoldableContainer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Allowed_Size_Flags_Horizontal :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      Get_Allowed_Size_Flags_Vertical :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FoldableContainer;
