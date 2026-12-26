--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.AudioStream;
limited with Godot.Font;
limited with Godot.StyleBox;
limited with Godot.Texture2D;

package Godot.Theme is

   type Theme is new Godot.Resource.Resource with null record;

   type DataType is
     (DATA_TYPE_COLOR,
      DATA_TYPE_CONSTANT,
      DATA_TYPE_FONT,
      DATA_TYPE_FONT_SIZE,
      DATA_TYPE_ICON,
      DATA_TYPE_STYLEBOX,
      DATA_TYPE_SOUND,
      DATA_TYPE_MAX);
   for DataType use
     (DATA_TYPE_COLOR => 0,
      DATA_TYPE_CONSTANT => 1,
      DATA_TYPE_FONT => 2,
      DATA_TYPE_FONT_SIZE => 3,
      DATA_TYPE_ICON => 4,
      DATA_TYPE_STYLEBOX => 5,
      DATA_TYPE_SOUND => 6,
      DATA_TYPE_MAX => 7);
   for DataType'Size use 64;

   --  A new Theme, like Theme.new () in GDScript.
   function Create return Theme'Class;

   procedure Set_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Texture    : Godot.Texture2D.Texture2D'Class);

   function Get_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Texture2D.Texture2D'Class;

   function Has_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Icon
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Icon_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Icon_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Set_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Texture    : Godot.StyleBox.StyleBox'Class);

   function Get_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.StyleBox.StyleBox'Class;

   function Has_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Stylebox
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Stylebox_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Stylebox_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Set_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Font_Value : Godot.Font.Font'Class);

   function Get_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Font.Font'Class;

   function Has_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Font
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Font_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Font_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Set_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Font_Size  : Integer);

   function Get_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Integer;

   function Has_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Font_Size
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Font_Size_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Font_Size_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Set_Color
     (Self        : Godot.Theme.Theme;
      Name        : Godot.StringName;
      Theme_Type  : Godot.StringName;
      Color_Value : Godot.Color);

   function Get_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Color;

   function Has_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Color
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Color_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Color_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Set_Constant
     (Self           : Godot.Theme.Theme;
      Name           : Godot.StringName;
      Theme_Type     : Godot.StringName;
      Constant_Value : Integer);

   function Get_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Integer;

   function Has_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Constant
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Constant_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Constant_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Set_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Sound      : Godot.AudioStream.AudioStream'Class);

   function Get_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.AudioStream.AudioStream'Class;

   function Has_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Sound
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Sound_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Sound_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Set_Default_Base_Scale (Self : Godot.Theme.Theme; Base_Scale : Float);

   function Get_Default_Base_Scale (Self : Godot.Theme.Theme) return Float;

   function Has_Default_Base_Scale (Self : Godot.Theme.Theme) return Boolean;

   procedure Set_Default_Font (Self : Godot.Theme.Theme; Font_Value : Godot.Font.Font'Class);

   function Get_Default_Font (Self : Godot.Theme.Theme) return Godot.Font.Font'Class;

   function Has_Default_Font (Self : Godot.Theme.Theme) return Boolean;

   procedure Set_Default_Font_Size (Self : Godot.Theme.Theme; Font_Size : Integer);

   function Get_Default_Font_Size (Self : Godot.Theme.Theme) return Integer;

   function Has_Default_Font_Size (Self : Godot.Theme.Theme) return Boolean;

   procedure Set_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Value      : Godot.Variant);

   function Get_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Variant;

   function Has_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean;

   procedure Rename_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   procedure Clear_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName);

   function Get_Theme_Item_List
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Theme_Type : Godot.GString) return Godot.PackedStringArray;

   function Get_Theme_Item_Type_List
     (Self      : Godot.Theme.Theme;
      Data_Type : Godot.Theme.DataType) return Godot.PackedStringArray;

   procedure Set_Type_Variation
     (Self       : Godot.Theme.Theme;
      Theme_Type : Godot.StringName;
      Base_Type  : Godot.StringName);

   function Is_Type_Variation
     (Self       : Godot.Theme.Theme;
      Theme_Type : Godot.StringName;
      Base_Type  : Godot.StringName) return Boolean;

   procedure Clear_Type_Variation (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName);

   function Get_Type_Variation_Base (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName) return Godot.StringName;

   function Get_Type_Variation_List
     (Self      : Godot.Theme.Theme;
      Base_Type : Godot.StringName) return Godot.PackedStringArray;

   procedure Add_Type (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName);

   procedure Remove_Type (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName);

   procedure Rename_Type
     (Self           : Godot.Theme.Theme;
      Old_Theme_Type : Godot.StringName;
      Theme_Type     : Godot.StringName);

   function Get_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray;

   procedure Merge_With (Self : Godot.Theme.Theme; Other : Godot.Theme.Theme'Class);

   procedure Clear (Self : Godot.Theme.Theme);

   --  Make Extended, an Ada type derived from Theme, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Theme.Theme with private;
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

end Godot.Theme;
