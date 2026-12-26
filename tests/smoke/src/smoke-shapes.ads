with Godot.RefCounted;

--  Classes Godot makes no object of: AdaShape, a virtual class, only through scripts extending it (shape.gd);
--  AdaBase, an abstract class, only through other extension classes (none here).
private package Smoke.Shapes is

   type Shape is new Godot.RefCounted.RefCounted with null record;

   package Shape_Class is new Godot.RefCounted.Extension (Shape, "AdaShape", Is_Virtual => True);

   type Base is new Godot.RefCounted.RefCounted with null record;

   package Base_Class is new Godot.RefCounted.Extension (Base, "AdaBase", Is_Abstract => True);

   procedure Register;

end Smoke.Shapes;
