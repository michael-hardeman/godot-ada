--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Font;

package Godot.LabelSettings is

   type LabelSettings is new Godot.Resource.Resource with null record;

   --  A new LabelSettings, like LabelSettings.new () in GDScript.
   function Create return LabelSettings'Class;

   procedure Set_Line_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float);

   function Get_Line_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float;

   procedure Set_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float);

   function Get_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float;

   procedure Set_Font (Self : Godot.LabelSettings.LabelSettings; Font_Value : Godot.Font.Font'Class);

   function Get_Font (Self : Godot.LabelSettings.LabelSettings) return Godot.Font.Font'Class;

   procedure Set_Font_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   function Get_Font_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Font_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   function Get_Font_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   procedure Set_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   function Get_Outline_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   function Get_Outline_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   procedure Set_Shadow_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   function Get_Shadow_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   function Get_Shadow_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   procedure Set_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings; Offset : Godot.Vector2);

   function Get_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings) return Godot.Vector2;

   function Get_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer);

   procedure Add_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1);

   procedure Move_Stacked_Outline
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer);

   procedure Remove_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer);

   procedure Set_Stacked_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer);

   function Get_Stacked_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Integer;

   procedure Set_Stacked_Outline_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color);

   function Get_Stacked_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color;

   function Get_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer);

   procedure Add_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1);

   procedure Move_Stacked_Shadow
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer);

   procedure Remove_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer);

   procedure Set_Stacked_Shadow_Offset
     (Self   : Godot.LabelSettings.LabelSettings;
      Index  : Integer;
      Offset : Godot.Vector2);

   function Get_Stacked_Shadow_Offset
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Godot.Vector2;

   procedure Set_Stacked_Shadow_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color);

   function Get_Stacked_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color;

   procedure Set_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer);

   function Get_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Integer;

   --  Make Extended, an Ada type derived from LabelSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LabelSettings.LabelSettings with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.LabelSettings;
