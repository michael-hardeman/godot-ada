--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PrimitiveMesh;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Font;
limited with Godot.Material;
limited with Godot.TextServer;

package Godot.TextMesh is

   --  Generate a PrimitiveMesh from the text.
   --
   --  Generate a PrimitiveMesh from the text.
   --  TextMesh can be generated only when using dynamic fonts with vector glyph contours. Bitmap fonts
   --  (including bitmap data in the TrueType/OpenType containers, like color emoji fonts) are not supported.
   --  The UV layout is arranged in 4 horizontal strips, top to bottom: 40% of the height for the front face, 40%
   --  for the back face, 10% for the outer edges and 10% for the inner edges.
   type TextMesh is new Godot.PrimitiveMesh.PrimitiveMesh with null record;

   --  A new TextMesh, like TextMesh.new () in GDScript.
   function Create return TextMesh'Class;

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   procedure Set_Horizontal_Alignment
     (Self      : Godot.TextMesh.TextMesh;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   function Get_Horizontal_Alignment (Self : Godot.TextMesh.TextMesh) return Godot.Global_Scope.HorizontalAlignment;

   --  Controls the text's vertical alignment. Supports top, center, and bottom.
   procedure Set_Vertical_Alignment
     (Self      : Godot.TextMesh.TextMesh;
      Alignment : Godot.Global_Scope.VerticalAlignment);

   --  Controls the text's vertical alignment. Supports top, center, and bottom.
   function Get_Vertical_Alignment (Self : Godot.TextMesh.TextMesh) return Godot.Global_Scope.VerticalAlignment;

   --  The text to generate mesh from.
   --  Note: Due to being a Resource, it doesn't follow the rules of Node.auto_translate_mode. If disabling
   --  translation is desired, it should be done manually with Object.Set_Message_Translation.
   procedure Set_Text (Self : Godot.TextMesh.TextMesh; Text : Godot.GString);

   --  The text to generate mesh from.
   --  Note: Due to being a Resource, it doesn't follow the rules of Node.auto_translate_mode. If disabling
   --  translation is desired, it should be done manually with Object.Set_Message_Translation.
   function Get_Text (Self : Godot.TextMesh.TextMesh) return Godot.GString;

   --  Font configuration used to display text.
   procedure Set_Font (Self : Godot.TextMesh.TextMesh; Font_Value : Godot.Font.Font'Class);

   --  Font configuration used to display text.
   function Get_Font (Self : Godot.TextMesh.TextMesh) return Godot.Font.Font'Class;

   --  Font size of the TextMesh's text. This property works in tandem with pixel_size. Higher values will result
   --  in a more detailed font, regardless of curve_step and pixel_size. Consider keeping this value below 63
   --  (inclusive) for good performance, and adjust pixel_size as needed to enlarge text.
   --  Note: Changing this property will regenerate the mesh, which is a slow operation, especially with large
   --  font sizes and long texts. To change the text's size in real-time efficiently, change the node's
   --  Node3D.scale instead.
   procedure Set_Font_Size (Self : Godot.TextMesh.TextMesh; Font_Size : Integer);

   --  Font size of the TextMesh's text. This property works in tandem with pixel_size. Higher values will result
   --  in a more detailed font, regardless of curve_step and pixel_size. Consider keeping this value below 63
   --  (inclusive) for good performance, and adjust pixel_size as needed to enlarge text.
   --  Note: Changing this property will regenerate the mesh, which is a slow operation, especially with large
   --  font sizes and long texts. To change the text's size in real-time efficiently, change the node's
   --  Node3D.scale instead.
   function Get_Font_Size (Self : Godot.TextMesh.TextMesh) return Integer;

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   procedure Set_Line_Spacing (Self : Godot.TextMesh.TextMesh; Line_Spacing : Float);

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   function Get_Line_Spacing (Self : Godot.TextMesh.TextMesh) return Float;

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle. If you resize the node, it will change its height automatically to show all the text.
   procedure Set_Autowrap_Mode (Self : Godot.TextMesh.TextMesh; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle. If you resize the node, it will change its height automatically to show all the text.
   function Get_Autowrap_Mode (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.AutowrapMode;

   --  Line fill alignment rules.
   procedure Set_Justification_Flags
     (Self                : Godot.TextMesh.TextMesh;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   --  Line fill alignment rules.
   function Get_Justification_Flags (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.JustificationFlag;

   --  Depths of the mesh, if set to 0.0 only front surface, is generated, and UV layout is changed to use full
   --  texture for the front face only.
   procedure Set_Depth (Self : Godot.TextMesh.TextMesh; Depth : Float);

   --  Depths of the mesh, if set to 0.0 only front surface, is generated, and UV layout is changed to use full
   --  texture for the front face only.
   function Get_Depth (Self : Godot.TextMesh.TextMesh) return Float;

   --  Text width (in pixels), used for fill alignment.
   procedure Set_Width (Self : Godot.TextMesh.TextMesh; Width : Float);

   --  Text width (in pixels), used for fill alignment.
   function Get_Width (Self : Godot.TextMesh.TextMesh) return Float;

   --  The size of one pixel's width on the text to scale it in 3D. This property works in tandem with font_size.
   --  Note: Changing this property will regenerate the mesh, which is a slow operation, especially with large
   --  font sizes and long texts. To change the text's size in real-time efficiently, change the node's
   --  Node3D.scale instead.
   procedure Set_Pixel_Size (Self : Godot.TextMesh.TextMesh; Pixel_Size : Float);

   --  The size of one pixel's width on the text to scale it in 3D. This property works in tandem with font_size.
   --  Note: Changing this property will regenerate the mesh, which is a slow operation, especially with large
   --  font sizes and long texts. To change the text's size in real-time efficiently, change the node's
   --  Node3D.scale instead.
   function Get_Pixel_Size (Self : Godot.TextMesh.TextMesh) return Float;

   --  The text drawing offset (in pixels).
   --  Note: Changing this property will regenerate the mesh, which is a slow operation. To change the text's
   --  position in real-time efficiently, change the node's Node3D.position instead.
   procedure Set_Offset (Self : Godot.TextMesh.TextMesh; Offset : Godot.Vector2);

   --  The text drawing offset (in pixels).
   --  Note: Changing this property will regenerate the mesh, which is a slow operation. To change the text's
   --  position in real-time efficiently, change the node's Node3D.position instead.
   function Get_Offset (Self : Godot.TextMesh.TextMesh) return Godot.Vector2;

   --  Step (in pixels) used to approximate Bezier curves. Lower values result in smoother curves, but is slower
   --  to generate and render. Consider adjusting this according to the font size and the typical viewing
   --  distance.
   --  Note: Changing this property will regenerate the mesh, which is a slow operation, especially with large
   --  font sizes and long texts.
   procedure Set_Curve_Step (Self : Godot.TextMesh.TextMesh; Curve_Step : Float);

   --  Step (in pixels) used to approximate Bezier curves. Lower values result in smoother curves, but is slower
   --  to generate and render. Consider adjusting this according to the font size and the typical viewing
   --  distance.
   --  Note: Changing this property will regenerate the mesh, which is a slow operation, especially with large
   --  font sizes and long texts.
   function Get_Curve_Step (Self : Godot.TextMesh.TextMesh) return Float;

   --  Base text writing direction.
   procedure Set_Text_Direction (Self : Godot.TextMesh.TextMesh; Direction_Value : Godot.TextServer.Direction);

   --  Base text writing direction.
   function Get_Text_Direction (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.Direction;

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   procedure Set_Language (Self : Godot.TextMesh.TextMesh; Language : Godot.GString);

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   function Get_Language (Self : Godot.TextMesh.TextMesh) return Godot.GString;

   --  Set BiDi algorithm override for the structured text.
   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TextMesh.TextMesh;
      Parser : Godot.TextServer.StructuredTextParser);

   --  Set BiDi algorithm override for the structured text.
   function Get_Structured_Text_Bidi_Override
     (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.StructuredTextParser;

   --  Set additional options for BiDi override.
   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.TextMesh.TextMesh; Args : Godot.GArray);

   --  Set additional options for BiDi override.
   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.TextMesh.TextMesh) return Godot.GArray;

   --  If true, all the text displays as UPPERCASE.
   procedure Set_Uppercase (Self : Godot.TextMesh.TextMesh; Enable : Boolean);

   --  If true, all the text displays as UPPERCASE.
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
      --  Override this method to customize how this primitive mesh should be generated. Should return an
      --  Array where each element is another Array of values required for the mesh (see the Mesh.ArrayType
      --  constants). (Godot's _create_mesh_array; in full: Godot.PrimitiveMesh.Extension)
      Create_Mesh_Array :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Virtual method to override the surface count for a custom class extending Mesh. (Godot's
      --  _get_surface_count; in full: Godot.Mesh.Extension)
      Get_Surface_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Virtual method to override the surface array length for a custom class extending Mesh. (Godot's
      --  _surface_get_array_len; in full: Godot.Mesh.Extension)
      Surface_Get_Array_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Virtual method to override the surface array index length for a custom class extending Mesh.
      --  (Godot's _surface_get_array_index_len; in full: Godot.Mesh.Extension)
      Surface_Get_Array_Index_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Virtual method to override the surface arrays for a custom class extending Mesh. (Godot's
      --  _surface_get_arrays; in full: Godot.Mesh.Extension)
      Surface_Get_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      --  Virtual method to override the blend shape arrays for a custom class extending Mesh. (Godot's
      --  _surface_get_blend_shape_arrays; in full: Godot.Mesh.Extension)
      Surface_Get_Blend_Shape_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      --  Virtual method to override the surface LODs for a custom class extending Mesh. (Godot's
      --  _surface_get_lods; in full: Godot.Mesh.Extension)
      Surface_Get_Lods :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := null;
      --  Virtual method to override the surface format for a custom class extending Mesh. (Godot's
      --  _surface_get_format; in full: Godot.Mesh.Extension)
      Surface_Get_Format :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      --  Virtual method to override the surface primitive type for a custom class extending Mesh. (Godot's
      --  _surface_get_primitive_type; in full: Godot.Mesh.Extension)
      Surface_Get_Primitive_Type :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      --  Virtual method to override the setting of a Material at the given Index for a custom class extending
      --  Mesh. (Godot's _surface_set_material; in full: Godot.Mesh.Extension)
      Surface_Set_Material :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := null;
      --  Virtual method to override the surface material for a custom class extending Mesh. (Godot's
      --  _surface_get_material; in full: Godot.Mesh.Extension)
      Surface_Get_Material :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := null;
      --  Virtual method to override the number of blend shapes for a custom class extending Mesh. (Godot's
      --  _get_blend_shape_count; in full: Godot.Mesh.Extension)
      Get_Blend_Shape_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Virtual method to override the retrieval of blend shape names for a custom class extending Mesh.
      --  (Godot's _get_blend_shape_name; in full: Godot.Mesh.Extension)
      Get_Blend_Shape_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := null;
      --  Virtual method to override the names of blend shapes for a custom class extending Mesh. (Godot's
      --  _set_blend_shape_name; in full: Godot.Mesh.Extension)
      Set_Blend_Shape_Name :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := null;
      --  Virtual method to override the AABB for a custom class extending Mesh. (Godot's _get_aabb; in full:
      --  Godot.Mesh.Extension)
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TextMesh", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextMesh;
