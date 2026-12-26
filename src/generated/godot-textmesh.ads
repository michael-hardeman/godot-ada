--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PrimitiveMesh;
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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextMesh.TextMesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TextMesh;
