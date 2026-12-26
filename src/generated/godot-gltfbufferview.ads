--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.GLTFState;

package Godot.GLTFBufferView is

   type GLTFBufferView is new Godot.Resource.Resource with null record;

   --  A new GLTFBufferView, like GLTFBufferView.new () in GDScript.
   function Create return GLTFBufferView'Class;

   function Load_Buffer_View_Data
     (Self  : Godot.GLTFBufferView.GLTFBufferView;
      State : Godot.GLTFState.GLTFState'Class) return Godot.PackedByteArray;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFBufferView.GLTFBufferView'Class;

   function To_Dictionary (Self : Godot.GLTFBufferView.GLTFBufferView) return Godot.Dictionary;

   function Get_Buffer (Self : Godot.GLTFBufferView.GLTFBufferView) return Integer;

   procedure Set_Buffer (Self : Godot.GLTFBufferView.GLTFBufferView; Buffer : Integer);

   function Get_Byte_Offset (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer;

   procedure Set_Byte_Offset (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Offset : Long_Long_Integer);

   function Get_Byte_Length (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer;

   procedure Set_Byte_Length (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Length : Long_Long_Integer);

   function Get_Byte_Stride (Self : Godot.GLTFBufferView.GLTFBufferView) return Long_Long_Integer;

   procedure Set_Byte_Stride (Self : Godot.GLTFBufferView.GLTFBufferView; Byte_Stride : Long_Long_Integer);

   function Get_Indices (Self : Godot.GLTFBufferView.GLTFBufferView) return Boolean;

   procedure Set_Indices (Self : Godot.GLTFBufferView.GLTFBufferView; Indices : Boolean);

   function Get_Vertex_Attributes (Self : Godot.GLTFBufferView.GLTFBufferView) return Boolean;

   procedure Set_Vertex_Attributes (Self : Godot.GLTFBufferView.GLTFBufferView; Is_Attributes : Boolean);

   --  Make Extended, an Ada type derived from GLTFBufferView, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFBufferView.GLTFBufferView with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.GLTFBufferView;
