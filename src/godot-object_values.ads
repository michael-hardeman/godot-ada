--  Variant conversions for one engine class, so the typed generics of an Extension take it as an argument, result,
--  property or signal value:
--
--     package Layers is new Godot.Object_Values (Godot.TileMapLayer.TileMapLayer);
--     use Layers;
--     package Attach_Method is new Map_Class.Procedure_1 (TileMapLayer.TileMapLayer, Attach, "attach", "layer");
--
--  GDScript sees the argument as an Object; From_Variant raises Godot_Error unless it is a Class.
generic
   type Class is new Wrapper with private;
package Godot.Object_Values is

   function From_Variant (Item : Variant) return Class;
   function To_Variant (Item : Class) return Variant;
   function Kind_Of (Item : access Class) return Variant_Type;

end Godot.Object_Values;
