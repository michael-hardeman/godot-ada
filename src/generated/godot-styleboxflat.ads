--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
with Godot.StyleBox;

package Godot.StyleBoxFlat is

   type StyleBoxFlat is new Godot.StyleBox.StyleBox with null record;

   --  A new StyleBoxFlat, like StyleBoxFlat.new () in GDScript.
   function Create return StyleBoxFlat'Class;

   procedure Set_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   function Get_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   procedure Set_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   function Get_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   procedure Set_Border_Width_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Width : Integer);

   function Get_Border_Width_Min (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   procedure Set_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Width  : Integer);

   function Get_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side) return Integer;

   procedure Set_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat; Blend : Boolean);

   function Get_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   procedure Set_Corner_Radius_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Radius : Integer);

   procedure Set_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner;
      Radius       : Integer);

   function Get_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner) return Integer;

   procedure Set_Expand_Margin
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Size   : Float);

   procedure Set_Expand_Margin_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float);

   function Get_Expand_Margin (Self : Godot.StyleBoxFlat.StyleBoxFlat; Margin : Godot.Global_Scope.Side) return Float;

   procedure Set_Draw_Center (Self : Godot.StyleBoxFlat.StyleBoxFlat; Draw_Center : Boolean);

   function Is_Draw_Center_Enabled (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   procedure Set_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat; Skew : Godot.Vector2);

   function Get_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2;

   procedure Set_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   function Get_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   procedure Set_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Integer);

   function Get_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   procedure Set_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat; Offset : Godot.Vector2);

   function Get_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2;

   procedure Set_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat; Anti_Aliased : Boolean);

   function Is_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   procedure Set_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float);

   function Get_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Float;

   procedure Set_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat; Detail : Integer);

   function Get_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   --  Make Extended, an Ada type derived from StyleBoxFlat, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StyleBoxFlat.StyleBoxFlat with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2) := null;
      Get_Draw_Rect :
        access function
          (Self : in out Extended;
           Rect : Godot.Rect2)
          return Godot.Rect2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Test_Mask :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2;
           Rect  : Godot.Rect2)
          return Boolean := null;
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

end Godot.StyleBoxFlat;
