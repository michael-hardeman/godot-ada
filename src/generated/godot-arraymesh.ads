--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Mesh;
with Godot.Signals;
with Interfaces;
limited with Godot.Material;

package Godot.ArrayMesh is

   type ArrayMesh is new Godot.Mesh.Mesh with null record;

   --  A new ArrayMesh, like ArrayMesh.new () in GDScript.
   function Create return ArrayMesh'Class;

   procedure Add_Blend_Shape (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.StringName);

   function Get_Blend_Shape_Count (Self : Godot.ArrayMesh.ArrayMesh) return Integer;

   function Get_Blend_Shape_Name (Self : Godot.ArrayMesh.ArrayMesh; Index : Integer) return Godot.StringName;

   procedure Set_Blend_Shape_Name
     (Self  : Godot.ArrayMesh.ArrayMesh;
      Index : Integer;
      Name  : Godot.StringName);

   procedure Clear_Blend_Shapes (Self : Godot.ArrayMesh.ArrayMesh);

   procedure Set_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh; Mode : Godot.Mesh.BlendShapeMode);

   function Get_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh) return Godot.Mesh.BlendShapeMode;

   --  Godot types: Blend_Shapes is Array[Array].
   procedure Add_Surface_From_Arrays
     (Self         : Godot.ArrayMesh.ArrayMesh;
      Primitive    : Godot.Mesh.PrimitiveType;
      Arrays       : Godot.GArray;
      Blend_Shapes : Godot.GArray := Godot.Empty;
      Lods         : Godot.Dictionary := Godot.Empty;
      Flags        : Godot.Mesh.ArrayFormat := Godot.Mesh.ArrayFormat (0));

   procedure Clear_Surfaces (Self : Godot.ArrayMesh.ArrayMesh);

   procedure Surface_Remove (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer);

   procedure Surface_Update_Vertex_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   procedure Surface_Update_Attribute_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   procedure Surface_Update_Skin_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   function Surface_Get_Array_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer;

   function Surface_Get_Array_Index_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer;

   function Surface_Get_Format (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.Mesh.ArrayFormat;

   function Surface_Get_Primitive_Type
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer) return Godot.Mesh.PrimitiveType;

   function Surface_Find_By_Name (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.GString) return Integer;

   procedure Surface_Set_Name
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Name     : Godot.GString);

   function Surface_Get_Name (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.GString;

   procedure Regen_Normal_Maps (Self : Godot.ArrayMesh.ArrayMesh);

   function Lightmap_Unwrap
     (Self       : Godot.ArrayMesh.ArrayMesh;
      Transform  : Godot.Transform3D;
      Texel_Size : Float) return Godot.Global_Scope.Error;

   --  Lightmap_Unwrap, raising Godot_Error unless the result is OK.
   procedure Lightmap_Unwrap
     (Self       : Godot.ArrayMesh.ArrayMesh;
      Transform  : Godot.Transform3D;
      Texel_Size : Float);

   procedure Set_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh; Aabb_Value : Godot.AABB);

   function Get_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh) return Godot.AABB;

   procedure Set_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh; Mesh : Godot.ArrayMesh.ArrayMesh'Class);

   function Get_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Make Extended, an Ada type derived from ArrayMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ArrayMesh.ArrayMesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "ArrayMesh", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ArrayMesh;
