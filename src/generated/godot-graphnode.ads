--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Control;
with Godot.Global_Scope;
with Godot.GraphElement;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.HBoxContainer;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.GraphNode is

   type GraphNode is new Godot.GraphElement.GraphElement with null record;

   --  A new GraphNode, like GraphNode.new () in GDScript.
   function Create return GraphNode'Class;

   procedure Set_Title (Self : Godot.GraphNode.GraphNode; Title : Godot.GString);

   function Get_Title (Self : Godot.GraphNode.GraphNode) return Godot.GString;

   function Get_Titlebar_Hbox (Self : Godot.GraphNode.GraphNode) return Godot.HBoxContainer.HBoxContainer'Class;

   procedure Set_Slot
     (Self              : Godot.GraphNode.GraphNode;
      Slot_Index        : Integer;
      Enable_Left_Port  : Boolean;
      Type_Left         : Integer;
      Color_Left        : Godot.Color;
      Enable_Right_Port : Boolean;
      Type_Right        : Integer;
      Color_Right       : Godot.Color;
      Custom_Icon_Left  : Godot.Texture2D.Texture2D'Class;
      Custom_Icon_Right : Godot.Texture2D.Texture2D'Class;
      Draw_Stylebox     : Boolean := True);

   --  Set_Slot with Custom_Icon_Left, Custom_Icon_Right at their defaults.
   procedure Set_Slot
     (Self              : Godot.GraphNode.GraphNode;
      Slot_Index        : Integer;
      Enable_Left_Port  : Boolean;
      Type_Left         : Integer;
      Color_Left        : Godot.Color;
      Enable_Right_Port : Boolean;
      Type_Right        : Integer;
      Color_Right       : Godot.Color;
      Draw_Stylebox     : Boolean := True);

   procedure Clear_Slot (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer);

   procedure Clear_All_Slots (Self : Godot.GraphNode.GraphNode);

   function Is_Slot_Enabled_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Boolean;

   procedure Set_Slot_Enabled_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Enable     : Boolean);

   procedure Set_Slot_Type_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Type_Value : Integer);

   function Get_Slot_Type_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Integer;

   procedure Set_Slot_Color_Left
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Color_Value : Godot.Color);

   function Get_Slot_Color_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Color;

   procedure Set_Slot_Custom_Icon_Left
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Custom_Icon : Godot.Texture2D.Texture2D'Class);

   function Get_Slot_Custom_Icon_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Slot_Metadata_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Value      : Godot.Variant);

   function Get_Slot_Metadata_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Variant;

   function Is_Slot_Enabled_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Boolean;

   procedure Set_Slot_Enabled_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Enable     : Boolean);

   procedure Set_Slot_Type_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Type_Value : Integer);

   function Get_Slot_Type_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Integer;

   procedure Set_Slot_Color_Right
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Color_Value : Godot.Color);

   function Get_Slot_Color_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Color;

   procedure Set_Slot_Custom_Icon_Right
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Custom_Icon : Godot.Texture2D.Texture2D'Class);

   function Get_Slot_Custom_Icon_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Slot_Metadata_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Value      : Godot.Variant);

   function Get_Slot_Metadata_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Variant;

   function Is_Slot_Draw_Stylebox (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Boolean;

   procedure Set_Slot_Draw_Stylebox
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Enable     : Boolean);

   procedure Set_Ignore_Invalid_Connection_Type (Self : Godot.GraphNode.GraphNode; Ignore : Boolean);

   function Is_Ignoring_Valid_Connection_Type (Self : Godot.GraphNode.GraphNode) return Boolean;

   procedure Set_Slots_Focus_Mode (Self : Godot.GraphNode.GraphNode; Focus_Mode : Godot.Control.FocusMode);

   function Get_Slots_Focus_Mode (Self : Godot.GraphNode.GraphNode) return Godot.Control.FocusMode;

   function Get_Input_Port_Count (Self : Godot.GraphNode.GraphNode) return Integer;

   function Get_Input_Port_Position (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Vector2;

   function Get_Input_Port_Type (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   function Get_Input_Port_Color (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Color;

   function Get_Input_Port_Slot (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   function Get_Output_Port_Count (Self : Godot.GraphNode.GraphNode) return Integer;

   function Get_Output_Port_Position (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Vector2;

   function Get_Output_Port_Type (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   function Get_Output_Port_Color (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Color;

   function Get_Output_Port_Slot (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   --  Make Extended, an Ada type derived from GraphNode, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GraphNode.GraphNode with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Draw_Port :
        access procedure
          (Self        : in out Extended;
           Slot_Index  : Integer;
           Position    : Godot.Vector2i;
           Left        : Boolean;
           Color_Value : Godot.Color) := null;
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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GraphNode;
