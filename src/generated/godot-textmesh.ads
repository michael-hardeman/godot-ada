--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PrimitiveMesh;
with Godot.Signals;
with Interfaces;
limited with Godot.Font;
limited with Godot.Material;
limited with Godot.TextServer;

package Godot.TextMesh is

   type TextMesh is new Godot.PrimitiveMesh.PrimitiveMesh with null record;

   --  A new TextMesh, like TextMesh.new () in GDScript.
   function Create return TextMesh'Class;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.TextMesh.TextMesh;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   function Get_Horizontal_Alignment (Self : Godot.TextMesh.TextMesh) return Godot.Global_Scope.HorizontalAlignment;

   procedure Set_Vertical_Alignment
     (Self      : Godot.TextMesh.TextMesh;
      Alignment : Godot.Global_Scope.VerticalAlignment);

   function Get_Vertical_Alignment (Self : Godot.TextMesh.TextMesh) return Godot.Global_Scope.VerticalAlignment;

   procedure Set_Text (Self : Godot.TextMesh.TextMesh; Text : Godot.GString);

   function Get_Text (Self : Godot.TextMesh.TextMesh) return Godot.GString;

   procedure Set_Font (Self : Godot.TextMesh.TextMesh; Font_Value : Godot.Font.Font'Class);

   function Get_Font (Self : Godot.TextMesh.TextMesh) return Godot.Font.Font'Class;

   procedure Set_Font_Size (Self : Godot.TextMesh.TextMesh; Font_Size : Integer);

   function Get_Font_Size (Self : Godot.TextMesh.TextMesh) return Integer;

   procedure Set_Line_Spacing (Self : Godot.TextMesh.TextMesh; Line_Spacing : Float);

   function Get_Line_Spacing (Self : Godot.TextMesh.TextMesh) return Float;

   procedure Set_Autowrap_Mode (Self : Godot.TextMesh.TextMesh; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   function Get_Autowrap_Mode (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.AutowrapMode;

   procedure Set_Justification_Flags
     (Self                : Godot.TextMesh.TextMesh;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   function Get_Justification_Flags (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.JustificationFlag;

   procedure Set_Depth (Self : Godot.TextMesh.TextMesh; Depth : Float);

   function Get_Depth (Self : Godot.TextMesh.TextMesh) return Float;

   procedure Set_Width (Self : Godot.TextMesh.TextMesh; Width : Float);

   function Get_Width (Self : Godot.TextMesh.TextMesh) return Float;

   procedure Set_Pixel_Size (Self : Godot.TextMesh.TextMesh; Pixel_Size : Float);

   function Get_Pixel_Size (Self : Godot.TextMesh.TextMesh) return Float;

   procedure Set_Offset (Self : Godot.TextMesh.TextMesh; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.TextMesh.TextMesh) return Godot.Vector2;

   procedure Set_Curve_Step (Self : Godot.TextMesh.TextMesh; Curve_Step : Float);

   function Get_Curve_Step (Self : Godot.TextMesh.TextMesh) return Float;

   procedure Set_Text_Direction (Self : Godot.TextMesh.TextMesh; Direction_Value : Godot.TextServer.Direction);

   function Get_Text_Direction (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.Direction;

   procedure Set_Language (Self : Godot.TextMesh.TextMesh; Language : Godot.GString);

   function Get_Language (Self : Godot.TextMesh.TextMesh) return Godot.GString;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TextMesh.TextMesh;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.TextMesh.TextMesh; Args : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.TextMesh.TextMesh) return Godot.GArray;

   procedure Set_Uppercase (Self : Godot.TextMesh.TextMesh; Enable : Boolean);

   function Is_Uppercase (Self : Godot.TextMesh.TextMesh) return Boolean;

   --  Make Extended, an Ada type derived from TextMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextMesh.TextMesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Create_Mesh_Array :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Surface_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Surface_Get_Array_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Surface_Get_Array_Index_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Surface_Get_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      Surface_Get_Blend_Shape_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      Surface_Get_Lods :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := null;
      Surface_Get_Format :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      Surface_Get_Primitive_Type :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      Surface_Set_Material :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := null;
      Surface_Get_Material :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := null;
      Get_Blend_Shape_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Blend_Shape_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := null;
      Set_Blend_Shape_Name :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := null;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

end Godot.TextMesh;
