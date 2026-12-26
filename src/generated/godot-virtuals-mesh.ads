--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
with Godot.Mesh;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Mesh.
package Godot.Virtuals.Mesh is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Surface_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer;
   procedure Surface_Get_Array_Len (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer;
   procedure Surface_Get_Array_Index_Len (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray;
   procedure Surface_Get_Arrays (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray;
   procedure Surface_Get_Blend_Shape_Arrays (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary;
   procedure Surface_Get_Lods (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32;
   procedure Surface_Get_Format (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32;
   procedure Surface_Get_Primitive_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class);
   procedure Surface_Set_Material (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class;
   procedure Surface_Get_Material (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Blend_Shape_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName;
   procedure Get_Blend_Shape_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName);
   procedure Set_Blend_Shape_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB;
   procedure Get_Aabb (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Mesh;
