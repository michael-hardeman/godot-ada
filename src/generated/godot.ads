--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Ada.Finalization;
with Interfaces;
with System;

--  Godot's built-in types, as GDScript has them: Vector2, Color, GString, GArray, Dictionary, Variant...
--  Engine classes are in child packages named after the class: Godot.Node, Godot.Node2D, Godot.Input...
--
--  Names: types keep Godot's spelling (Vector2i, Transform2D). Godot's String, Array and Range are GString, GArray and
--  GRange, since Ada already uses those names. Methods and parameters are Ada style: get_node is Get_Node.
--  Godot's int is Long_Long_Integer and float is Long_Float, unless the API says the value is 32-bit.
--
--  Values of the types with storage in the engine (GString, GArray, Dictionary, Variant...) can only exist while
--  the engine has your library loaded: declare them in subprograms and records, never at library level.
package Godot is

   --  Every engine object is a Wrapper: a reference to an object that lives in the engine. Copying a wrapper copies
   --  the reference, not the object. A wrapper of a RefCounted object (a Resource, for example) keeps it alive.
   type Wrapper is abstract tagged private;

   --  A default-initialized wrapper refers to no object. Pass one where Godot accepts null.
   function Is_Null (Item : Wrapper'Class) return Boolean;

   --  The engine object, for calls through Godot.Thin. Item keeps it alive while you use it.
   function Handle (Item : Wrapper'Class) return System.Address;

   --  The engine refused or could not do what was asked; the message says what.
   Godot_Error : exception;

   ---------------
   -- Built-ins --
   ---------------

   REAL_IS_DOUBLE : constant Boolean := False;

   --  A built-in type for strings.
   --
   --  This is the built-in string Variant type (and the one used by GDScript). Strings may contain any number of
   --  Unicode characters, and expose methods useful for manipulating and generating strings. Strings are
   --  reference-counted and use a copy-on-write approach (every modification to a string returns a new String),
   --  so passing them around is cheap in resources.
   --  Some string methods have corresponding variations. Variations suffixed with n (Countn, Findn, Replacen,
   --  etc.) are case-insensitive (they make no distinction between uppercase and lowercase letters). Method
   --  variations prefixed with r (Rfind, Rsplit, etc.) are reversed, and start from the end of the string,
   --  instead of the beginning.
   --  To convert any Variant to or from a string, see @GlobalScope.Str, @GlobalScope.Str_To_Var, and
   --  @GlobalScope.Var_To_Str.
   --  Note: In a boolean context, a string will evaluate to false if it is empty (""). Otherwise, a string will
   --  always evaluate to true.
   type GString is private with String_Literal => GString_Literal;

   --  A 2D vector using floating-point coordinates.
   --
   --  A 2-element structure that can be used to represent 2D coordinates or any other pair of numeric values.
   --  It uses floating-point coordinates. By default, these floating-point values use 32-bit precision, unlike
   --  float which is always 64-bit. If double precision is needed, compile the engine with the option
   --  precision=double.
   --  See Vector2i for its integer counterpart.
   --  Note: In a boolean context, a Vector2 will evaluate to false if it's equal to Vector2(0, 0). Otherwise, a
   --  Vector2 will always evaluate to true.
   type Vector2 is record
      X : Float;
      Y : Float;
   end record
     with Convention => C;

   --  A 2D vector using integer coordinates.
   --
   --  A 2-element structure that can be used to represent 2D grid coordinates or any other pair of integers.
   --  It uses integer coordinates and is therefore preferable to Vector2 when exact precision is required. Note
   --  that the values are limited to 32 bits, and unlike Vector2 this cannot be configured with an engine build
   --  option. Use int or PackedInt64Array if 64-bit values are needed.
   --  Note: In a boolean context, a Vector2i will evaluate to false if it's equal to Vector2i(0, 0). Otherwise,
   --  a Vector2i will always evaluate to true.
   type Vector2i is record
      X : Integer;
      Y : Integer;
   end record
     with Convention => C;

   --  A 2D axis-aligned bounding box using floating-point coordinates.
   --
   --  The Rect2 built-in Variant type represents an axis-aligned rectangle in a 2D space. It is defined by its
   --  position and size, which are Vector2. It is frequently used for fast overlap tests (see Intersects).
   --  Although Rect2 itself is axis-aligned, it can be combined with Transform2D to represent a rotated or
   --  skewed rectangle.
   --  For integer coordinates, use Rect2i. The 3D equivalent to Rect2 is AABB.
   --  Note: Negative values for size are not supported. With negative size, most Rect2 methods do not work
   --  correctly. Use Abs_Value to get an equivalent Rect2 with a non-negative size.
   --  Note: In a boolean context, a Rect2 evaluates to false if both position and size are zero (equal to
   --  Vector2.ZERO). Otherwise, it always evaluates to true.
   type Rect2 is record
      Position : Godot.Vector2;
      Size     : Godot.Vector2;
   end record
     with Convention => C;

   --  A 2D axis-aligned bounding box using integer coordinates.
   --
   --  The Rect2i built-in Variant type represents an axis-aligned rectangle in a 2D space, using integer
   --  coordinates. It is defined by its position and size, which are Vector2i. Because it does not rotate, it is
   --  frequently used for fast overlap tests (see Intersects).
   --  For floating-point coordinates, see Rect2.
   --  Note: Negative values for size are not supported. With negative size, most Rect2i methods do not work
   --  correctly. Use Abs_Value to get an equivalent Rect2i with a non-negative size.
   --  Note: In a boolean context, a Rect2i evaluates to false if both position and size are zero (equal to
   --  Vector2i.ZERO). Otherwise, it always evaluates to true.
   type Rect2i is record
      Position : Godot.Vector2i;
      Size     : Godot.Vector2i;
   end record
     with Convention => C;

   --  A 3D vector using floating-point coordinates.
   --
   --  A 3-element structure that can be used to represent 3D coordinates or any other triplet of numeric values.
   --  It uses floating-point coordinates. By default, these floating-point values use 32-bit precision, unlike
   --  float which is always 64-bit. If double precision is needed, compile the engine with the option
   --  precision=double.
   --  See Vector3i for its integer counterpart.
   --  Note: In a boolean context, a Vector3 will evaluate to false if it's equal to Vector3(0, 0, 0). Otherwise,
   --  a Vector3 will always evaluate to true.
   type Vector3 is record
      X : Float;
      Y : Float;
      Z : Float;
   end record
     with Convention => C;

   --  A 3D vector using integer coordinates.
   --
   --  A 3-element structure that can be used to represent 3D grid coordinates or any other triplet of integers.
   --  It uses integer coordinates and is therefore preferable to Vector3 when exact precision is required. Note
   --  that the values are limited to 32 bits, and unlike Vector3 this cannot be configured with an engine build
   --  option. Use int or PackedInt64Array if 64-bit values are needed.
   --  Note: In a boolean context, a Vector3i will evaluate to false if it's equal to Vector3i(0, 0, 0).
   --  Otherwise, a Vector3i will always evaluate to true.
   type Vector3i is record
      X : Integer;
      Y : Integer;
      Z : Integer;
   end record
     with Convention => C;

   --  A 2x3 matrix representing a 2D transformation.
   --
   --  The Transform2D built-in Variant type is a 2x3 matrix (https://en.wikipedia.org/wiki/Matrix_(mathematics))
   --  representing a transformation in 2D space. It contains three Vector2 values: x, y, and origin. Together,
   --  they can represent translation, rotation, scale, and skew.
   --  The x and y axes form a 2x2 matrix, known as the transform's basis. The length of each axis
   --  (Vector2.Length) influences the transform's scale, while the direction of all axes influence the rotation.
   --  Usually, both axes are perpendicular to one another. However, when you rotate one axis individually, the
   --  transform becomes skewed. Applying a skewed transform to a 2D sprite will make the sprite appear
   --  distorted.
   --  For a general introduction, see the Matrices and transforms
   --  ($DOCS_URL/tutorials/math/matrices_and_transforms.html) tutorial.
   --  Note: Unlike Transform3D, there is no 2D equivalent to the Basis type. All mentions of "basis" refer to
   --  the x and y components of Transform2D.
   --  Note: In a boolean context, a Transform2D will evaluate to false if it's equal to IDENTITY. Otherwise, a
   --  Transform2D will always evaluate to true.
   type Transform2D is record
      X      : Godot.Vector2;
      Y      : Godot.Vector2;
      Origin : Godot.Vector2;
   end record
     with Convention => C;

   --  A 4D vector using floating-point coordinates.
   --
   --  A 4-element structure that can be used to represent 4D coordinates or any other quadruplet of numeric
   --  values.
   --  It uses floating-point coordinates. By default, these floating-point values use 32-bit precision, unlike
   --  float which is always 64-bit. If double precision is needed, compile the engine with the option
   --  precision=double.
   --  See Vector4i for its integer counterpart.
   --  Note: In a boolean context, a Vector4 will evaluate to false if it's equal to Vector4(0, 0, 0, 0).
   --  Otherwise, a Vector4 will always evaluate to true.
   type Vector4 is record
      X : Float;
      Y : Float;
      Z : Float;
      W : Float;
   end record
     with Convention => C;

   --  A 4D vector using integer coordinates.
   --
   --  A 4-element structure that can be used to represent 4D grid coordinates or any other quadruplet of
   --  integers.
   --  It uses integer coordinates and is therefore preferable to Vector4 when exact precision is required. Note
   --  that the values are limited to 32 bits, and unlike Vector4 this cannot be configured with an engine build
   --  option. Use int or PackedInt64Array if 64-bit values are needed.
   --  Note: In a boolean context, a Vector4i will evaluate to false if it's equal to Vector4i(0, 0, 0, 0).
   --  Otherwise, a Vector4i will always evaluate to true.
   type Vector4i is record
      X : Integer;
      Y : Integer;
      Z : Integer;
      W : Integer;
   end record
     with Convention => C;

   --  A plane in Hessian normal form.
   --
   --  Represents a normalized plane equation. normal is the normal of the plane (a, b, c normalized), and d is
   --  the distance from the origin to the plane (in the direction of "normal"). "Over" or "Above" the plane is
   --  considered the side of the plane towards where the normal is pointing.
   --  Note: In a boolean context, a plane will evaluate to false if all its components equal 0. Otherwise, a
   --  plane will always evaluate to true.
   type Plane is record
      Normal : Godot.Vector3;
      D      : Float;
   end record
     with Convention => C;

   --  A unit quaternion used for representing 3D rotations.
   --
   --  The Quaternion built-in Variant type is a 4D data structure that represents rotation in the form of a
   --  Hamilton convention quaternion (https://en.wikipedia.org/wiki/Quaternions_and_spatial_rotation). Compared
   --  to the Basis type which can store both rotation and scale, quaternions can only store rotation.
   --  A Quaternion is composed by 4 floating-point components: w, x, y, and z. These components are very compact
   --  in memory, and because of this some operations are more efficient and less likely to cause floating-point
   --  errors. Methods such as Get_Angle, Get_Axis, and Slerp are faster than their Basis counterparts.
   --  For a great introduction to quaternions, see this video by 3Blue1Brown
   --  (https://www.youtube.com/watch?v=d4EgbgTm0Bg). You do not need to know the math behind quaternions, as
   --  Godot provides several helper methods that handle it for you. These include Slerp and
   --  Spherical_Cubic_Interpolate, as well as the * operator.
   --  Note: Quaternions must be normalized before being used for rotation (see Normalized).
   --  Note: Similarly to Vector2 and Vector3, the components of a quaternion use 32-bit precision by default,
   --  unlike float which is always 64-bit. If double precision is needed, compile the engine with the option
   --  precision=double.
   --  Note: In a boolean context, a quaternion will evaluate to false if it's equal to IDENTITY. Otherwise, a
   --  quaternion will always evaluate to true.
   type Quaternion is record
      X : Float;
      Y : Float;
      Z : Float;
      W : Float;
   end record
     with Convention => C;

   --  A 3D axis-aligned bounding box.
   --
   --  The AABB built-in Variant type represents an axis-aligned bounding box in a 3D space. It is defined by its
   --  position and size, which are Vector3. It is frequently used for fast overlap tests (see Intersects).
   --  Although AABB itself is axis-aligned, it can be combined with Transform3D to represent a rotated or skewed
   --  bounding box.
   --  It uses floating-point coordinates. The 2D counterpart to AABB is Rect2. There is no version of AABB that
   --  uses integer coordinates.
   --  Note: Negative values for size are not supported. With negative size, most AABB methods do not work
   --  correctly. Use Abs_Value to get an equivalent AABB with a non-negative size.
   --  Note: In a boolean context, an AABB evaluates to false if both position and size are zero (equal to
   --  Vector3.ZERO). Otherwise, it always evaluates to true.
   type AABB is record
      Position : Godot.Vector3;
      Size     : Godot.Vector3;
   end record
     with Convention => C;

   --  A 3x3 matrix for representing 3D rotation and scale.
   --
   --  The Basis built-in Variant type is a 3x3 matrix (https://en.wikipedia.org/wiki/Matrix_(mathematics)) used
   --  to represent 3D rotation, scale, and shear. It is frequently used within a Transform3D.
   --  A Basis is composed by 3 axis vectors, each representing a column of the matrix: x, y, and z. The length
   --  of each axis (Vector3.Length) influences the basis's scale, while the direction of all axes influence the
   --  rotation. Usually, these axes are perpendicular to one another. However, when you rotate any axis
   --  individually, the basis becomes sheared. Applying a sheared basis to a 3D model will make the model appear
   --  distorted.
   --  A Basis is:
   --  - Orthogonal if its axes are perpendicular to each other.
   --  - Normalized if the length of every axis is 1.0.
   --  - Uniform if all axes share the same length (see Get_Scale).
   --  - Orthonormal if it is both orthogonal and normalized, which allows it to only represent rotations (see
   --  Orthonormalized).
   --  - Conformal if it is both orthogonal and uniform, which ensures it is not distorted.
   --  For a general introduction, see the Matrices and transforms
   --  ($DOCS_URL/tutorials/math/matrices_and_transforms.html) tutorial.
   --  Note: Godot uses a right-handed coordinate system (https://en.wikipedia.org/wiki/Right-hand_rule), which
   --  is a common standard. For directions, the convention for built-in types like Camera3D is for -Z to point
   --  forward (+X is right, +Y is up, and +Z is back). Other objects may use different direction conventions.
   --  For more information, see the 3D asset direction conventions ($DOCS_URL/tutorials/assets_pipeline/importin
   --  g_3d_scenes/model_export_considerations.html#d-asset-direction-conventions) tutorial.
   --  Note: The basis matrices are exposed as column-major
   --  (https://www.mindcontrol.org/~hplus/graphics/matrix-layout.html) order, which is the same as OpenGL.
   --  However, they are stored internally in row-major order, which is the same as DirectX.
   --  Note: In a boolean context, a basis will evaluate to false if it's equal to IDENTITY. Otherwise, a basis
   --  will always evaluate to true.
   type Basis is record
      Row_X : Godot.Vector3;
      Row_Y : Godot.Vector3;
      Row_Z : Godot.Vector3;
   end record
     with Convention => C;

   --  A 3x4 matrix representing a 3D transformation.
   --
   --  The Transform3D built-in Variant type is a 3x4 matrix representing a transformation in 3D space. It
   --  contains a Basis, which on its own can represent rotation, scale, and shear. Additionally, combined with
   --  its own origin, the transform can also represent a translation.
   --  For a general introduction, see the Matrices and transforms
   --  ($DOCS_URL/tutorials/math/matrices_and_transforms.html) tutorial.
   --  Note: Godot uses a right-handed coordinate system (https://en.wikipedia.org/wiki/Right-hand_rule), which
   --  is a common standard. For directions, the convention for built-in types like Camera3D is for -Z to point
   --  forward (+X is right, +Y is up, and +Z is back). Other objects may use different direction conventions.
   --  For more information, see the 3D asset direction conventions ($DOCS_URL/tutorials/assets_pipeline/importin
   --  g_3d_scenes/model_export_considerations.html#d-asset-direction-conventions) tutorial.
   --  Note: In a boolean context, a Transform3D will evaluate to false if it's equal to IDENTITY. Otherwise, a
   --  Transform3D will always evaluate to true.
   type Transform3D is record
      Basis  : Godot.Basis;
      Origin : Godot.Vector3;
   end record
     with Convention => C;

   --  A 4x4 matrix for 3D projective transformations.
   --
   --  A 4x4 matrix used for 3D projective transformations. It can represent transformations such as translation,
   --  rotation, scaling, shearing, and perspective division. It consists of four Vector4 columns.
   --  For purely linear transformations (translation, rotation, and scale), it is recommended to use
   --  Transform3D, as it is more performant and requires less memory.
   --  Used internally as Camera3D's projection matrix.
   --  Note: In a boolean context, a projection will evaluate to false if it's equal to IDENTITY. Otherwise, a
   --  projection will always evaluate to true.
   type Projection is record
      X : Godot.Vector4;
      Y : Godot.Vector4;
      Z : Godot.Vector4;
      W : Godot.Vector4;
   end record
     with Convention => C;

   --  A color represented in RGBA format.
   --
   --  A color represented in RGBA format by a red (r), green (g), blue (b), and alpha (a) component. Each
   --  component is a 32-bit floating-point value, usually ranging from 0.0 to 1.0. Some properties (such as
   --  CanvasItem.modulate) may support values greater than 1.0, for overbright or HDR (High Dynamic Range)
   --  colors.
   --  Colors can be created in a number of ways: By the various Color constructors, by static methods such as
   --  From_Hsv, and by using a name from the set of standardized colors based on X11 color names
   --  (https://en.wikipedia.org/wiki/X11_color_names) with the addition of TRANSPARENT.
   --  Color constants cheatsheet
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/color_constants.png)
   --  Although Color may be used to store values of any encoding, the red (r), green (g), and blue (b)
   --  properties of Color are expected by Godot to be encoded using the nonlinear sRGB transfer function
   --  (https://en.wikipedia.org/wiki/SRGB#Transfer_function_(%22gamma%22)) unless otherwise stated. This color
   --  encoding is used by many traditional art and web tools, making it easy to match colors between Godot and
   --  these tools. Godot uses Rec. ITU-R BT.709 (https://en.wikipedia.org/wiki/Rec._709) color primaries, which
   --  are used by the sRGB standard.
   --  All physical simulation, such as lighting calculations, and colorimetry transformations, such as
   --  Get_Luminance, must be performed on linearly encoded values to produce correct results. When performing
   --  these calculations, convert Color to and from linear encoding using Srgb_To_Linear and Linear_To_Srgb.
   --  Note: In a boolean context, a Color will evaluate to false if it is equal to Color(0, 0, 0, 1) (opaque
   --  black). Otherwise, a Color will always evaluate to true.
   --  Note: In C#, color constants are defined in the Colors static class instead of [code
   --  skip-lint]Color[/code]. Additionally, named colors use PascalCase syntax instead of UPPER_SNAKE_CASE. For
   --  example, [code skip-lint]Color.ALICE_BLUE[/code] in GDScript is [code skip-lint]Colors.AliceBlue[/code] in
   --  C#.
   --  [note]Color has a constructor that accepts an integer parameter not listed below. The integer must be a
   --  32-bit unsigned value and is best specified in hexadecimal, e.g. Color(0xRRGGBBAA). The alpha value must
   --  always be specified, as 0xRRGGBB would be interpreted as 0x00RRGGBB instead.[/note]
   type Color is record
      R : Float;
      G : Float;
      B : Float;
      A : Float;
   end record
     with Convention => C;

   --  A built-in type for unique strings.
   --
   --  StringNames are immutable strings designed for general-purpose representation of unique names (also called
   --  "string interning"). Two StringNames with the same value are the same object. Comparing them is extremely
   --  fast compared to regular Strings.
   --  You will usually pass a String to methods expecting a StringName and it will be automatically converted
   --  (often at compile time), but in rare cases you can construct a StringName ahead of time with the
   --  StringName constructor or, in GDScript, the literal syntax &"example". Manually constructing a StringName
   --  allows you to control when the conversion from String occurs or to use the literal and prevent conversions
   --  entirely.
   --  See also NodePath, which is a similar concept specifically designed to store pre-parsed scene tree paths.
   --  All of String's methods are available in this class too. They convert the StringName into a string, and
   --  they also return a string. This is highly inefficient and should only be used if the string is desired.
   --  Note: In C#, an explicit conversion to System.String is required to use the methods listed on this page.
   --  Use the ToString() method to cast a StringName to a string, and then use the equivalent methods in
   --  System.String or StringExtensions.
   --  Note: In a boolean context, a StringName will evaluate to false if it is empty (StringName("")).
   --  Otherwise, a StringName will always evaluate to true.
   type StringName is private with String_Literal => StringName_Literal;

   --  A pre-parsed scene tree path.
   --
   --  The NodePath built-in Variant type represents a path to a node or property in a hierarchy of nodes. It is
   --  designed to be efficiently passed into many built-in methods (such as Node.Get_Node, Object.Set_Indexed,
   --  Tween.Tween_Property, etc.) without a hard dependence on the node or property they point to.
   --  A node path is represented as a String composed of slash-separated (/) node names and colon-separated (:)
   --  property names (also called "subnames"). Similar to a filesystem path, ".." and "." are special node
   --  names. They refer to the parent node and the current node, respectively.
   --  The following examples are paths relative to the current node:
   --
   --    ^"A"     # Points to the direct child A.
   --    ^"A/B"   # Points to A's child B.
   --    ^"."     # Points to the current node.
   --    ^".."    # Points to the parent node.
   --    ^"../C"  # Points to the sibling node C.
   --    ^"../.." # Points to the grandparent node.
   --
   --  A leading slash means the path is absolute, and begins from the SceneTree:
   --
   --    ^"/root"            # Points to the SceneTree's root Window.
   --    ^"/root/Title"      # May point to the main scene's root node named "Title".
   --    ^"/root/Global"     # May point to an autoloaded node or scene named "Global".
   --
   --  Despite their name, node paths may also point to a property:
   --
   --    ^":position"           # Points to this object's position.
   --    ^":position:x"         # Points to this object's position in the x axis.
   --    ^"Camera3D:rotation:y" # Points to the child Camera3D and its y rotation.
   --    ^"/root:size:x"        # Points to the root Window and its width.
   --
   --  In some situations, it's possible to omit the leading : when pointing to an object's property. As an
   --  example, this is the case with Object.Set_Indexed and Tween.Tween_Property, as those methods call
   --  NodePath.Get_As_Property_Path under the hood. However, it's generally recommended to keep the : prefix.
   --  Node paths cannot check whether they are valid and may point to nodes or properties that do not exist.
   --  Their meaning depends entirely on the context in which they're used.
   --  You usually do not have to worry about the NodePath type, as strings are automatically converted to the
   --  type when necessary. There are still times when defining node paths is useful. For example, exported
   --  NodePath properties allow you to easily select any node within the currently edited scene. They are also
   --  automatically updated when moving, renaming or deleting nodes in the scene tree editor. See also
   --  @GDScript.@export_node_path.
   --  See also StringName, which is a similar type designed for optimized strings.
   --  Note: In a boolean context, a NodePath will evaluate to false if it is empty (NodePath("")). Otherwise, a
   --  NodePath will always evaluate to true.
   type NodePath is private with String_Literal => NodePath_Literal;

   --  A handle for a Resource's unique identifier.
   --
   --  The RID Variant type is used to access a low-level resource by its unique ID. RIDs are opaque, which means
   --  they do not grant access to the resource by themselves. They are used by the low-level server classes,
   --  such as DisplayServer, RenderingServer, TextServer, etc.
   --  A low-level resource may correspond to a high-level Resource, such as Texture or Mesh.
   --  Note: RIDs are only useful during the current session. It won't correspond to a similar resource if sent
   --  over a network, or loaded from a file at a later time.
   --  Note: In a boolean context, an RID will evaluate to false if it has the invalid ID 0. Otherwise, an RID
   --  will always evaluate to true. This is equivalent to calling Is_Valid.
   type RID is private;

   --  A built-in type representing a method or a standalone function.
   --
   --  Callable is a built-in Variant type that represents a function. It can either be a method within an Object
   --  instance, or a custom callable used for different purposes (see Is_Custom). Like all Variant types, it can
   --  be stored in variables and passed to other functions. It is most commonly used for signal callbacks.
   --
   --    func print_args(arg1, arg2, arg3 = ""):
   --        prints(arg1, arg2, arg3)
   --
   --    func test():
   --        var callable = Callable(self, "print_args")
   --        callable.call("hello", "world")  # Prints "hello world ".
   --        callable.call(Vector2.UP, 42, callable)  # Prints "(0.0, -1.0) 42 Node(node.gd)::print_args"
   --        callable.call("invalid")  # Invalid call, should have at least 2 arguments.
   --
   --  In GDScript, it's possible to create lambda functions within a method. Lambda functions are custom
   --  callables that are not associated with an Object instance. Optionally, lambda functions can also be named.
   --  The name will be displayed in the debugger, or when calling Get_Method.
   --
   --    func _init():
   --        var my_lambda = func (message):
   --            print(message)
   --
   --        # Prints "Hello everyone!"
   --        my_lambda.call("Hello everyone!")
   --
   --        # Prints "Attack!", when the button_pressed signal is emitted.
   --        button_pressed.connect(func(): print("Attack!"))
   --
   --  In GDScript, you can access methods and global functions as Callables:
   --
   --    tween.tween_callback(node.queue_free)  # Object methods.
   --    tween.tween_callback(array.clear)  # Methods of built-in types.
   --    tween.tween_callback(print.bind("Test"))  # Global functions.
   --
   --  Note: Dictionary does not support the above due to ambiguity with keys.
   --
   --    var dictionary = { "hello": "world" }
   --
   --    # This will not work, `clear` is treated as a key.
   --    tween.tween_callback(dictionary.clear)
   --
   --    # This will work.
   --    tween.tween_callback(Callable.create(dictionary, "clear"))
   --
   --  Note: In a boolean context, a callable will evaluate to false if it's null (see Is_Null). Otherwise, a
   --  callable will always evaluate to true.
   type Callable is private;

   --  A built-in type representing a signal of an Object.
   --
   --  Signal is a built-in Variant type that represents a signal of an Object instance. Like all Variant types,
   --  it can be stored in variables and passed to functions. Signals allow all connected Callables (and by
   --  extension their respective objects) to listen and react to events, without directly referencing one
   --  another. This keeps the code flexible and easier to manage. You can check whether an Object has a given
   --  signal name using Object.Has_Signal.
   --  In GDScript, signals can be declared with the signal keyword. In C#, you may use the [Signal] attribute on
   --  a delegate.
   --
   --    signal attacked
   --
   --    # Additional arguments may be declared.
   --    # These arguments must be passed when the signal is emitted.
   --    signal item_dropped(item_name, amount)
   --
   --  Connecting signals is one of the most common operations in Godot and the API gives many options to do so,
   --  which are described further down. The code block below shows the recommended approach.
   --
   --    func _ready():
   --        var button = Button.new()
   --        # `button_down` here is a Signal Variant type. We therefore call the Signal.connect() method, not Object.co
   --  nnect().
   --        # See discussion below for a more in-depth overview of the API.
   --        button.button_down.connect(_on_button_down)
   --
   --        # This assumes that a `Player` class exists, which defines a `hit` signal.
   --        var player = Player.new()
   --        # We use Signal.connect() again, and we also use the Callable.bind() method,
   --        # which returns a new Callable with the parameter binds.
   --        player.hit.connect(_on_player_hit.bind("sword", 100))
   --
   --    func _on_button_down():
   --        print("Button down!")
   --
   --    func _on_player_hit(weapon_type, damage):
   --        print("Hit with weapon %s for %d damage." % [weapon_type, damage])
   --
   --  [code skip-lint]Object.connect()[/code] or [code skip-lint]Signal.connect()[/code]?
   --  As seen above, the recommended method to connect signals is not Object.Connect. The code block below shows
   --  the four options for connecting signals, using either this legacy method or the recommended
   --  Signal.Connect, and using either an implicit Callable or a manually defined one.
   --
   --    func _ready():
   --        var button = Button.new()
   --        # Option 1: Object.connect() with an implicit Callable for the defined function.
   --        button.connect("button_down", _on_button_down)
   --        # Option 2: Object.connect() with a constructed Callable using a target object and method name.
   --        button.connect("button_down", Callable(self, "_on_button_down"))
   --        # Option 3: Signal.connect() with an implicit Callable for the defined function.
   --        button.button_down.connect(_on_button_down)
   --        # Option 4: Signal.connect() with a constructed Callable using a target object and method name.
   --        button.button_down.connect(Callable(self, "_on_button_down"))
   --
   --    func _on_button_down():
   --        print("Button down!")
   --
   --  While all options have the same outcome (button's BaseButton.button_down signal will be connected to
   --  _on_button_down), option 3 offers the best validation: it will print a compile-time error if either the
   --  button_down Signal or the _on_button_down Callable are not defined. On the other hand, option 2 only
   --  relies on string names and will only be able to validate either names at runtime: it will generate an
   --  error at runtime if "button_down" is not a signal, or if "_on_button_down" is not a method in the object
   --  self. The main reason for using options 1, 2, or 4 would be if you actually need to use strings (e.g. to
   --  connect signals programmatically based on strings read from a configuration file). Otherwise, option 3 is
   --  the recommended (and fastest) method.
   --  Binding and passing parameters:
   --  The syntax to bind parameters is through Callable.Bind, which returns a copy of the Callable with its
   --  parameters bound.
   --  When calling Emit or Object.Emit_Signal, the signal parameters can be also passed. The examples below show
   --  the relationship between these signal parameters and bound parameters.
   --
   --    func _ready():
   --        # This assumes that a `Player` class exists, which defines a `hit` signal.
   --        var player = Player.new()
   --        # Using Callable.bind().
   --        player.hit.connect(_on_player_hit.bind("sword", 100))
   --
   --        # Parameters added when emitting the signal are passed first.
   --        player.hit.emit("Dark lord", 5)
   --
   --    # We pass two arguments when emitting (`hit_by`, `level`),
   --    # and bind two more arguments when connecting (`weapon_type`, `damage`).
   --    func _on_player_hit(hit_by, level, weapon_type, damage):
   --        print("Hit by %s (level %d) with weapon %s for %d damage." % [hit_by, level, weapon_type, damage])
   --
   --  Note: In a boolean context, a signal will evaluate to false if it's null (see Is_Null). Otherwise, a
   --  signal will always evaluate to true.
   type Signal is private;

   --  A built-in data structure that holds key-value pairs.
   --
   --  Dictionaries are associative containers that contain values referenced by unique keys. Dictionaries will
   --  preserve the insertion order when adding new entries. In other programming languages, this data structure
   --  is often referred to as a hash map or an associative array.
   --  You can define a dictionary by placing a comma-separated list of key: value pairs inside curly braces {}.
   --  Creating a dictionary:
   --
   --    var my_dict = {} # Creates an empty dictionary.
   --
   --    var dict_variable_key = "Another key name"
   --    var dict_variable_value = "value2"
   --    var another_dict = {
   --        "Some key name": "value1",
   --        dict_variable_key: dict_variable_value,
   --    }
   --
   --    var points_dict = { "White": 50, "Yellow": 75, "Orange": 100 }
   --
   --    # Alternative Lua-style syntax.
   --    # Doesn't require quotes around keys, but only string constants can be used as key names.
   --    # Additionally, key names must start with a letter or an underscore.
   --    # Here, `some_key` is a string literal, not a variable!
   --    another_dict = {
   --        some_key = 42,
   --    }
   --
   --  You can access a dictionary's value by referencing its corresponding key. In the above example,
   --  points_dict["White"] will return 50. You can also write points_dict.White, which is equivalent. However,
   --  you'll have to use the bracket syntax if the key you're accessing the dictionary with isn't a fixed string
   --  (such as a number or variable).
   --
   --    @export_enum("White", "Yellow", "Orange") var my_color: String
   --    var points_dict = { "White": 50, "Yellow": 75, "Orange": 100 }
   --    func _ready():
   --        # We can't use dot syntax here as `my_color` is a variable.
   --        var points = points_dict[my_color]
   --
   --  In the above code, points will be assigned the value that is paired with the appropriate color selected in
   --  my_color.
   --  Dictionaries can contain more complex data:
   --
   --    var my_dict = {
   --        "First Array": [1, 2, 3, 4] # Assigns an Array to a String key.
   --    }
   --
   --  To add a key to an existing dictionary, access it like an existing key and assign to it:
   --
   --    var points_dict = { "White": 50, "Yellow": 75, "Orange": 100 }
   --    points_dict["Blue"] = 150 # Add "Blue" as a key and assign 150 as its value.
   --
   --  Finally, untyped dictionaries can contain different types of keys and values in the same dictionary:
   --
   --    # This is a valid dictionary.
   --    # To access the string "Nested value" below, use `my_dict.sub_dict.sub_key` or `my_dict["sub_dict"]["sub_key"]`
   --  .
   --    # Indexing styles can be mixed and matched depending on your needs.
   --    var my_dict = {
   --        "String Key": 5,
   --        4: [1, 2, 3],
   --        7: "Hello",
   --        "sub_dict": { "sub_key": "Nested value" },
   --    }
   --
   --  The keys of a dictionary can be iterated with the for keyword:
   --
   --    var groceries = { "Orange": 20, "Apple": 2, "Banana": 4 }
   --    for fruit in groceries:
   --        var amount = groceries[fruit]
   --
   --  To enforce a certain type for keys and values, you can create a typed dictionary. Typed dictionaries can
   --  only contain keys and values of the given types, or that inherit from the given classes:
   --
   --    # Creates a typed dictionary with String keys and int values.
   --    # Attempting to use any other type for keys or values will result in an error.
   --    var typed_dict: Dictionary[String, int] = {
   --        "some_key": 1,
   --        "some_other_key": 2,
   --    }
   --
   --    # Creates a typed dictionary with String keys and values of any type.
   --    # Attempting to use any other type for keys will result in an error.
   --    var typed_dict_key_only: Dictionary[String, Variant] = {
   --        "some_key": 12.34,
   --        "some_other_key": "string",
   --    }
   --
   --  Note: Dictionaries are always passed by reference. To get a copy of a dictionary which can be modified
   --  independently of the original dictionary, use Duplicate.
   --  Note: Erasing elements while iterating over dictionaries is not supported and will result in unpredictable
   --  behavior.
   --  Note: In a boolean context, a dictionary will evaluate to false if it's empty ({}). Otherwise, a
   --  dictionary will always evaluate to true.
   type Dictionary is private;

   --  A built-in data structure that holds a sequence of elements.
   --
   --  An array data structure that can contain a sequence of elements of any Variant type by default. Values can
   --  optionally be constrained to a specific type by creating a typed array. Elements are accessed by a
   --  numerical index starting at 0. Negative indices are used to count from the back (-1 is the last element,
   --  -2 is the second to last, etc.).
   --
   --    var array = ["First", 2, 3, "Last"]
   --    print(array[0])  # Prints "First"
   --    print(array[2])  # Prints 3
   --    print(array[-1]) # Prints "Last"
   --
   --    array[1] = "Second"
   --    print(array[1])  # Prints "Second"
   --    print(array[-3]) # Prints "Second"
   --
   --    # This typed array can only contain integers.
   --    # Attempting to add any other type will result in an error.
   --    var typed_array: Array[int] = [1, 2, 3]
   --
   --  Note: Arrays are always passed by reference. To get a copy of an array that can be modified independently
   --  of the original array, use Duplicate.
   --  Note: Erasing elements while iterating over arrays is not supported and will result in unpredictable
   --  behavior.
   --  Note: In a boolean context, an array will evaluate to false if it's empty ([]). Otherwise, an array will
   --  always evaluate to true.
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedInt64Array versus
   --  Array[int]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible as
   --  they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to iterate
   --  on and modify than untyped arrays.
   type GArray is private;

   --  A packed array of bytes.
   --
   --  An array specifically designed to hold bytes (integers between 0 and 255). Packs data tightly, so it saves
   --  memory for large array sizes.
   --  PackedByteArray also provides methods to encode/decode various types to/from bytes. The way values are
   --  encoded is an implementation detail and shouldn't be relied upon when interacting with external apps.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedByteArray is private;

   --  A packed array of 32-bit integers.
   --
   --  An array specifically designed to hold 32-bit integer values. Packs data tightly, so it saves memory for
   --  large array sizes.
   --  Note: This type stores signed 32-bit integers, which means it can take values in the interval [-2^31, 2^31
   --  - 1], i.e. [-2147483648, 2147483647]. Exceeding those bounds will wrap around. In comparison, int uses
   --  signed 64-bit integers which can hold much larger values. If you need to pack 64-bit integers tightly, see
   --  PackedInt64Array.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedInt32Array is private;

   --  A packed array of 64-bit integers.
   --
   --  An array specifically designed to hold 64-bit integer values. Packs data tightly, so it saves memory for
   --  large array sizes.
   --  Note: This type stores signed 64-bit integers, which means it can take values in the interval [-2^63, 2^63
   --  - 1], i.e. [-9223372036854775808, 9223372036854775807]. Exceeding those bounds will wrap around. If you
   --  only need to pack 32-bit integers tightly, see PackedInt32Array for a more memory-friendly alternative.
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedInt64Array versus
   --  Array[int]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible as
   --  they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to iterate
   --  on and modify than untyped arrays.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedInt64Array is private;

   --  A packed array of 32-bit floating-point values.
   --
   --  An array specifically designed to hold 32-bit floating-point values (float). Packs data tightly, so it
   --  saves memory for large array sizes.
   --  If you need to pack 64-bit floats tightly, see PackedFloat64Array.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedFloat32Array is private;

   --  A packed array of 64-bit floating-point values.
   --
   --  An array specifically designed to hold 64-bit floating-point values (double). Packs data tightly, so it
   --  saves memory for large array sizes.
   --  If you only need to pack 32-bit floats tightly, see PackedFloat32Array for a more memory-friendly
   --  alternative.
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedFloat64Array versus
   --  Array[float]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible as
   --  they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to iterate
   --  on and modify than untyped arrays.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedFloat64Array is private;

   --  A packed array of Strings.
   --
   --  An array specifically designed to hold Strings. Packs data tightly, so it saves memory for large array
   --  sizes.
   --  If you want to join the strings in the array, use String.Join.
   --
   --    var string_array = PackedStringArray(["hello", "world"])
   --    var string = " ".join(string_array)
   --    print(string) # "hello world"
   --
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedStringArray versus
   --  Array[String]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible as
   --  they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to iterate
   --  on and modify than untyped arrays.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedStringArray is private;

   --  A packed array of Vector2s.
   --
   --  An array specifically designed to hold Vector2. Packs data tightly, so it saves memory for large array
   --  sizes.
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedVector2Array versus
   --  Array[Vector2]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible
   --  as they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to
   --  iterate on and modify than untyped arrays.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedVector2Array is private;

   --  A packed array of Vector3s.
   --
   --  An array specifically designed to hold Vector3. Packs data tightly, so it saves memory for large array
   --  sizes.
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedVector3Array versus
   --  Array[Vector3]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible
   --  as they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to
   --  iterate on and modify than untyped arrays.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedVector3Array is private;

   --  A packed array of Colors.
   --
   --  An array specifically designed to hold Color. Packs data tightly, so it saves memory for large array
   --  sizes.
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedColorArray versus
   --  Array[Color]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible as
   --  they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to iterate
   --  on and modify than untyped arrays.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedColorArray is private;

   --  A packed array of Vector4s.
   --
   --  An array specifically designed to hold Vector4. Packs data tightly, so it saves memory for large array
   --  sizes.
   --  Differences between packed arrays, typed arrays, and untyped arrays: Packed arrays are generally faster to
   --  iterate on and modify compared to a typed array of the same type (e.g. PackedVector4Array versus
   --  Array[Vector4]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible
   --  as they don't offer as many convenience methods such as Array.Map. Typed arrays are in turn faster to
   --  iterate on and modify than untyped arrays.
   --  Note: Packed arrays are always passed by reference. To get a copy of an array that can be modified
   --  independently of the original array, use Duplicate. This is not the case for built-in properties and
   --  methods. In these cases the returned packed array is a copy, and changing it will not affect the original
   --  value. To update a built-in property of this type, modify the returned array and then assign it to the
   --  property again.
   --  Note: In a boolean context, a packed array will evaluate to false if it's empty. Otherwise, a packed array
   --  will always evaluate to true.
   type PackedVector4Array is private;

   --  Any Godot value. Literals convert to it directly: Result := "done"; Arguments => [1, 2.5, "x"].
   --  To_Variant ("x") is ambiguous, since GString, StringName, NodePath and Variant all take string
   --  literals: write the literal alone, or To_Variant (String'("x")).
   type Variant is private
     with Integer_Literal => Variant_Integer_Literal,
          Real_Literal    => Variant_Real_Literal,
          String_Literal  => Variant_String_Literal;

   type Variant_Array is array (Positive range <>) of Variant;

   --  The nil Variant, and no Variants.
   NIL         : constant Variant;
   NO_VARIANTS : constant Variant_Array;

   --  Literals: "text" is a GString, StringName, NodePath or Variant wherever one is expected, and 7 or
   --  1.5 is a Variant: Get_Node ("Player"), Emit_Signal ("hit", [7, "sword"]). Text is UTF-8 Godot-side.
   function GString_Literal (Text : Wide_Wide_String) return GString;
   function StringName_Literal (Text : Wide_Wide_String) return StringName;
   function NodePath_Literal (Text : Wide_Wide_String) return NodePath;
   function Variant_Integer_Literal (Text : Standard.String) return Variant;
   function Variant_Real_Literal (Text : Standard.String) return Variant;
   function Variant_String_Literal (Text : Wide_Wide_String) return Variant;

   type Vector2_Axis is
      --  Enumerated value for the X axis. Returned by Max_Axis_Index and Min_Axis_Index.
     (AXIS_X,
      --  Enumerated value for the Y axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Y);
   for Vector2_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1);
   for Vector2_Axis'Size use 64;

   type Vector2i_Axis is
      --  Enumerated value for the X axis. Returned by Max_Axis_Index and Min_Axis_Index.
     (AXIS_X,
      --  Enumerated value for the Y axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Y);
   for Vector2i_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1);
   for Vector2i_Axis'Size use 64;

   type Vector3_Axis is
      --  Enumerated value for the X axis. Returned by Max_Axis_Index and Min_Axis_Index.
     (AXIS_X,
      --  Enumerated value for the Y axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Y,
      --  Enumerated value for the Z axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Z);
   for Vector3_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2);
   for Vector3_Axis'Size use 64;

   type Vector3i_Axis is
      --  Enumerated value for the X axis. Returned by Max_Axis_Index and Min_Axis_Index.
     (AXIS_X,
      --  Enumerated value for the Y axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Y,
      --  Enumerated value for the Z axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Z);
   for Vector3i_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2);
   for Vector3i_Axis'Size use 64;

   type Vector4_Axis is
      --  Enumerated value for the X axis. Returned by Max_Axis_Index and Min_Axis_Index.
     (AXIS_X,
      --  Enumerated value for the Y axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Y,
      --  Enumerated value for the Z axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Z,
      --  Enumerated value for the W axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_W);
   for Vector4_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2,
      AXIS_W => 3);
   for Vector4_Axis'Size use 64;

   type Vector4i_Axis is
      --  Enumerated value for the X axis. Returned by Max_Axis_Index and Min_Axis_Index.
     (AXIS_X,
      --  Enumerated value for the Y axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Y,
      --  Enumerated value for the Z axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_Z,
      --  Enumerated value for the W axis. Returned by Max_Axis_Index and Min_Axis_Index.
      AXIS_W);
   for Vector4i_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2,
      AXIS_W => 3);
   for Vector4i_Axis'Size use 64;

   type Projection_Planes is
      --  The index value of the projection's near clipping plane.
     (PLANE_NEAR,
      --  The index value of the projection's far clipping plane.
      PLANE_FAR,
      --  The index value of the projection's left clipping plane.
      PLANE_LEFT,
      --  The index value of the projection's top clipping plane.
      PLANE_TOP,
      --  The index value of the projection's right clipping plane.
      PLANE_RIGHT,
      --  The index value of the projection bottom clipping plane.
      PLANE_BOTTOM);
   for Projection_Planes use
     (PLANE_NEAR => 0,
      PLANE_FAR => 1,
      PLANE_LEFT => 2,
      PLANE_TOP => 3,
      PLANE_RIGHT => 4,
      PLANE_BOTTOM => 5);
   for Projection_Planes'Size use 64;

   type Variant_Type is
      --  Variable is null.
     (TYPE_NIL,
      --  Variable is of type bool.
      TYPE_BOOL,
      --  Variable is of type int.
      TYPE_INT,
      --  Variable is of type float.
      TYPE_FLOAT,
      --  Variable is of type String.
      TYPE_STRING,
      --  Variable is of type Vector2.
      TYPE_VECTOR2,
      --  Variable is of type Vector2i.
      TYPE_VECTOR2I,
      --  Variable is of type Rect2.
      TYPE_RECT2,
      --  Variable is of type Rect2i.
      TYPE_RECT2I,
      --  Variable is of type Vector3.
      TYPE_VECTOR3,
      --  Variable is of type Vector3i.
      TYPE_VECTOR3I,
      --  Variable is of type Transform2D.
      TYPE_TRANSFORM2D,
      --  Variable is of type Vector4.
      TYPE_VECTOR4,
      --  Variable is of type Vector4i.
      TYPE_VECTOR4I,
      --  Variable is of type Plane.
      TYPE_PLANE,
      --  Variable is of type Quaternion.
      TYPE_QUATERNION,
      --  Variable is of type AABB.
      TYPE_AABB,
      --  Variable is of type Basis.
      TYPE_BASIS,
      --  Variable is of type Transform3D.
      TYPE_TRANSFORM3D,
      --  Variable is of type Projection.
      TYPE_PROJECTION,
      --  Variable is of type Color.
      TYPE_COLOR,
      --  Variable is of type StringName.
      TYPE_STRING_NAME,
      --  Variable is of type NodePath.
      TYPE_NODE_PATH,
      --  Variable is of type RID.
      TYPE_RID,
      --  Variable is of type Object.
      TYPE_OBJECT,
      --  Variable is of type Callable.
      TYPE_CALLABLE,
      --  Variable is of type Signal.
      TYPE_SIGNAL,
      --  Variable is of type Dictionary.
      TYPE_DICTIONARY,
      --  Variable is of type Array.
      TYPE_ARRAY,
      --  Variable is of type PackedByteArray.
      TYPE_PACKED_BYTE_ARRAY,
      --  Variable is of type PackedInt32Array.
      TYPE_PACKED_INT32_ARRAY,
      --  Variable is of type PackedInt64Array.
      TYPE_PACKED_INT64_ARRAY,
      --  Variable is of type PackedFloat32Array.
      TYPE_PACKED_FLOAT32_ARRAY,
      --  Variable is of type PackedFloat64Array.
      TYPE_PACKED_FLOAT64_ARRAY,
      --  Variable is of type PackedStringArray.
      TYPE_PACKED_STRING_ARRAY,
      --  Variable is of type PackedVector2Array.
      TYPE_PACKED_VECTOR2_ARRAY,
      --  Variable is of type PackedVector3Array.
      TYPE_PACKED_VECTOR3_ARRAY,
      --  Variable is of type PackedColorArray.
      TYPE_PACKED_COLOR_ARRAY,
      --  Variable is of type PackedVector4Array.
      TYPE_PACKED_VECTOR4_ARRAY,
      --  Represents the size of the Variant.Type enum.
      TYPE_MAX);
   for Variant_Type use
     (TYPE_NIL => 0,
      TYPE_BOOL => 1,
      TYPE_INT => 2,
      TYPE_FLOAT => 3,
      TYPE_STRING => 4,
      TYPE_VECTOR2 => 5,
      TYPE_VECTOR2I => 6,
      TYPE_RECT2 => 7,
      TYPE_RECT2I => 8,
      TYPE_VECTOR3 => 9,
      TYPE_VECTOR3I => 10,
      TYPE_TRANSFORM2D => 11,
      TYPE_VECTOR4 => 12,
      TYPE_VECTOR4I => 13,
      TYPE_PLANE => 14,
      TYPE_QUATERNION => 15,
      TYPE_AABB => 16,
      TYPE_BASIS => 17,
      TYPE_TRANSFORM3D => 18,
      TYPE_PROJECTION => 19,
      TYPE_COLOR => 20,
      TYPE_STRING_NAME => 21,
      TYPE_NODE_PATH => 22,
      TYPE_RID => 23,
      TYPE_OBJECT => 24,
      TYPE_CALLABLE => 25,
      TYPE_SIGNAL => 26,
      TYPE_DICTIONARY => 27,
      TYPE_ARRAY => 28,
      TYPE_PACKED_BYTE_ARRAY => 29,
      TYPE_PACKED_INT32_ARRAY => 30,
      TYPE_PACKED_INT64_ARRAY => 31,
      TYPE_PACKED_FLOAT32_ARRAY => 32,
      TYPE_PACKED_FLOAT64_ARRAY => 33,
      TYPE_PACKED_STRING_ARRAY => 34,
      TYPE_PACKED_VECTOR2_ARRAY => 35,
      TYPE_PACKED_VECTOR3_ARRAY => 36,
      TYPE_PACKED_COLOR_ARRAY => 37,
      TYPE_PACKED_VECTOR4_ARRAY => 38,
      TYPE_MAX => 39);
   for Variant_Type'Size use 64;

   type Variant_Operator is
      --  Equality operator (==).
     (OP_EQUAL,
      --  Inequality operator (!=).
      OP_NOT_EQUAL,
      --  Less than operator (<).
      OP_LESS,
      --  Less than or equal operator (<=).
      OP_LESS_EQUAL,
      --  Greater than operator (>).
      OP_GREATER,
      --  Greater than or equal operator (>=).
      OP_GREATER_EQUAL,
      --  Addition operator (+).
      OP_ADD,
      --  Subtraction operator (-).
      OP_SUBTRACT,
      --  Multiplication operator (*).
      OP_MULTIPLY,
      --  Division operator (/).
      OP_DIVIDE,
      --  Unary negation operator (-).
      OP_NEGATE,
      --  Unary plus operator (+).
      OP_POSITIVE,
      --  Remainder/modulo operator (%).
      OP_MODULE,
      --  Power operator (**).
      OP_POWER,
      --  Left shift operator (<<).
      OP_SHIFT_LEFT,
      --  Right shift operator (>>).
      OP_SHIFT_RIGHT,
      --  Bitwise AND operator (&).
      OP_BIT_AND,
      --  Bitwise OR operator (|).
      OP_BIT_OR,
      --  Bitwise XOR operator (^).
      OP_BIT_XOR,
      --  Bitwise NOT operator (~).
      OP_BIT_NEGATE,
      --  Logical AND operator (and or &&).
      OP_AND,
      --  Logical OR operator (or or ||).
      OP_OR,
      --  Logical XOR operator (not implemented in GDScript).
      OP_XOR,
      --  Logical NOT operator (not or !).
      OP_NOT,
      --  Logical IN operator (in).
      OP_IN,
      --  Represents the size of the Variant.Operator enum.
      OP_MAX);
   for Variant_Operator use
     (OP_EQUAL => 0,
      OP_NOT_EQUAL => 1,
      OP_LESS => 2,
      OP_LESS_EQUAL => 3,
      OP_GREATER => 4,
      OP_GREATER_EQUAL => 5,
      OP_ADD => 6,
      OP_SUBTRACT => 7,
      OP_MULTIPLY => 8,
      OP_DIVIDE => 9,
      OP_NEGATE => 10,
      OP_POSITIVE => 11,
      OP_MODULE => 12,
      OP_POWER => 13,
      OP_SHIFT_LEFT => 14,
      OP_SHIFT_RIGHT => 15,
      OP_BIT_AND => 16,
      OP_BIT_OR => 17,
      OP_BIT_XOR => 18,
      OP_BIT_NEGATE => 19,
      OP_AND => 20,
      OP_OR => 21,
      OP_XOR => 22,
      OP_NOT => 23,
      OP_IN => 24,
      OP_MAX => 25);
   for Variant_Operator'Size use 64;

   --  The opaque built-ins start out empty. Empty is a fresh empty value of any of them.
   function Empty return GString;
   function Empty return StringName;
   function Empty return NodePath;
   function Empty return RID;
   function Empty return Callable;
   function Empty return Signal;
   function Empty return Dictionary;
   function Empty return GArray;
   function Empty return PackedByteArray;
   function Empty return PackedInt32Array;
   function Empty return PackedInt64Array;
   function Empty return PackedFloat32Array;
   function Empty return PackedFloat64Array;
   function Empty return PackedStringArray;
   function Empty return PackedVector2Array;
   function Empty return PackedVector3Array;
   function Empty return PackedColorArray;
   function Empty return PackedVector4Array;

   --  The axes of a Basis, its columns, as GDScript's basis.x, basis.y and basis.z. Godot stores a Basis by
   --  rows (Row_X gives the X of B * V); To_Basis (X_Axis, Y_Axis, Z_Axis) builds one from its axes.
   function X_Axis (B : Basis) return Vector3 is ((B.Row_X.X, B.Row_Y.X, B.Row_Z.X));
   function Y_Axis (B : Basis) return Vector3 is ((B.Row_X.Y, B.Row_Y.Y, B.Row_Z.Y));
   function Z_Axis (B : Basis) return Vector3 is ((B.Row_X.Z, B.Row_Y.Z, B.Row_Z.Z));

   --  The address of Item's first element, for reading or writing all of it at once: overlay an Ada array of
   --  Size (Item) elements (X : My_Array (1 .. N) with Import, Address => Data (Item)). Item gets storage of
   --  its own first (Godot shares packed arrays until one is written). The address is valid until Item is
   --  resized, assigned or finalized. Godot_Error if Item is empty.
   function Data (Item : in out PackedByteArray) return System.Address;
   function Data (Item : in out PackedInt32Array) return System.Address;
   function Data (Item : in out PackedInt64Array) return System.Address;
   function Data (Item : in out PackedFloat32Array) return System.Address;
   function Data (Item : in out PackedFloat64Array) return System.Address;
   function Data (Item : in out PackedVector2Array) return System.Address;
   function Data (Item : in out PackedVector3Array) return System.Address;
   function Data (Item : in out PackedVector4Array) return System.Address;
   function Data (Item : in out PackedColorArray) return System.Address;

   --  Text. Ada strings are taken as UTF-8.
   function "+" (Text : Standard.String) return GString;
   function "+" (Text : Standard.String) return StringName;
   function "+" (Text : Standard.String) return NodePath;
   function To_String (Text : GString) return Standard.String;
   function To_String (Text : StringName) return Standard.String;
   function To_String (Text : NodePath) return Standard.String;

   --  Variants.
   function Get_Type (Item : Variant) return Variant_Type;
   function To_Variant (Item : Boolean) return Variant;
   function To_Variant (Item : Long_Long_Integer) return Variant;
   function To_Variant (Item : Long_Float) return Variant;
   function To_Variant (Item : Standard.String) return Variant;
   function To_Variant (Item : Wrapper'Class) return Variant;
   function To_Boolean (Item : Variant) return Boolean;
   function To_Integer (Item : Variant) return Long_Long_Integer;
   function To_Float (Item : Variant) return Long_Float;
   --  The engine object a Variant holds, in the Ada type of its class. Godot_Error unless it holds one.
   function To_Object (Item : Variant) return Wrapper'Class;
   function To_Variant (Item : GString) return Variant;
   function To_GString (Item : Variant) return GString;
   function To_Variant (Item : Vector2) return Variant;
   function To_Vector2 (Item : Variant) return Vector2;
   function To_Variant (Item : Vector2i) return Variant;
   function To_Vector2i (Item : Variant) return Vector2i;
   function To_Variant (Item : Rect2) return Variant;
   function To_Rect2 (Item : Variant) return Rect2;
   function To_Variant (Item : Rect2i) return Variant;
   function To_Rect2i (Item : Variant) return Rect2i;
   function To_Variant (Item : Vector3) return Variant;
   function To_Vector3 (Item : Variant) return Vector3;
   function To_Variant (Item : Vector3i) return Variant;
   function To_Vector3i (Item : Variant) return Vector3i;
   function To_Variant (Item : Transform2D) return Variant;
   function To_Transform2D (Item : Variant) return Transform2D;
   function To_Variant (Item : Vector4) return Variant;
   function To_Vector4 (Item : Variant) return Vector4;
   function To_Variant (Item : Vector4i) return Variant;
   function To_Vector4i (Item : Variant) return Vector4i;
   function To_Variant (Item : Plane) return Variant;
   function To_Plane (Item : Variant) return Plane;
   function To_Variant (Item : Quaternion) return Variant;
   function To_Quaternion (Item : Variant) return Quaternion;
   function To_Variant (Item : AABB) return Variant;
   function To_AABB (Item : Variant) return AABB;
   function To_Variant (Item : Basis) return Variant;
   function To_Basis (Item : Variant) return Basis;
   function To_Variant (Item : Transform3D) return Variant;
   function To_Transform3D (Item : Variant) return Transform3D;
   function To_Variant (Item : Projection) return Variant;
   function To_Projection (Item : Variant) return Projection;
   function To_Variant (Item : Color) return Variant;
   function To_Color (Item : Variant) return Color;
   function To_Variant (Item : StringName) return Variant;
   function To_StringName (Item : Variant) return StringName;
   function To_Variant (Item : NodePath) return Variant;
   function To_NodePath (Item : Variant) return NodePath;
   function To_Variant (Item : RID) return Variant;
   function To_RID (Item : Variant) return RID;
   function To_Variant (Item : Callable) return Variant;
   function To_Callable (Item : Variant) return Callable;
   function To_Variant (Item : Signal) return Variant;
   function To_Signal (Item : Variant) return Signal;
   function To_Variant (Item : Dictionary) return Variant;
   function To_Dictionary (Item : Variant) return Dictionary;
   function To_Variant (Item : GArray) return Variant;
   function To_GArray (Item : Variant) return GArray;
   function To_Variant (Item : PackedByteArray) return Variant;
   function To_PackedByteArray (Item : Variant) return PackedByteArray;
   function To_Variant (Item : PackedInt32Array) return Variant;
   function To_PackedInt32Array (Item : Variant) return PackedInt32Array;
   function To_Variant (Item : PackedInt64Array) return Variant;
   function To_PackedInt64Array (Item : Variant) return PackedInt64Array;
   function To_Variant (Item : PackedFloat32Array) return Variant;
   function To_PackedFloat32Array (Item : Variant) return PackedFloat32Array;
   function To_Variant (Item : PackedFloat64Array) return Variant;
   function To_PackedFloat64Array (Item : Variant) return PackedFloat64Array;
   function To_Variant (Item : PackedStringArray) return Variant;
   function To_PackedStringArray (Item : Variant) return PackedStringArray;
   function To_Variant (Item : PackedVector2Array) return Variant;
   function To_PackedVector2Array (Item : Variant) return PackedVector2Array;
   function To_Variant (Item : PackedVector3Array) return Variant;
   function To_PackedVector3Array (Item : Variant) return PackedVector3Array;
   function To_Variant (Item : PackedColorArray) return Variant;
   function To_PackedColorArray (Item : Variant) return PackedColorArray;
   function To_Variant (Item : PackedVector4Array) return Variant;
   function To_PackedVector4Array (Item : Variant) return PackedVector4Array;

   --  The To_ conversions above under one name, for generics: X : Vector2 := From_Variant (V).
   function From_Variant (Item : Variant) return GString renames To_GString;
   function From_Variant (Item : Variant) return Vector2 renames To_Vector2;
   function From_Variant (Item : Variant) return Vector2i renames To_Vector2i;
   function From_Variant (Item : Variant) return Rect2 renames To_Rect2;
   function From_Variant (Item : Variant) return Rect2i renames To_Rect2i;
   function From_Variant (Item : Variant) return Vector3 renames To_Vector3;
   function From_Variant (Item : Variant) return Vector3i renames To_Vector3i;
   function From_Variant (Item : Variant) return Transform2D renames To_Transform2D;
   function From_Variant (Item : Variant) return Vector4 renames To_Vector4;
   function From_Variant (Item : Variant) return Vector4i renames To_Vector4i;
   function From_Variant (Item : Variant) return Plane renames To_Plane;
   function From_Variant (Item : Variant) return Quaternion renames To_Quaternion;
   function From_Variant (Item : Variant) return AABB renames To_AABB;
   function From_Variant (Item : Variant) return Basis renames To_Basis;
   function From_Variant (Item : Variant) return Transform3D renames To_Transform3D;
   function From_Variant (Item : Variant) return Projection renames To_Projection;
   function From_Variant (Item : Variant) return Color renames To_Color;
   function From_Variant (Item : Variant) return StringName renames To_StringName;
   function From_Variant (Item : Variant) return NodePath renames To_NodePath;
   function From_Variant (Item : Variant) return RID renames To_RID;
   function From_Variant (Item : Variant) return Callable renames To_Callable;
   function From_Variant (Item : Variant) return Signal renames To_Signal;
   function From_Variant (Item : Variant) return Dictionary renames To_Dictionary;
   function From_Variant (Item : Variant) return GArray renames To_GArray;
   function From_Variant (Item : Variant) return PackedByteArray renames To_PackedByteArray;
   function From_Variant (Item : Variant) return PackedInt32Array renames To_PackedInt32Array;
   function From_Variant (Item : Variant) return PackedInt64Array renames To_PackedInt64Array;
   function From_Variant (Item : Variant) return PackedFloat32Array renames To_PackedFloat32Array;
   function From_Variant (Item : Variant) return PackedFloat64Array renames To_PackedFloat64Array;
   function From_Variant (Item : Variant) return PackedStringArray renames To_PackedStringArray;
   function From_Variant (Item : Variant) return PackedVector2Array renames To_PackedVector2Array;
   function From_Variant (Item : Variant) return PackedVector3Array renames To_PackedVector3Array;
   function From_Variant (Item : Variant) return PackedColorArray renames To_PackedColorArray;
   function From_Variant (Item : Variant) return PackedVector4Array renames To_PackedVector4Array;
   function From_Variant (Item : Variant) return Boolean renames To_Boolean;
   function From_Variant (Item : Variant) return Long_Long_Integer renames To_Integer;
   function From_Variant (Item : Variant) return Long_Float renames To_Float;
   function From_Variant (Item : Variant) return Wrapper'Class renames To_Object;
   function From_Variant (Item : Variant) return Standard.String;

   --  A Variant as itself, so the typed generics take Variant for a value of any type.
   function From_Variant (Item : Variant) return Variant is (Item);
   function To_Variant (Item : Variant) return Variant is (Item);

   --  The Variant_Type of each type above, for generics: Kind_Of (Pointer'(null)), where Pointer is an
   --  access type to it. The typed generics of an Extension default theirs to these.
   pragma Warnings (Off, "formal parameter ""Item"" is not referenced");
   function Kind_Of (Item : access GString) return Variant_Type is (TYPE_STRING);
   function Kind_Of (Item : access Vector2) return Variant_Type is (TYPE_VECTOR2);
   function Kind_Of (Item : access Vector2i) return Variant_Type is (TYPE_VECTOR2I);
   function Kind_Of (Item : access Rect2) return Variant_Type is (TYPE_RECT2);
   function Kind_Of (Item : access Rect2i) return Variant_Type is (TYPE_RECT2I);
   function Kind_Of (Item : access Vector3) return Variant_Type is (TYPE_VECTOR3);
   function Kind_Of (Item : access Vector3i) return Variant_Type is (TYPE_VECTOR3I);
   function Kind_Of (Item : access Transform2D) return Variant_Type is (TYPE_TRANSFORM2D);
   function Kind_Of (Item : access Vector4) return Variant_Type is (TYPE_VECTOR4);
   function Kind_Of (Item : access Vector4i) return Variant_Type is (TYPE_VECTOR4I);
   function Kind_Of (Item : access Plane) return Variant_Type is (TYPE_PLANE);
   function Kind_Of (Item : access Quaternion) return Variant_Type is (TYPE_QUATERNION);
   function Kind_Of (Item : access AABB) return Variant_Type is (TYPE_AABB);
   function Kind_Of (Item : access Basis) return Variant_Type is (TYPE_BASIS);
   function Kind_Of (Item : access Transform3D) return Variant_Type is (TYPE_TRANSFORM3D);
   function Kind_Of (Item : access Projection) return Variant_Type is (TYPE_PROJECTION);
   function Kind_Of (Item : access Color) return Variant_Type is (TYPE_COLOR);
   function Kind_Of (Item : access StringName) return Variant_Type is (TYPE_STRING_NAME);
   function Kind_Of (Item : access NodePath) return Variant_Type is (TYPE_NODE_PATH);
   function Kind_Of (Item : access RID) return Variant_Type is (TYPE_RID);
   function Kind_Of (Item : access Callable) return Variant_Type is (TYPE_CALLABLE);
   function Kind_Of (Item : access Signal) return Variant_Type is (TYPE_SIGNAL);
   function Kind_Of (Item : access Dictionary) return Variant_Type is (TYPE_DICTIONARY);
   function Kind_Of (Item : access GArray) return Variant_Type is (TYPE_ARRAY);
   function Kind_Of (Item : access PackedByteArray) return Variant_Type is (TYPE_PACKED_BYTE_ARRAY);
   function Kind_Of (Item : access PackedInt32Array) return Variant_Type is (TYPE_PACKED_INT32_ARRAY);
   function Kind_Of (Item : access PackedInt64Array) return Variant_Type is (TYPE_PACKED_INT64_ARRAY);
   function Kind_Of (Item : access PackedFloat32Array) return Variant_Type is (TYPE_PACKED_FLOAT32_ARRAY);
   function Kind_Of (Item : access PackedFloat64Array) return Variant_Type is (TYPE_PACKED_FLOAT64_ARRAY);
   function Kind_Of (Item : access PackedStringArray) return Variant_Type is (TYPE_PACKED_STRING_ARRAY);
   function Kind_Of (Item : access PackedVector2Array) return Variant_Type is (TYPE_PACKED_VECTOR2_ARRAY);
   function Kind_Of (Item : access PackedVector3Array) return Variant_Type is (TYPE_PACKED_VECTOR3_ARRAY);
   function Kind_Of (Item : access PackedColorArray) return Variant_Type is (TYPE_PACKED_COLOR_ARRAY);
   function Kind_Of (Item : access PackedVector4Array) return Variant_Type is (TYPE_PACKED_VECTOR4_ARRAY);
   function Kind_Of (Item : access Boolean) return Variant_Type is (TYPE_BOOL);
   function Kind_Of (Item : access Long_Long_Integer) return Variant_Type is (TYPE_INT);
   function Kind_Of (Item : access Long_Float) return Variant_Type is (TYPE_FLOAT);
   function Kind_Of (Item : access Standard.String) return Variant_Type is (TYPE_STRING);
   function Kind_Of (Item : access Wrapper'Class) return Variant_Type is (TYPE_OBJECT);
   function Kind_Of (Item : access Variant) return Variant_Type is (TYPE_NIL);
   pragma Warnings (On, "formal parameter ""Item"" is not referenced");

   --  Zero vector, a vector with all components set to 0.
   VECTOR2_ZERO : constant Vector2 := Godot.Vector2'(0.0, 0.0);
   --  One vector, a vector with all components set to 1.
   VECTOR2_ONE : constant Vector2 := Godot.Vector2'(1.0, 1.0);
   --  Left unit vector. Represents the direction of left.
   VECTOR2_LEFT : constant Vector2 := Godot.Vector2'(-1.0, 0.0);
   --  Right unit vector. Represents the direction of right.
   VECTOR2_RIGHT : constant Vector2 := Godot.Vector2'(1.0, 0.0);
   --  Up unit vector. Y is down in 2D, so this vector points -Y.
   VECTOR2_UP : constant Vector2 := Godot.Vector2'(0.0, -1.0);
   --  Down unit vector. Y is down in 2D, so this vector points +Y.
   VECTOR2_DOWN : constant Vector2 := Godot.Vector2'(0.0, 1.0);
   --  Zero vector, a vector with all components set to 0.
   VECTOR2I_ZERO : constant Vector2i := Godot.Vector2i'(0, 0);
   --  One vector, a vector with all components set to 1.
   VECTOR2I_ONE : constant Vector2i := Godot.Vector2i'(1, 1);
   --  Min vector, a vector with all components equal to INT32_MIN. Can be used as a negative integer equivalent
   --  of Vector2.INF.
   VECTOR2I_MIN : constant Vector2i := Godot.Vector2i'(-2147483648, -2147483648);
   --  Max vector, a vector with all components equal to INT32_MAX. Can be used as an integer equivalent of
   --  Vector2.INF.
   VECTOR2I_MAX : constant Vector2i := Godot.Vector2i'(2147483647, 2147483647);
   --  Left unit vector. Represents the direction of left.
   VECTOR2I_LEFT : constant Vector2i := Godot.Vector2i'(-1, 0);
   --  Right unit vector. Represents the direction of right.
   VECTOR2I_RIGHT : constant Vector2i := Godot.Vector2i'(1, 0);
   --  Up unit vector. Y is down in 2D, so this vector points -Y.
   VECTOR2I_UP : constant Vector2i := Godot.Vector2i'(0, -1);
   --  Down unit vector. Y is down in 2D, so this vector points +Y.
   VECTOR2I_DOWN : constant Vector2i := Godot.Vector2i'(0, 1);
   --  Zero vector, a vector with all components set to 0.
   VECTOR3_ZERO : constant Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
   --  One vector, a vector with all components set to 1.
   VECTOR3_ONE : constant Vector3 := Godot.Vector3'(1.0, 1.0, 1.0);
   --  Left unit vector. Represents the local direction of left, and the global direction of west.
   VECTOR3_LEFT : constant Vector3 := Godot.Vector3'(-1.0, 0.0, 0.0);
   --  Right unit vector. Represents the local direction of right, and the global direction of east.
   VECTOR3_RIGHT : constant Vector3 := Godot.Vector3'(1.0, 0.0, 0.0);
   --  Up unit vector.
   VECTOR3_UP : constant Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
   --  Down unit vector.
   VECTOR3_DOWN : constant Vector3 := Godot.Vector3'(0.0, -1.0, 0.0);
   --  Forward unit vector. Represents the local direction of forward, and the global direction of north. Keep in
   --  mind that the forward direction for lights, cameras, etc is different from 3D assets like characters,
   --  which face towards the camera by convention. Use Vector3.MODEL_FRONT and similar constants when working in
   --  3D asset space.
   VECTOR3_FORWARD : constant Vector3 := Godot.Vector3'(0.0, 0.0, -1.0);
   --  Back unit vector. Represents the local direction of back, and the global direction of south.
   VECTOR3_BACK : constant Vector3 := Godot.Vector3'(0.0, 0.0, 1.0);
   --  Unit vector pointing towards the left side of imported 3D assets.
   VECTOR3_MODEL_LEFT : constant Vector3 := Godot.Vector3'(1.0, 0.0, 0.0);
   --  Unit vector pointing towards the right side of imported 3D assets.
   VECTOR3_MODEL_RIGHT : constant Vector3 := Godot.Vector3'(-1.0, 0.0, 0.0);
   --  Unit vector pointing towards the top side (up) of imported 3D assets.
   VECTOR3_MODEL_TOP : constant Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
   --  Unit vector pointing towards the bottom side (down) of imported 3D assets.
   VECTOR3_MODEL_BOTTOM : constant Vector3 := Godot.Vector3'(0.0, -1.0, 0.0);
   --  Unit vector pointing towards the front side (facing forward) of imported 3D assets.
   VECTOR3_MODEL_FRONT : constant Vector3 := Godot.Vector3'(0.0, 0.0, 1.0);
   --  Unit vector pointing towards the rear side (back) of imported 3D assets.
   VECTOR3_MODEL_REAR : constant Vector3 := Godot.Vector3'(0.0, 0.0, -1.0);
   --  Zero vector, a vector with all components set to 0.
   VECTOR3I_ZERO : constant Vector3i := Godot.Vector3i'(0, 0, 0);
   --  One vector, a vector with all components set to 1.
   VECTOR3I_ONE : constant Vector3i := Godot.Vector3i'(1, 1, 1);
   --  Min vector, a vector with all components equal to INT32_MIN. Can be used as a negative integer equivalent
   --  of Vector3.INF.
   VECTOR3I_MIN : constant Vector3i := Godot.Vector3i'(-2147483648, -2147483648, -2147483648);
   --  Max vector, a vector with all components equal to INT32_MAX. Can be used as an integer equivalent of
   --  Vector3.INF.
   VECTOR3I_MAX : constant Vector3i := Godot.Vector3i'(2147483647, 2147483647, 2147483647);
   --  Left unit vector. Represents the local direction of left, and the global direction of west.
   VECTOR3I_LEFT : constant Vector3i := Godot.Vector3i'(-1, 0, 0);
   --  Right unit vector. Represents the local direction of right, and the global direction of east.
   VECTOR3I_RIGHT : constant Vector3i := Godot.Vector3i'(1, 0, 0);
   --  Up unit vector.
   VECTOR3I_UP : constant Vector3i := Godot.Vector3i'(0, 1, 0);
   --  Down unit vector.
   VECTOR3I_DOWN : constant Vector3i := Godot.Vector3i'(0, -1, 0);
   --  Forward unit vector. Represents the local direction of forward, and the global direction of north.
   VECTOR3I_FORWARD : constant Vector3i := Godot.Vector3i'(0, 0, -1);
   --  Back unit vector. Represents the local direction of back, and the global direction of south.
   VECTOR3I_BACK : constant Vector3i := Godot.Vector3i'(0, 0, 1);
   --  The identity Transform2D. This is a transform with no translation, no rotation, and a scale of
   --  Vector2.ONE. This also means that:
   --  - The x points right (Vector2.RIGHT);
   --  - The y points down (Vector2.DOWN).
   --
   --    var transform = Transform2D.IDENTITY
   --    print("| X | Y | Origin")
   --    print("| %.f | %.f | %.f" % [transform.x.x, transform.y.x, transform.origin.x])
   --    print("| %.f | %.f | %.f" % [transform.x.y, transform.y.y, transform.origin.y])
   --    # Prints:
   --    # | X | Y | Origin
   --    # | 1 | 0 | 0
   --    # | 0 | 1 | 0
   --
   --  If a Vector2, a Rect2, a PackedVector2Array, or another Transform2D is transformed (multiplied) by this
   --  constant, no transformation occurs.
   --  Note: In GDScript, this constant is equivalent to creating a Transform2D without any arguments. It can be
   --  used to make your code clearer, and for consistency with C#.
   TRANSFORM2D_IDENTITY : constant Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
   --  When any transform is multiplied by FLIP_X, it negates all components of the x axis (the X column).
   --  When FLIP_X is multiplied by any transform, it negates the Vector2.x component of all axes (the X row).
   TRANSFORM2D_FLIP_X : constant Transform2D := Godot.Transform2D'((-1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
   --  When any transform is multiplied by FLIP_Y, it negates all components of the y axis (the Y column).
   --  When FLIP_Y is multiplied by any transform, it negates the Vector2.y component of all axes (the Y row).
   TRANSFORM2D_FLIP_Y : constant Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, -1.0), (0.0, 0.0));
   --  Zero vector, a vector with all components set to 0.
   VECTOR4_ZERO : constant Vector4 := Godot.Vector4'(0.0, 0.0, 0.0, 0.0);
   --  One vector, a vector with all components set to 1.
   VECTOR4_ONE : constant Vector4 := Godot.Vector4'(1.0, 1.0, 1.0, 1.0);
   --  Zero vector, a vector with all components set to 0.
   VECTOR4I_ZERO : constant Vector4i := Godot.Vector4i'(0, 0, 0, 0);
   --  One vector, a vector with all components set to 1.
   VECTOR4I_ONE : constant Vector4i := Godot.Vector4i'(1, 1, 1, 1);
   --  Min vector, a vector with all components equal to INT32_MIN. Can be used as a negative integer equivalent
   --  of Vector4.INF.
   VECTOR4I_MIN : constant Vector4i := Godot.Vector4i'(-2147483648, -2147483648, -2147483648, -2147483648);
   --  Max vector, a vector with all components equal to INT32_MAX. Can be used as an integer equivalent of
   --  Vector4.INF.
   VECTOR4I_MAX : constant Vector4i := Godot.Vector4i'(2147483647, 2147483647, 2147483647, 2147483647);
   --  A plane that extends in the Y and Z axes (normal vector points +X).
   PLANE_PLANE_YZ : constant Plane := Godot.Plane'((1.0, 0.0, 0.0), 0.0);
   --  A plane that extends in the X and Z axes (normal vector points +Y).
   PLANE_PLANE_XZ : constant Plane := Godot.Plane'((0.0, 1.0, 0.0), 0.0);
   --  A plane that extends in the X and Y axes (normal vector points +Z).
   PLANE_PLANE_XY : constant Plane := Godot.Plane'((0.0, 0.0, 1.0), 0.0);
   --  The identity quaternion, representing no rotation. This has the same rotation as Basis.IDENTITY.
   --  If a Vector3 is rotated (multiplied) by this quaternion, it does not change.
   --  Note: In GDScript, this constant is equivalent to creating a Quaternion without any arguments. It can be
   --  used to make your code clearer, and for consistency with C#.
   QUATERNION_IDENTITY : constant Quaternion := Godot.Quaternion'(0.0, 0.0, 0.0, 1.0);
   --  The identity Basis. This is an orthonormal basis with no rotation, no shear, and a scale of Vector3.ONE.
   --  This also means that:
   --  - The x points right (Vector3.RIGHT);
   --  - The y points up (Vector3.UP);
   --  - The z points back (Vector3.BACK).
   --
   --    var basis = Basis.IDENTITY
   --    print("| X | Y | Z")
   --    print("| %.f | %.f | %.f" % [basis.x.x, basis.y.x, basis.z.x])
   --    print("| %.f | %.f | %.f" % [basis.x.y, basis.y.y, basis.z.y])
   --    print("| %.f | %.f | %.f" % [basis.x.z, basis.y.z, basis.z.z])
   --    # Prints:
   --    # | X | Y | Z
   --    # | 1 | 0 | 0
   --    # | 0 | 1 | 0
   --    # | 0 | 0 | 1
   --
   --  If a Vector3 or another Basis is transformed (multiplied) by this constant, no transformation occurs.
   --  Note: In GDScript, this constant is equivalent to creating a Basis without any arguments. It can be used
   --  to make your code clearer, and for consistency with C#.
   BASIS_IDENTITY : constant Basis := Godot.Basis'((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0));
   --  When any basis is multiplied by FLIP_X, it negates all components of the x axis (the X column).
   --  When FLIP_X is multiplied by any basis, it negates the Vector3.x component of all axes (the X row).
   BASIS_FLIP_X : constant Basis := Godot.Basis'((-1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0));
   --  When any basis is multiplied by FLIP_Y, it negates all components of the y axis (the Y column).
   --  When FLIP_Y is multiplied by any basis, it negates the Vector3.y component of all axes (the Y row).
   BASIS_FLIP_Y : constant Basis := Godot.Basis'((1.0, 0.0, 0.0), (0.0, -1.0, 0.0), (0.0, 0.0, 1.0));
   --  When any basis is multiplied by FLIP_Z, it negates all components of the z axis (the Z column).
   --  When FLIP_Z is multiplied by any basis, it negates the Vector3.z component of all axes (the Z row).
   BASIS_FLIP_Z : constant Basis := Godot.Basis'((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, -1.0));
   --  The identity Transform3D. This is a transform with no translation, no rotation, and a scale of
   --  Vector3.ONE. Its basis is equal to Basis.IDENTITY. This also means that:
   --  - Its Basis.x points right (Vector3.RIGHT);
   --  - Its Basis.y points up (Vector3.UP);
   --  - Its Basis.z points back (Vector3.BACK).
   --
   --    var transform = Transform3D.IDENTITY
   --    var basis = transform.basis
   --    print("| X | Y | Z | Origin")
   --    print("| %.f | %.f | %.f | %.f" % [basis.x.x, basis.y.x, basis.z.x, transform.origin.x])
   --    print("| %.f | %.f | %.f | %.f" % [basis.x.y, basis.y.y, basis.z.y, transform.origin.y])
   --    print("| %.f | %.f | %.f | %.f" % [basis.x.z, basis.y.z, basis.z.z, transform.origin.z])
   --    # Prints:
   --    # | X | Y | Z | Origin
   --    # | 1 | 0 | 0 | 0
   --    # | 0 | 1 | 0 | 0
   --    # | 0 | 0 | 1 | 0
   --
   --  If a Vector3, an AABB, a Plane, a PackedVector3Array, or another Transform3D is transformed (multiplied)
   --  by this constant, no transformation occurs.
   --  Note: In GDScript, this constant is equivalent to creating a Transform3D without any arguments. It can be
   --  used to make your code clearer, and for consistency with C#.
   TRANSFORM3D_IDENTITY : constant Transform3D :=
     Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0, 0.0, 0.0));
   --  Transform3D with mirroring applied perpendicular to the YZ plane. Its basis is equal to Basis.FLIP_X.
   TRANSFORM3D_FLIP_X : constant Transform3D :=
     Godot.Transform3D'(((-1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0, 0.0, 0.0));
   --  Transform3D with mirroring applied perpendicular to the XZ plane. Its basis is equal to Basis.FLIP_Y.
   TRANSFORM3D_FLIP_Y : constant Transform3D :=
     Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, -1.0, 0.0), (0.0, 0.0, 1.0)), (0.0, 0.0, 0.0));
   --  Transform3D with mirroring applied perpendicular to the XY plane. Its basis is equal to Basis.FLIP_Z.
   TRANSFORM3D_FLIP_Z : constant Transform3D :=
     Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, -1.0)), (0.0, 0.0, 0.0));
   --  A Projection with no transformation defined. When applied to other data structures, no transformation is
   --  performed.
   PROJECTION_IDENTITY : constant Projection :=
     Godot.Projection'((1.0, 0.0, 0.0, 0.0), (0.0, 1.0, 0.0, 0.0), (0.0, 0.0, 1.0, 0.0), (0.0, 0.0, 0.0, 1.0));
   --  A Projection with all values initialized to 0. When applied to other data structures, they will be zeroed.
   PROJECTION_ZERO : constant Projection :=
     Godot.Projection'((0.0, 0.0, 0.0, 0.0), (0.0, 0.0, 0.0, 0.0), (0.0, 0.0, 0.0, 0.0), (0.0, 0.0, 0.0, 0.0));
   --  Alice blue color.
   COLOR_ALICE_BLUE : constant Color := Godot.Color'(0.9411765, 0.972549, 1.0, 1.0);
   --  Antique white color.
   COLOR_ANTIQUE_WHITE : constant Color := Godot.Color'(0.98039216, 0.92156863, 0.84313726, 1.0);
   --  Aqua color.
   COLOR_AQUA : constant Color := Godot.Color'(0.0, 1.0, 1.0, 1.0);
   --  Aquamarine color.
   COLOR_AQUAMARINE : constant Color := Godot.Color'(0.49803922, 1.0, 0.83137256, 1.0);
   --  Azure color.
   COLOR_AZURE : constant Color := Godot.Color'(0.9411765, 1.0, 1.0, 1.0);
   --  Beige color.
   COLOR_BEIGE : constant Color := Godot.Color'(0.9607843, 0.9607843, 0.8627451, 1.0);
   --  Bisque color.
   COLOR_BISQUE : constant Color := Godot.Color'(1.0, 0.89411765, 0.76862746, 1.0);
   --  Black color. In GDScript, this is the default value of any color.
   COLOR_BLACK : constant Color := Godot.Color'(0.0, 0.0, 0.0, 1.0);
   --  Blanched almond color.
   COLOR_BLANCHED_ALMOND : constant Color := Godot.Color'(1.0, 0.92156863, 0.8039216, 1.0);
   --  Blue color.
   COLOR_BLUE : constant Color := Godot.Color'(0.0, 0.0, 1.0, 1.0);
   --  Blue violet color.
   COLOR_BLUE_VIOLET : constant Color := Godot.Color'(0.5411765, 0.16862746, 0.8862745, 1.0);
   --  Brown color.
   COLOR_BROWN : constant Color := Godot.Color'(0.64705884, 0.16470589, 0.16470589, 1.0);
   --  Burlywood color.
   COLOR_BURLYWOOD : constant Color := Godot.Color'(0.87058824, 0.72156864, 0.5294118, 1.0);
   --  Cadet blue color.
   COLOR_CADET_BLUE : constant Color := Godot.Color'(0.37254903, 0.61960787, 0.627451, 1.0);
   --  Chartreuse color.
   COLOR_CHARTREUSE : constant Color := Godot.Color'(0.49803922, 1.0, 0.0, 1.0);
   --  Chocolate color.
   COLOR_CHOCOLATE : constant Color := Godot.Color'(0.8235294, 0.4117647, 0.11764706, 1.0);
   --  Coral color.
   COLOR_CORAL : constant Color := Godot.Color'(1.0, 0.49803922, 0.3137255, 1.0);
   --  Cornflower blue color.
   COLOR_CORNFLOWER_BLUE : constant Color := Godot.Color'(0.39215687, 0.58431375, 0.92941177, 1.0);
   --  Cornsilk color.
   COLOR_CORNSILK : constant Color := Godot.Color'(1.0, 0.972549, 0.8627451, 1.0);
   --  Crimson color.
   COLOR_CRIMSON : constant Color := Godot.Color'(0.8627451, 0.078431375, 0.23529412, 1.0);
   --  Cyan color.
   COLOR_CYAN : constant Color := Godot.Color'(0.0, 1.0, 1.0, 1.0);
   --  Dark blue color.
   COLOR_DARK_BLUE : constant Color := Godot.Color'(0.0, 0.0, 0.54509807, 1.0);
   --  Dark cyan color.
   COLOR_DARK_CYAN : constant Color := Godot.Color'(0.0, 0.54509807, 0.54509807, 1.0);
   --  Dark goldenrod color.
   COLOR_DARK_GOLDENROD : constant Color := Godot.Color'(0.72156864, 0.5254902, 0.043137256, 1.0);
   --  Dark gray color.
   COLOR_DARK_GRAY : constant Color := Godot.Color'(0.6627451, 0.6627451, 0.6627451, 1.0);
   --  Dark green color.
   COLOR_DARK_GREEN : constant Color := Godot.Color'(0.0, 0.39215687, 0.0, 1.0);
   --  Dark khaki color.
   COLOR_DARK_KHAKI : constant Color := Godot.Color'(0.7411765, 0.7176471, 0.41960785, 1.0);
   --  Dark magenta color.
   COLOR_DARK_MAGENTA : constant Color := Godot.Color'(0.54509807, 0.0, 0.54509807, 1.0);
   --  Dark olive green color.
   COLOR_DARK_OLIVE_GREEN : constant Color := Godot.Color'(0.33333334, 0.41960785, 0.18431373, 1.0);
   --  Dark orange color.
   COLOR_DARK_ORANGE : constant Color := Godot.Color'(1.0, 0.54901963, 0.0, 1.0);
   --  Dark orchid color.
   COLOR_DARK_ORCHID : constant Color := Godot.Color'(0.6, 0.19607843, 0.8, 1.0);
   --  Dark red color.
   COLOR_DARK_RED : constant Color := Godot.Color'(0.54509807, 0.0, 0.0, 1.0);
   --  Dark salmon color.
   COLOR_DARK_SALMON : constant Color := Godot.Color'(0.9137255, 0.5882353, 0.47843137, 1.0);
   --  Dark sea green color.
   COLOR_DARK_SEA_GREEN : constant Color := Godot.Color'(0.56078434, 0.7372549, 0.56078434, 1.0);
   --  Dark slate blue color.
   COLOR_DARK_SLATE_BLUE : constant Color := Godot.Color'(0.28235295, 0.23921569, 0.54509807, 1.0);
   --  Dark slate gray color.
   COLOR_DARK_SLATE_GRAY : constant Color := Godot.Color'(0.18431373, 0.30980393, 0.30980393, 1.0);
   --  Dark turquoise color.
   COLOR_DARK_TURQUOISE : constant Color := Godot.Color'(0.0, 0.80784315, 0.81960785, 1.0);
   --  Dark violet color.
   COLOR_DARK_VIOLET : constant Color := Godot.Color'(0.5803922, 0.0, 0.827451, 1.0);
   --  Deep pink color.
   COLOR_DEEP_PINK : constant Color := Godot.Color'(1.0, 0.078431375, 0.5764706, 1.0);
   --  Deep sky blue color.
   COLOR_DEEP_SKY_BLUE : constant Color := Godot.Color'(0.0, 0.7490196, 1.0, 1.0);
   --  Dim gray color.
   COLOR_DIM_GRAY : constant Color := Godot.Color'(0.4117647, 0.4117647, 0.4117647, 1.0);
   --  Dodger blue color.
   COLOR_DODGER_BLUE : constant Color := Godot.Color'(0.11764706, 0.5647059, 1.0, 1.0);
   --  Firebrick color.
   COLOR_FIREBRICK : constant Color := Godot.Color'(0.69803923, 0.13333334, 0.13333334, 1.0);
   --  Floral white color.
   COLOR_FLORAL_WHITE : constant Color := Godot.Color'(1.0, 0.98039216, 0.9411765, 1.0);
   --  Forest green color.
   COLOR_FOREST_GREEN : constant Color := Godot.Color'(0.13333334, 0.54509807, 0.13333334, 1.0);
   --  Fuchsia color.
   COLOR_FUCHSIA : constant Color := Godot.Color'(1.0, 0.0, 1.0, 1.0);
   --  Gainsboro color.
   COLOR_GAINSBORO : constant Color := Godot.Color'(0.8627451, 0.8627451, 0.8627451, 1.0);
   --  Ghost white color.
   COLOR_GHOST_WHITE : constant Color := Godot.Color'(0.972549, 0.972549, 1.0, 1.0);
   --  Gold color.
   COLOR_GOLD : constant Color := Godot.Color'(1.0, 0.84313726, 0.0, 1.0);
   --  Goldenrod color.
   COLOR_GOLDENROD : constant Color := Godot.Color'(0.85490197, 0.64705884, 0.1254902, 1.0);
   --  Gray color.
   COLOR_GRAY : constant Color := Godot.Color'(0.74509805, 0.74509805, 0.74509805, 1.0);
   --  Green color.
   COLOR_GREEN : constant Color := Godot.Color'(0.0, 1.0, 0.0, 1.0);
   --  Green yellow color.
   COLOR_GREEN_YELLOW : constant Color := Godot.Color'(0.6784314, 1.0, 0.18431373, 1.0);
   --  Honeydew color.
   COLOR_HONEYDEW : constant Color := Godot.Color'(0.9411765, 1.0, 0.9411765, 1.0);
   --  Hot pink color.
   COLOR_HOT_PINK : constant Color := Godot.Color'(1.0, 0.4117647, 0.7058824, 1.0);
   --  Indian red color.
   COLOR_INDIAN_RED : constant Color := Godot.Color'(0.8039216, 0.36078432, 0.36078432, 1.0);
   --  Indigo color.
   COLOR_INDIGO : constant Color := Godot.Color'(0.29411766, 0.0, 0.50980395, 1.0);
   --  Ivory color.
   COLOR_IVORY : constant Color := Godot.Color'(1.0, 1.0, 0.9411765, 1.0);
   --  Khaki color.
   COLOR_KHAKI : constant Color := Godot.Color'(0.9411765, 0.9019608, 0.54901963, 1.0);
   --  Lavender color.
   COLOR_LAVENDER : constant Color := Godot.Color'(0.9019608, 0.9019608, 0.98039216, 1.0);
   --  Lavender blush color.
   COLOR_LAVENDER_BLUSH : constant Color := Godot.Color'(1.0, 0.9411765, 0.9607843, 1.0);
   --  Lawn green color.
   COLOR_LAWN_GREEN : constant Color := Godot.Color'(0.4862745, 0.9882353, 0.0, 1.0);
   --  Lemon chiffon color.
   COLOR_LEMON_CHIFFON : constant Color := Godot.Color'(1.0, 0.98039216, 0.8039216, 1.0);
   --  Light blue color.
   COLOR_LIGHT_BLUE : constant Color := Godot.Color'(0.6784314, 0.84705883, 0.9019608, 1.0);
   --  Light coral color.
   COLOR_LIGHT_CORAL : constant Color := Godot.Color'(0.9411765, 0.5019608, 0.5019608, 1.0);
   --  Light cyan color.
   COLOR_LIGHT_CYAN : constant Color := Godot.Color'(0.8784314, 1.0, 1.0, 1.0);
   --  Light goldenrod color.
   COLOR_LIGHT_GOLDENROD : constant Color := Godot.Color'(0.98039216, 0.98039216, 0.8235294, 1.0);
   --  Light gray color.
   COLOR_LIGHT_GRAY : constant Color := Godot.Color'(0.827451, 0.827451, 0.827451, 1.0);
   --  Light green color.
   COLOR_LIGHT_GREEN : constant Color := Godot.Color'(0.5647059, 0.93333334, 0.5647059, 1.0);
   --  Light pink color.
   COLOR_LIGHT_PINK : constant Color := Godot.Color'(1.0, 0.7137255, 0.75686276, 1.0);
   --  Light salmon color.
   COLOR_LIGHT_SALMON : constant Color := Godot.Color'(1.0, 0.627451, 0.47843137, 1.0);
   --  Light sea green color.
   COLOR_LIGHT_SEA_GREEN : constant Color := Godot.Color'(0.1254902, 0.69803923, 0.6666667, 1.0);
   --  Light sky blue color.
   COLOR_LIGHT_SKY_BLUE : constant Color := Godot.Color'(0.5294118, 0.80784315, 0.98039216, 1.0);
   --  Light slate gray color.
   COLOR_LIGHT_SLATE_GRAY : constant Color := Godot.Color'(0.46666667, 0.53333336, 0.6, 1.0);
   --  Light steel blue color.
   COLOR_LIGHT_STEEL_BLUE : constant Color := Godot.Color'(0.6901961, 0.76862746, 0.87058824, 1.0);
   --  Light yellow color.
   COLOR_LIGHT_YELLOW : constant Color := Godot.Color'(1.0, 1.0, 0.8784314, 1.0);
   --  Lime color.
   COLOR_LIME : constant Color := Godot.Color'(0.0, 1.0, 0.0, 1.0);
   --  Lime green color.
   COLOR_LIME_GREEN : constant Color := Godot.Color'(0.19607843, 0.8039216, 0.19607843, 1.0);
   --  Linen color.
   COLOR_LINEN : constant Color := Godot.Color'(0.98039216, 0.9411765, 0.9019608, 1.0);
   --  Magenta color.
   COLOR_MAGENTA : constant Color := Godot.Color'(1.0, 0.0, 1.0, 1.0);
   --  Maroon color.
   COLOR_MAROON : constant Color := Godot.Color'(0.6901961, 0.1882353, 0.3764706, 1.0);
   --  Medium aquamarine color.
   COLOR_MEDIUM_AQUAMARINE : constant Color := Godot.Color'(0.4, 0.8039216, 0.6666667, 1.0);
   --  Medium blue color.
   COLOR_MEDIUM_BLUE : constant Color := Godot.Color'(0.0, 0.0, 0.8039216, 1.0);
   --  Medium orchid color.
   COLOR_MEDIUM_ORCHID : constant Color := Godot.Color'(0.7294118, 0.33333334, 0.827451, 1.0);
   --  Medium purple color.
   COLOR_MEDIUM_PURPLE : constant Color := Godot.Color'(0.5764706, 0.4392157, 0.85882354, 1.0);
   --  Medium sea green color.
   COLOR_MEDIUM_SEA_GREEN : constant Color := Godot.Color'(0.23529412, 0.7019608, 0.44313726, 1.0);
   --  Medium slate blue color.
   COLOR_MEDIUM_SLATE_BLUE : constant Color := Godot.Color'(0.48235294, 0.40784314, 0.93333334, 1.0);
   --  Medium spring green color.
   COLOR_MEDIUM_SPRING_GREEN : constant Color := Godot.Color'(0.0, 0.98039216, 0.6039216, 1.0);
   --  Medium turquoise color.
   COLOR_MEDIUM_TURQUOISE : constant Color := Godot.Color'(0.28235295, 0.81960785, 0.8, 1.0);
   --  Medium violet red color.
   COLOR_MEDIUM_VIOLET_RED : constant Color := Godot.Color'(0.78039217, 0.08235294, 0.52156866, 1.0);
   --  Midnight blue color.
   COLOR_MIDNIGHT_BLUE : constant Color := Godot.Color'(0.09803922, 0.09803922, 0.4392157, 1.0);
   --  Mint cream color.
   COLOR_MINT_CREAM : constant Color := Godot.Color'(0.9607843, 1.0, 0.98039216, 1.0);
   --  Misty rose color.
   COLOR_MISTY_ROSE : constant Color := Godot.Color'(1.0, 0.89411765, 0.88235295, 1.0);
   --  Moccasin color.
   COLOR_MOCCASIN : constant Color := Godot.Color'(1.0, 0.89411765, 0.70980394, 1.0);
   --  Navajo white color.
   COLOR_NAVAJO_WHITE : constant Color := Godot.Color'(1.0, 0.87058824, 0.6784314, 1.0);
   --  Navy blue color.
   COLOR_NAVY_BLUE : constant Color := Godot.Color'(0.0, 0.0, 0.5019608, 1.0);
   --  Old lace color.
   COLOR_OLD_LACE : constant Color := Godot.Color'(0.99215686, 0.9607843, 0.9019608, 1.0);
   --  Olive color.
   COLOR_OLIVE : constant Color := Godot.Color'(0.5019608, 0.5019608, 0.0, 1.0);
   --  Olive drab color.
   COLOR_OLIVE_DRAB : constant Color := Godot.Color'(0.41960785, 0.5568628, 0.13725491, 1.0);
   --  Orange color.
   COLOR_ORANGE : constant Color := Godot.Color'(1.0, 0.64705884, 0.0, 1.0);
   --  Orange red color.
   COLOR_ORANGE_RED : constant Color := Godot.Color'(1.0, 0.27058825, 0.0, 1.0);
   --  Orchid color.
   COLOR_ORCHID : constant Color := Godot.Color'(0.85490197, 0.4392157, 0.8392157, 1.0);
   --  Pale goldenrod color.
   COLOR_PALE_GOLDENROD : constant Color := Godot.Color'(0.93333334, 0.9098039, 0.6666667, 1.0);
   --  Pale green color.
   COLOR_PALE_GREEN : constant Color := Godot.Color'(0.59607846, 0.9843137, 0.59607846, 1.0);
   --  Pale turquoise color.
   COLOR_PALE_TURQUOISE : constant Color := Godot.Color'(0.6862745, 0.93333334, 0.93333334, 1.0);
   --  Pale violet red color.
   COLOR_PALE_VIOLET_RED : constant Color := Godot.Color'(0.85882354, 0.4392157, 0.5764706, 1.0);
   --  Papaya whip color.
   COLOR_PAPAYA_WHIP : constant Color := Godot.Color'(1.0, 0.9372549, 0.8352941, 1.0);
   --  Peach puff color.
   COLOR_PEACH_PUFF : constant Color := Godot.Color'(1.0, 0.85490197, 0.7254902, 1.0);
   --  Peru color.
   COLOR_PERU : constant Color := Godot.Color'(0.8039216, 0.52156866, 0.24705882, 1.0);
   --  Pink color.
   COLOR_PINK : constant Color := Godot.Color'(1.0, 0.7529412, 0.79607844, 1.0);
   --  Plum color.
   COLOR_PLUM : constant Color := Godot.Color'(0.8666667, 0.627451, 0.8666667, 1.0);
   --  Powder blue color.
   COLOR_POWDER_BLUE : constant Color := Godot.Color'(0.6901961, 0.8784314, 0.9019608, 1.0);
   --  Purple color.
   COLOR_PURPLE : constant Color := Godot.Color'(0.627451, 0.1254902, 0.9411765, 1.0);
   --  Rebecca purple color.
   COLOR_REBECCA_PURPLE : constant Color := Godot.Color'(0.4, 0.2, 0.6, 1.0);
   --  Red color.
   COLOR_RED : constant Color := Godot.Color'(1.0, 0.0, 0.0, 1.0);
   --  Rosy brown color.
   COLOR_ROSY_BROWN : constant Color := Godot.Color'(0.7372549, 0.56078434, 0.56078434, 1.0);
   --  Royal blue color.
   COLOR_ROYAL_BLUE : constant Color := Godot.Color'(0.25490198, 0.4117647, 0.88235295, 1.0);
   --  Saddle brown color.
   COLOR_SADDLE_BROWN : constant Color := Godot.Color'(0.54509807, 0.27058825, 0.07450981, 1.0);
   --  Salmon color.
   COLOR_SALMON : constant Color := Godot.Color'(0.98039216, 0.5019608, 0.44705883, 1.0);
   --  Sandy brown color.
   COLOR_SANDY_BROWN : constant Color := Godot.Color'(0.95686275, 0.6431373, 0.3764706, 1.0);
   --  Sea green color.
   COLOR_SEA_GREEN : constant Color := Godot.Color'(0.18039216, 0.54509807, 0.34117648, 1.0);
   --  Seashell color.
   COLOR_SEASHELL : constant Color := Godot.Color'(1.0, 0.9607843, 0.93333334, 1.0);
   --  Sienna color.
   COLOR_SIENNA : constant Color := Godot.Color'(0.627451, 0.32156864, 0.1764706, 1.0);
   --  Silver color.
   COLOR_SILVER : constant Color := Godot.Color'(0.7529412, 0.7529412, 0.7529412, 1.0);
   --  Sky blue color.
   COLOR_SKY_BLUE : constant Color := Godot.Color'(0.5294118, 0.80784315, 0.92156863, 1.0);
   --  Slate blue color.
   COLOR_SLATE_BLUE : constant Color := Godot.Color'(0.41568628, 0.3529412, 0.8039216, 1.0);
   --  Slate gray color.
   COLOR_SLATE_GRAY : constant Color := Godot.Color'(0.4392157, 0.5019608, 0.5647059, 1.0);
   --  Snow color.
   COLOR_SNOW : constant Color := Godot.Color'(1.0, 0.98039216, 0.98039216, 1.0);
   --  Spring green color.
   COLOR_SPRING_GREEN : constant Color := Godot.Color'(0.0, 1.0, 0.49803922, 1.0);
   --  Steel blue color.
   COLOR_STEEL_BLUE : constant Color := Godot.Color'(0.27450982, 0.50980395, 0.7058824, 1.0);
   --  Tan color.
   COLOR_TAN : constant Color := Godot.Color'(0.8235294, 0.7058824, 0.54901963, 1.0);
   --  Teal color.
   COLOR_TEAL : constant Color := Godot.Color'(0.0, 0.5019608, 0.5019608, 1.0);
   --  Thistle color.
   COLOR_THISTLE : constant Color := Godot.Color'(0.84705883, 0.7490196, 0.84705883, 1.0);
   --  Tomato color.
   COLOR_TOMATO : constant Color := Godot.Color'(1.0, 0.3882353, 0.2784314, 1.0);
   --  Transparent color (white with zero alpha).
   COLOR_TRANSPARENT : constant Color := Godot.Color'(1.0, 1.0, 1.0, 0.0);
   --  Turquoise color.
   COLOR_TURQUOISE : constant Color := Godot.Color'(0.2509804, 0.8784314, 0.8156863, 1.0);
   --  Violet color.
   COLOR_VIOLET : constant Color := Godot.Color'(0.93333334, 0.50980395, 0.93333334, 1.0);
   --  Web gray color.
   COLOR_WEB_GRAY : constant Color := Godot.Color'(0.5019608, 0.5019608, 0.5019608, 1.0);
   --  Web green color.
   COLOR_WEB_GREEN : constant Color := Godot.Color'(0.0, 0.5019608, 0.0, 1.0);
   --  Web maroon color.
   COLOR_WEB_MAROON : constant Color := Godot.Color'(0.5019608, 0.0, 0.0, 1.0);
   --  Web purple color.
   COLOR_WEB_PURPLE : constant Color := Godot.Color'(0.5019608, 0.0, 0.5019608, 1.0);
   --  Wheat color.
   COLOR_WHEAT : constant Color := Godot.Color'(0.9607843, 0.87058824, 0.7019608, 1.0);
   --  White color.
   COLOR_WHITE : constant Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
   --  White smoke color.
   COLOR_WHITE_SMOKE : constant Color := Godot.Color'(0.9607843, 0.9607843, 0.9607843, 1.0);
   --  Yellow color.
   COLOR_YELLOW : constant Color := Godot.Color'(1.0, 1.0, 0.0, 1.0);
   --  Yellow green color.
   COLOR_YELLOW_GREEN : constant Color := Godot.Color'(0.6039216, 0.8039216, 0.19607843, 1.0);

   -------------
   -- GString --
   -------------

   --  Constructs a new String from the given StringName.
   function To_GString (From : Godot.StringName) return Godot.GString;

   --  Constructs a new String from the given NodePath.
   function To_GString (From : Godot.NodePath) return Godot.GString;

   --  Performs a case-sensitive comparison to another string. Returns -1 if less than, 1 if greater than, or 0
   --  if equal. "Less than" and "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order.
   --  If the character comparison reaches the end of one string, but the other string contains more characters,
   --  then it will use length as the deciding factor: 1 will be returned if this string is longer than the To
   --  string, or -1 if shorter. Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Nocasecmp_To,
   --  Filecasecmp_To, and Naturalcasecmp_To.
   function Casecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   --  Performs a case-insensitive comparison to another string. Returns -1 if less than, 1 if greater than, or 0
   --  if equal. "Less than" or "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order. Internally, lowercase characters are converted to uppercase for the comparison.
   --  If the character comparison reaches the end of one string, but the other string contains more characters,
   --  then it will use length as the deciding factor: 1 will be returned if this string is longer than the To
   --  string, or -1 if shorter. Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Casecmp_To,
   --  Filenocasecmp_To, and Naturalnocasecmp_To.
   function Nocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   --  Performs a case-sensitive, natural order comparison to another string. Returns -1 if less than, 1 if
   --  greater than, or 0 if equal. "Less than" or "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order.
   --  When used for sorting, natural order comparison orders sequences of numbers by the combined value of each
   --  digit as is often expected, instead of the single digit's value. A sorted sequence of numbered strings
   --  will be ["1", "2", "3", ...], not ["1", "10", "2", "3", ...].
   --  If the character comparison reaches the end of one string, but the other string contains more characters,
   --  then it will use length as the deciding factor: 1 will be returned if this string is longer than the To
   --  string, or -1 if shorter. Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Naturalnocasecmp_To,
   --  Filecasecmp_To, and Nocasecmp_To.
   function Naturalcasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   --  Performs a case-insensitive, natural order comparison to another string. Returns -1 if less than, 1 if
   --  greater than, or 0 if equal. "Less than" or "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order. Internally, lowercase characters are converted to uppercase for the comparison.
   --  When used for sorting, natural order comparison orders sequences of numbers by the combined value of each
   --  digit as is often expected, instead of the single digit's value. A sorted sequence of numbered strings
   --  will be ["1", "2", "3", ...], not ["1", "10", "2", "3", ...].
   --  If the character comparison reaches the end of one string, but the other string contains more characters,
   --  then it will use length as the deciding factor: 1 will be returned if this string is longer than the To
   --  string, or -1 if shorter. Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Naturalcasecmp_To,
   --  Filenocasecmp_To, and Casecmp_To.
   function Naturalnocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   --  Like Naturalcasecmp_To but prioritizes strings that begin with periods (.) and underscores (_) before any
   --  other character. Useful when sorting folders or file names.
   --  To get a bool result from a string comparison, use the == operator instead. See also Filenocasecmp_To,
   --  Naturalcasecmp_To, and Casecmp_To.
   function Filecasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   --  Like Naturalnocasecmp_To but prioritizes strings that begin with periods (.) and underscores (_) before
   --  any other character. Useful when sorting folders or file names.
   --  To get a bool result from a string comparison, use the == operator instead. See also Filecasecmp_To,
   --  Naturalnocasecmp_To, and Nocasecmp_To.
   function Filenocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   --  Returns the number of characters in the string. Empty strings ("") always return 0. See also Is_Empty.
   function Length (Self : Godot.GString) return Long_Long_Integer;

   --  Returns part of the string from the position From with length Len. If Len is -1 (as by default), returns
   --  the rest of the string starting from the given position.
   function Substr
     (Self : Godot.GString;
      From : Long_Long_Integer;
      Len  : Long_Long_Integer := -1) return Godot.GString;

   --  Splits the string using a Delimiter and returns the substring at index Slice. Returns the original string
   --  if Delimiter does not occur in the string. Returns an empty string if the Slice does not exist.
   --  This is faster than Split, if you only need one or two substrings.
   --
   --    print("i/am/example/hi".get_slice("/", 2)) # Prints "example"
   function Get_Slice
     (Self      : Godot.GString;
      Delimiter : Godot.GString;
      Slice     : Long_Long_Integer) return Godot.GString;

   --  Splits the string using a Unicode character with code Delimiter and returns the substring at index Slice.
   --  Returns an empty string if the Slice does not exist.
   --  This is faster than Split, if you only need one or two substrings.
   --  This is a Unicode version of Get_Slice.
   function Get_Slicec
     (Self      : Godot.GString;
      Delimiter : Long_Long_Integer;
      Slice     : Long_Long_Integer) return Godot.GString;

   --  Returns the total number of slices when the string is split with the given Delimiter (see Split).
   --  Use Get_Slice to extract a specific slice.
   --
   --    print("i/am/example/string".get_slice_count("/")) # Prints '4'.
   --    print("i am example string".get_slice_count("/")) # Prints '1'.
   function Get_Slice_Count (Self : Godot.GString; Delimiter : Godot.GString) return Long_Long_Integer;

   --  Returns the index of the first occurrence of What in this string, or -1 if there are none. The search's
   --  start can be specified with From, continuing to the end of the string.
   --
   --    print("Team".find("I")) # Prints -1
   --
   --    print("Potato".find("t"))    # Prints 2
   --    print("Potato".find("t", 3)) # Prints 4
   --    print("Potato".find("t", 5)) # Prints -1
   --
   --  Note: If you just want to know whether the string contains What, use Contains. In GDScript, you may also
   --  use the in operator.
   --  Note: A negative value of From is converted to a starting index by counting back from the last possible
   --  index with enough space to find What.
   function Find
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the index of the first case-insensitive occurrence of What in this string, or -1 if there are
   --  none. The starting search index can be specified with From, continuing to the end of the string.
   function Findn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the number of occurrences of the substring What between From and To positions. If To is 0, the
   --  search continues until the end of the string.
   function Count
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the number of occurrences of the substring What between From and To positions, ignoring case. If
   --  To is 0, the search continues until the end of the string.
   function Countn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the index of the last occurrence of What in this string, or -1 if there are none. The search's
   --  start can be specified with From, continuing to the beginning of the string. This method is the reverse of
   --  Find.
   --  Note: A negative value of From is converted to a starting index by counting back from the last possible
   --  index with enough space to find What.
   --  Note: A value of From that is greater than the last possible index with enough space to find What is
   --  considered out-of-bounds, and returns -1.
   function Rfind
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the index of the last case-insensitive occurrence of What in this string, or -1 if there are none.
   --  The starting search index can be specified with From, continuing to the beginning of the string. This
   --  method is the reverse of Findn.
   function Rfindn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Does a simple expression match (also called "glob" or "globbing"), where * matches zero or more arbitrary
   --  characters and ? matches any single character except a period (.). An empty string or empty expression
   --  always evaluates to false.
   function Match (Self : Godot.GString; Expr : Godot.GString) return Boolean;

   --  Does a simple case-insensitive expression match, where * matches zero or more arbitrary characters and ?
   --  matches any single character except a period (.). An empty string or empty expression always evaluates to
   --  false.
   function Matchn (Self : Godot.GString; Expr : Godot.GString) return Boolean;

   --  Returns true if the string begins with the given Text. See also Ends_With.
   function Begins_With (Self : Godot.GString; Text : Godot.GString) return Boolean;

   --  Returns true if the string ends with the given Text. See also Begins_With.
   function Ends_With (Self : Godot.GString; Text : Godot.GString) return Boolean;

   --  Returns true if all characters of this string can be found in Text in their original order. This is not
   --  the same as Contains.
   --
   --    var text = "Wow, incredible!"
   --
   --    print("inedible".is_subsequence_of(text)) # Prints true
   --    print("Word!".is_subsequence_of(text))    # Prints true
   --    print("Window".is_subsequence_of(text))   # Prints false
   --    print("".is_subsequence_of(text))         # Prints true
   function Is_Subsequence_Of (Self : Godot.GString; Text : Godot.GString) return Boolean;

   --  Returns true if all characters of this string can be found in Text in their original order, ignoring case.
   --  This is not the same as Containsn.
   function Is_Subsequence_Ofn (Self : Godot.GString; Text : Godot.GString) return Boolean;

   --  Returns an array containing the bigrams (pairs of consecutive characters) of this string.
   --
   --    print("Get up!".bigrams()) # Prints ["Ge", "et", "t ", " u", "up", "p!"]
   function Bigrams (Self : Godot.GString) return Godot.PackedStringArray;

   --  Returns the similarity index (S?rensen-Dice coefficient
   --  (https://en.wikipedia.org/wiki/S%C3%B8rensen%E2%80%93Dice_coefficient)) of this string compared to
   --  another. A result of 1.0 means totally similar, while 0.0 means totally dissimilar.
   --
   --    print("ABC123".similarity("ABC123")) # Prints 1.0
   --    print("ABC123".similarity("XYZ456")) # Prints 0.0
   --    print("ABC123".similarity("123ABC")) # Prints 0.8
   --    print("ABC123".similarity("abc123")) # Prints 0.4
   function Similarity (Self : Godot.GString; Text : Godot.GString) return Long_Float;

   --  Formats the string by replacing all occurrences of Placeholder with the elements of Values.
   --  Values can be a Dictionary, an Array, or an Object. Any underscores in Placeholder will be replaced with
   --  the corresponding keys in advance. Array elements use their index as keys.
   --
   --    # Prints "Waiting for Godot is a play by Samuel Beckett, and Godot Engine is named after it."
   --    var use_array_values = "Waiting for {0} is a play by {1}, and {0} Engine is named after it."
   --    print(use_array_values.format(["Godot", "Samuel Beckett"]))
   --
   --    # Prints "User 42 is Godot."
   --    print("User {id} is {name}.".format({"id": 42, "name": "Godot"}))
   --
   --  Some additional handling is performed when Values is an Array. If Placeholder does not contain an
   --  underscore, the elements of the Values array will be used to replace one occurrence of the placeholder in
   --  order; If an element of Values is another 2-element array, it'll be interpreted as a key-value pair.
   --
   --    # Prints "User 42 is Godot."
   --    print("User {} is {}.".format([42, "Godot"], "{}"))
   --    print("User {id} is {name}.".format([["id", 42], ["name", "Godot"]]))
   --
   --  When passing an Object, the property names from Object.Get_Property_List are used as keys.
   --
   --    # Prints "Visible true, position (0, 0)"
   --    var node = Node2D.new()
   --    print("Visible {visible}, position {position}".format(node))
   --
   --  See also the GDScript format string ($DOCS_URL/tutorials/scripting/gdscript/gdscript_format_string.html)
   --  tutorial.
   --  Note: Each replacement is done sequentially for each element of Values, not all at once. This means that
   --  if any element is inserted and it contains another placeholder, it may be changed by the next replacement.
   --  While this can be very useful, it often causes unexpected results. If not necessary, make sure Values's
   --  elements do not contain placeholders.
   --
   --    print("{0} {1}".format(["{1}", "x"]))           # Prints "x x"
   --    print("{0} {1}".format(["x", "{0}"]))           # Prints "x {0}"
   --    print("{a} {b}".format({"a": "{b}", "b": "c"})) # Prints "c c"
   --    print("{a} {b}".format({"b": "c", "a": "{b}"})) # Prints "{b} c"
   --
   --  Note: In C#, it's recommended to interpolate strings with "$"
   --  (https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/tokens/interpolated), instead.
   function Format
     (Self        : Godot.GString;
      Values      : Godot.Variant;
      Placeholder : Godot.GString := +"{_}") return Godot.GString;

   --  Replaces all occurrences of What inside the string with the given Forwhat.
   function Replace
     (Self    : Godot.GString;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   --  Replaces all case-insensitive occurrences of What inside the string with the given Forwhat.
   function Replacen
     (Self    : Godot.GString;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   --  Replaces all occurrences of the Unicode character with code Key with the Unicode character with code
   --  With_Value. Faster version of Replace when the key is only one character long. To get a single character
   --  use "X".unicode_at(0) (note that some strings, like compound letters and emoji, can be composed of
   --  multiple unicode codepoints, and will not work with this method, use Length to make sure).
   function Replace_Char
     (Self       : Godot.GString;
      Key        : Long_Long_Integer;
      With_Value : Long_Long_Integer) return Godot.GString;

   --  Replaces any occurrence of the characters in Keys with the Unicode character with code With_Value. See
   --  also Replace_Char.
   function Replace_Chars
     (Self       : Godot.GString;
      Keys       : Godot.GString;
      With_Value : Long_Long_Integer) return Godot.GString;

   --  Removes all occurrences of the Unicode character with code What. Faster version of Replace when the key is
   --  only one character long and the replacement is "".
   function Remove_Char (Self : Godot.GString; What : Long_Long_Integer) return Godot.GString;

   --  Removes all occurrences of the characters in Chars. See also Remove_Char.
   function Remove_Chars (Self : Godot.GString; Chars : Godot.GString) return Godot.GString;

   --  Repeats this string a number of times. Count needs to be greater than 0. Otherwise, returns an empty
   --  string.
   function Repeat (Self : Godot.GString; Count : Long_Long_Integer) return Godot.GString;

   --  Returns the copy of this string in reverse order. This operation works on unicode codepoints, rather than
   --  sequences of codepoints, and may break things like compound letters or emojis.
   function Reverse_Value (Self : Godot.GString) return Godot.GString;

   --  Inserts What at the given Position in the string.
   function Insert
     (Self     : Godot.GString;
      Position : Long_Long_Integer;
      What     : Godot.GString) return Godot.GString;

   --  Returns a string with Chars characters erased starting from Position. If Chars goes beyond the string's
   --  length given the specified Position, fewer characters will be erased from the returned string. Returns an
   --  empty string if either Position or Chars is negative. Returns the original string unmodified if Chars is
   --  0.
   function Erase
     (Self     : Godot.GString;
      Position : Long_Long_Integer;
      Chars    : Long_Long_Integer := 1) return Godot.GString;

   --  Returns a copy of the string with changed appearance. Replaces underscores (_) and hyphens (-) with
   --  spaces, adds spaces before uppercase letters in the middle of a word, converts all letters to lowercase,
   --  then converts the first one and each one following a space to uppercase.
   --
   --    "move_local_x".capitalize()   # Returns "Move Local X"
   --    "sceneFile_path".capitalize() # Returns "Scene File Path"
   --    "2D, FPS, PNG".capitalize()   # Returns "2d, Fps, Png"
   --    "example-name".capitalize()   # Returns "Example Name"
   function Capitalize (Self : Godot.GString) return Godot.GString;

   --  Returns the string converted to camelCase.
   function To_Camel_Case (Self : Godot.GString) return Godot.GString;

   --  Returns the string converted to PascalCase.
   function To_Pascal_Case (Self : Godot.GString) return Godot.GString;

   --  Returns the string converted to snake_case.
   --  Note: Numbers followed by a single letter are not separated in the conversion to keep some words (such as
   --  "2D") together.
   --
   --    "Node2D".to_snake_case()               # Returns "node_2d"
   --    "2nd place".to_snake_case()            # Returns "2_nd_place"
   --    "Texture3DAssetFolder".to_snake_case() # Returns "texture_3d_asset_folder"
   function To_Snake_Case (Self : Godot.GString) return Godot.GString;

   --  Returns the string converted to kebab-case.
   --  Note: Numbers followed by a single letter are not separated in the conversion to keep some words (such as
   --  "2D") together.
   --
   --    "Node2D".to_kebab_case()               # Returns "node-2d"
   --    "2nd place".to_kebab_case()            # Returns "2-nd-place"
   --    "Texture3DAssetFolder".to_kebab_case() # Returns "texture-3d-asset-folder"
   function To_Kebab_Case (Self : Godot.GString) return Godot.GString;

   --  Splits the string using a Delimiter and returns an array of the substrings. If Delimiter is an empty
   --  string, each substring will be a single character. This method is the opposite of Join.
   --  If Allow_Empty is false, empty strings between adjacent delimiters are excluded from the array.
   --  If Maxsplit is greater than 0, the number of splits may not exceed Maxsplit. By default, the entire string
   --  is split.
   --
   --    var some_array = "One,Two,Three,Four".split(",", true, 2)
   --
   --    print(some_array.size()) # Prints 3
   --    print(some_array[0])     # Prints "One"
   --    print(some_array[1])     # Prints "Two"
   --    print(some_array[2])     # Prints "Three,Four"
   --
   --  Note: If you only need one substring from the array, consider using Get_Slice which is faster. If you need
   --  to split strings with more complex rules, use the RegEx class instead.
   function Split
     (Self        : Godot.GString;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   --  Splits the string using a Delimiter and returns an array of the substrings, starting from the end of the
   --  string. The splits in the returned array appear in the same order as the original string. If Delimiter is
   --  an empty string, each substring will be a single character.
   --  If Allow_Empty is false, empty strings between adjacent delimiters are excluded from the array.
   --  If Maxsplit is greater than 0, the number of splits may not exceed Maxsplit. By default, the entire string
   --  is split, which is mostly identical to Split.
   --
   --    var some_string = "One,Two,Three,Four"
   --    var some_array = some_string.rsplit(",", true, 1)
   --
   --    print(some_array.size()) # Prints 2
   --    print(some_array[0])     # Prints "One,Two,Three"
   --    print(some_array[1])     # Prints "Four"
   function Rsplit
     (Self        : Godot.GString;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   --  Splits the string into floats by using a Delimiter and returns a PackedFloat64Array.
   --  If Allow_Empty is false, empty or invalid float conversions between adjacent delimiters are excluded.
   --
   --    var a = "1,2,4.5".split_floats(",")         # a is [1.0, 2.0, 4.5]
   --    var c = "1| ||4.5".split_floats("|")        # c is [1.0, 0.0, 0.0, 4.5]
   --    var b = "1| ||4.5".split_floats("|", false) # b is [1.0, 4.5]
   function Split_Floats
     (Self        : Godot.GString;
      Delimiter   : Godot.GString;
      Allow_Empty : Boolean := True) return Godot.PackedFloat64Array;

   --  Returns the concatenation of Parts' elements, with each element separated by the string calling this
   --  method. This method is the opposite of Split.
   --
   --    var fruits = ["Apple", "Orange", "Pear", "Kiwi"]
   --
   --    print(", ".join(fruits))  # Prints "Apple, Orange, Pear, Kiwi"
   --    print("---".join(fruits)) # Prints "Apple---Orange---Pear---Kiwi"
   function Join (Self : Godot.GString; Parts : Godot.PackedStringArray) return Godot.GString;

   --  Returns the string converted to UPPERCASE.
   function To_Upper (Self : Godot.GString) return Godot.GString;

   --  Returns the string converted to lowercase.
   function To_Lower (Self : Godot.GString) return Godot.GString;

   --  Returns the first Length characters from the beginning of the string. If Length is negative, strips the
   --  last Length characters from the string's end.
   --
   --    print("Hello World!".left(3))  # Prints "Hel"
   --    print("Hello World!".left(-4)) # Prints "Hello Wo"
   function Left (Self : Godot.GString; Length : Long_Long_Integer) return Godot.GString;

   --  Returns the last Length characters from the end of the string. If Length is negative, strips the first
   --  Length characters from the string's beginning.
   --
   --    print("Hello World!".right(3))  # Prints "ld!"
   --    print("Hello World!".right(-4)) # Prints "o World!"
   function Right (Self : Godot.GString; Length : Long_Long_Integer) return Godot.GString;

   --  Strips all non-printable characters from the beginning and the end of the string. These include spaces,
   --  tabulations (\t), and newlines (\n \r).
   --  If Left is false, ignores the string's beginning. Likewise, if Right is false, ignores the string's end.
   function Strip_Edges
     (Self  : Godot.GString;
      Left  : Boolean := True;
      Right : Boolean := True) return Godot.GString;

   --  Strips all escape characters from the string. These include all non-printable control characters of the
   --  first page of the ASCII table (values from 0 to 31), such as tabulation (\t) and newline (\n, \r)
   --  characters, but not spaces.
   function Strip_Escapes (Self : Godot.GString) return Godot.GString;

   --  Removes a set of characters defined in Chars from the string's beginning. See also Rstrip.
   --  Note: Chars is not a prefix. Use Trim_Prefix to remove a single prefix, rather than a set of characters.
   function Lstrip (Self : Godot.GString; Chars : Godot.GString) return Godot.GString;

   --  Removes a set of characters defined in Chars from the string's end. See also Lstrip.
   --  Note: Chars is not a suffix. Use Trim_Suffix to remove a single suffix, rather than a set of characters.
   function Rstrip (Self : Godot.GString; Chars : Godot.GString) return Godot.GString;

   --  If the string is a valid file name or path, returns the file extension without the leading period (.).
   --  Otherwise, returns an empty string.
   --
   --    var a = "/path/to/file.txt".get_extension() # a is "txt"
   --    var b = "cool.txt".get_extension()          # b is "txt"
   --    var c = "cool.font.tres".get_extension()    # c is "tres"
   --    var d = ".pack1".get_extension()            # d is "pack1"
   --
   --    var e = "file.txt.".get_extension()  # e is ""
   --    var f = "file.txt..".get_extension() # f is ""
   --    var g = "txt".get_extension()        # g is ""
   --    var h = "".get_extension()           # h is ""
   function Get_Extension (Self : Godot.GString) return Godot.GString;

   --  If the string is a valid file path, returns the full file path, without the extension.
   --
   --    var base = "/path/to/file.txt".get_basename() # base is "/path/to/file"
   function Get_Basename (Self : Godot.GString) return Godot.GString;

   --  Concatenates Path at the end of the string as a subpath, adding / if necessary.
   --  Example: "this/is".path_join("path") == "this/is/path".
   function Path_Join (Self : Godot.GString; Path : Godot.GString) return Godot.GString;

   --  Returns the character code at position At_Value.
   --  See also Chr, @GDScript.Char, and @GDScript.Ord.
   function Unicode_At (Self : Godot.GString; At_Value : Long_Long_Integer) return Long_Long_Integer;

   --  Indents every line of the string with the given Prefix. Empty lines are not indented. See also Dedent to
   --  remove indentation.
   --  For example, the string can be indented with two tabulations using "\t\t", or four spaces using " ".
   function Indent (Self : Godot.GString; Prefix : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with indentation (leading tabs and spaces) removed. See also Indent to add
   --  indentation.
   function Dedent (Self : Godot.GString) return Godot.GString;

   --  Returns the 32-bit hash value representing the string's contents.
   --  Note: Strings with equal hash values are not guaranteed to be the same, as a result of hash collisions. On
   --  the contrary, strings with different hash values are guaranteed to be different.
   function Hash (Self : Godot.GString) return Long_Long_Integer;

   --  Returns the MD5 hash (https://en.wikipedia.org/wiki/MD5) of the string as another String.
   function Md_5_Text (Self : Godot.GString) return Godot.GString;

   --  Returns the SHA-1 (https://en.wikipedia.org/wiki/SHA-1) hash of the string as another String.
   function Sha_1_Text (Self : Godot.GString) return Godot.GString;

   --  Returns the SHA-256 (https://en.wikipedia.org/wiki/SHA-2) hash of the string as another String.
   function Sha_256_Text (Self : Godot.GString) return Godot.GString;

   --  Returns the MD5 hash (https://en.wikipedia.org/wiki/MD5) of the string as a PackedByteArray.
   function Md_5_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Returns the SHA-1 (https://en.wikipedia.org/wiki/SHA-1) hash of the string as a PackedByteArray.
   function Sha_1_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Returns the SHA-256 (https://en.wikipedia.org/wiki/SHA-2) hash of the string as a PackedByteArray.
   function Sha_256_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Returns true if the string's length is 0 (""). See also Length.
   function Is_Empty (Self : Godot.GString) return Boolean;

   --  Returns true if the string contains What. In GDScript, this corresponds to the in operator.
   --
   --    print("Node".contains("de")) # Prints true
   --    print("team".contains("I"))  # Prints false
   --    print("I" in "team")         # Prints false
   --
   --  If you need to know where What is within the string, use Find. See also Containsn.
   function Contains (Self : Godot.GString; What : Godot.GString) return Boolean;

   --  Returns true if the string contains What, ignoring case.
   --  If you need to know where What is within the string, use Findn. See also Contains.
   function Containsn (Self : Godot.GString; What : Godot.GString) return Boolean;

   --  Returns true if the string is a path to a file or directory, and its starting point is explicitly defined.
   --  This method is the opposite of Is_Relative_Path.
   --  This includes all paths starting with "res://", "user://", "C:\", "/", etc.
   function Is_Absolute_Path (Self : Godot.GString) return Boolean;

   --  Returns true if the string is a path, and its starting point is dependent on context. The path could begin
   --  from the current directory, or the current Node (if the string is derived from a NodePath), and may
   --  sometimes be prefixed with "./". This method is the opposite of Is_Absolute_Path.
   function Is_Relative_Path (Self : Godot.GString) return Boolean;

   --  If the string is a valid file path, converts the string into a canonical path. This is the shortest
   --  possible path, without "./", and all the unnecessary ".." and "/".
   --
   --    var simple_path = "./path/to///../file".simplify_path()
   --    print(simple_path) # Prints "path/file"
   function Simplify_Path (Self : Godot.GString) return Godot.GString;

   --  If the string is a valid file path, returns the base directory name.
   --
   --    var dir_path = "/path/to/file.txt".get_base_dir() # dir_path is "/path/to"
   function Get_Base_Dir (Self : Godot.GString) return Godot.GString;

   --  If the string is a valid file path, returns the file name, including the extension.
   --
   --    var file = "/path/to/icon.png".get_file() # file is "icon.png"
   function Get_File (Self : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with special characters escaped using the XML standard. If Escape_Quotes is
   --  true, the single quote (') and double quote (") characters are also escaped.
   function Xml_Escape (Self : Godot.GString; Escape_Quotes : Boolean := False) return Godot.GString;

   --  Returns a copy of the string with escaped characters replaced by their meanings according to the XML
   --  standard.
   function Xml_Unescape (Self : Godot.GString) return Godot.GString;

   --  Encodes the string to URL-friendly format. This method is meant to properly encode the parameters in a URL
   --  when sending an HTTP request. See also Uri_Decode.
   --
   --    var prefix = "$DOCS_URL/?highlight="
   --    var url = prefix + "Godot Engine:docs".uri_encode()
   --
   --    print(url) # Prints "$DOCS_URL/?highlight=Godot%20Engine%3%docs"
   function Uri_Encode (Self : Godot.GString) return Godot.GString;

   --  Decodes the string from its URL-encoded format. This method is meant to properly decode the parameters in
   --  a URL when receiving an HTTP request. See also Uri_Encode.
   --
   --    var url = "$DOCS_URL/?highlight=Godot%20Engine%3%docs"
   --    print(url.uri_decode()) # Prints "$DOCS_URL/?highlight=Godot Engine:docs"
   --
   --  Note: This method decodes + as space.
   function Uri_Decode (Self : Godot.GString) return Godot.GString;

   --  Decodes the file path from its URL-encoded format. Unlike Uri_Decode this method leaves + as is.
   function Uri_File_Decode (Self : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with special characters escaped using the C language standard.
   function C_Escape (Self : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with escaped characters replaced by their meanings. Supported escape
   --  sequences are \', \", \\, \a, \b, \f, \n, \r, \t, \v.
   --  Note: Unlike the GDScript parser, this method doesn't support the \uXXXX escape sequence.
   function C_Unescape (Self : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with special characters escaped using the JSON standard. Because it closely
   --  matches the C standard, it is possible to use C_Unescape to unescape the string, if necessary.
   function Json_Escape (Self : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with all characters that are not allowed in Node.name (. : @ / " %) replaced
   --  with underscores.
   function Validate_Node_Name (Self : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with all characters that are not allowed in Is_Valid_Filename replaced with
   --  underscores.
   function Validate_Filename (Self : Godot.GString) return Godot.GString;

   --  Returns true if this string is a valid ASCII identifier. A valid ASCII identifier may contain only
   --  letters, digits, and underscores (_), and the first character may not be a digit.
   --
   --    print("node_2d".is_valid_ascii_identifier())    # Prints true
   --    print("TYPE_FLOAT".is_valid_ascii_identifier()) # Prints true
   --    print("1st_method".is_valid_ascii_identifier()) # Prints false
   --    print("MyMethod#2".is_valid_ascii_identifier()) # Prints false
   --
   --  See also Is_Valid_Unicode_Identifier.
   function Is_Valid_Ascii_Identifier (Self : Godot.GString) return Boolean;

   --  Returns true if this string is a valid Unicode identifier.
   --  A valid Unicode identifier must begin with a Unicode character of class XID_Start or "_", and may contain
   --  Unicode characters of class XID_Continue in the other positions.
   --
   --    print("node_2d".is_valid_unicode_identifier())      # Prints true
   --    print("1st_method".is_valid_unicode_identifier())   # Prints false
   --    print("MyMethod#2".is_valid_unicode_identifier())   # Prints false
   --    print("allokepesseg".is_valid_unicode_identifier()) # Prints true
   --    print("????????????".is_valid_unicode_identifier()) # Prints true
   --    print("??".is_valid_unicode_identifier())         # Prints true
   --
   --  See also Is_Valid_Ascii_Identifier.
   --  Note: This method checks identifiers the same way as GDScript. See TextServer.Is_Valid_Identifier for more
   --  advanced checks.
   function Is_Valid_Unicode_Identifier (Self : Godot.GString) return Boolean;

   --  Returns true if this string is a valid identifier. A valid identifier may contain only letters, digits and
   --  underscores (_), and the first character may not be a digit.
   --
   --    print("node_2d".is_valid_identifier())    # Prints true
   --    print("TYPE_FLOAT".is_valid_identifier()) # Prints true
   --    print("1st_method".is_valid_identifier()) # Prints false
   --    print("MyMethod#2".is_valid_identifier()) # Prints false
   function Is_Valid_Identifier (Self : Godot.GString) return Boolean;

   --  Returns true if this string represents a valid integer. A valid integer only contains digits, and may be
   --  prefixed with a positive (+) or negative (-) sign. See also To_Int.
   --
   --    print("7".is_valid_int())    # Prints true
   --    print("1.65".is_valid_int()) # Prints false
   --    print("Hi".is_valid_int())   # Prints false
   --    print("+3".is_valid_int())   # Prints true
   --    print("-12".is_valid_int())  # Prints true
   function Is_Valid_Int (Self : Godot.GString) return Boolean;

   --  Returns true if this string represents a valid floating-point number. A valid float may contain only
   --  digits, one decimal point (.), and the exponent letter (e). It may also be prefixed with a positive (+) or
   --  negative (-) sign. Any valid integer is also a valid float (see Is_Valid_Int). See also To_Float.
   --
   --    print("1.7".is_valid_float())   # Prints true
   --    print("24".is_valid_float())    # Prints true
   --    print("7e3".is_valid_float())   # Prints true
   --    print("Hello".is_valid_float()) # Prints false
   function Is_Valid_Float (Self : Godot.GString) return Boolean;

   --  Returns true if this string is a valid hexadecimal number. A valid hexadecimal number only contains digits
   --  or letters A to F (either uppercase or lowercase), and may be prefixed with a positive (+) or negative (-)
   --  sign.
   --  If With_Prefix is true, the hexadecimal number needs to prefixed by "0x" to be considered valid.
   --
   --    print("A08E".is_valid_hex_number())    # Prints true
   --    print("-AbCdEf".is_valid_hex_number()) # Prints true
   --    print("2.5".is_valid_hex_number())     # Prints false
   --
   --    print("0xDEADC0DE".is_valid_hex_number(true)) # Prints true
   function Is_Valid_Hex_Number (Self : Godot.GString; With_Prefix : Boolean := False) return Boolean;

   --  Returns true if this string is a valid color in hexadecimal HTML notation. The string must be a
   --  hexadecimal value (see Is_Valid_Hex_Number) of either 3, 4, 6 or 8 digits, and may be prefixed by a hash
   --  sign (#). Other HTML notations for colors, such as names or hsl(), are not considered valid. See also
   --  Color.Html.
   function Is_Valid_Html_Color (Self : Godot.GString) return Boolean;

   --  Returns true if this string represents a well-formatted IPv4 or IPv6 address. This method considers
   --  reserved IP addresses (https://en.wikipedia.org/wiki/Reserved_IP_addresses) such as "0.0.0.0" and
   --  "ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff" as valid.
   function Is_Valid_Ip_Address (Self : Godot.GString) return Boolean;

   --  Returns true if this string is a valid file name. A valid file name cannot be empty, begin or end with
   --  space characters, or contain characters that are not allowed (: / \ ? * " | % < >).
   function Is_Valid_Filename (Self : Godot.GString) return Boolean;

   --  Converts the string representing an integer number into an int. This method removes any non-number
   --  character and stops at the first decimal point (.). See also Is_Valid_Int.
   --
   --    var a = "123".to_int()    # a is 123
   --    var b = "x1y2z3".to_int() # b is 123
   --    var c = "-1.2.3".to_int() # c is -1
   --    var d = "Hello!".to_int() # d is 0
   function To_Int (Self : Godot.GString) return Long_Long_Integer;

   --  Converts the string representing a decimal number into a float. This method stops on the first non-number
   --  character, except the first decimal point (.) and the exponent letter (e). See also Is_Valid_Float.
   --
   --    var a = "12.35".to_float()  # a is 12.35
   --    var b = "1.2.3".to_float()  # b is 1.2
   --    var c = "12xy3".to_float()  # c is 12.0
   --    var d = "1e3".to_float()    # d is 1000.0
   --    var e = "Hello!".to_float() # e is 0.0
   function To_Float (Self : Godot.GString) return Long_Float;

   --  Converts the string representing a hexadecimal number into an int. The string may be optionally prefixed
   --  with "0x", and an additional - prefix for negative numbers.
   --
   --    print("0xff".hex_to_int()) # Prints 255
   --    print("ab".hex_to_int())   # Prints 171
   function Hex_To_Int (Self : Godot.GString) return Long_Long_Integer;

   --  Converts the string representing a binary number into an int. The string may optionally be prefixed with
   --  "0b", and an additional - prefix for negative numbers.
   --
   --    print("101".bin_to_int())   # Prints 5
   --    print("0b101".bin_to_int()) # Prints 5
   --    print("-0b10".bin_to_int()) # Prints -2
   function Bin_To_Int (Self : Godot.GString) return Long_Long_Integer;

   --  Formats the string to be at least Min_Length long by adding Characters to the left of the string, if
   --  necessary. See also Rpad.
   function Lpad
     (Self       : Godot.GString;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   --  Formats the string to be at least Min_Length long, by adding Characters to the right of the string, if
   --  necessary. See also Lpad.
   function Rpad
     (Self       : Godot.GString;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   --  Formats the string representing a number to have an exact number of Digits_Value after the decimal point.
   function Pad_Decimals (Self : Godot.GString; Digits_Value : Long_Long_Integer) return Godot.GString;

   --  Formats the string representing a number to have an exact number of Digits_Value before the decimal point.
   function Pad_Zeros (Self : Godot.GString; Digits_Value : Long_Long_Integer) return Godot.GString;

   --  Removes the given Prefix from the start of the string, or returns the string unchanged.
   function Trim_Prefix (Self : Godot.GString; Prefix : Godot.GString) return Godot.GString;

   --  Removes the given Suffix from the end of the string, or returns the string unchanged.
   function Trim_Suffix (Self : Godot.GString; Suffix : Godot.GString) return Godot.GString;

   --  Converts the string to an ASCII (https://en.wikipedia.org/wiki/ASCII)/Latin-1 encoded PackedByteArray.
   --  This method is slightly faster than To_Utf_8_Buffer, but replaces all unsupported characters with spaces.
   --  This is the inverse of PackedByteArray.Get_String_From_Ascii.
   function To_Ascii_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Converts the string to a UTF-8 (https://en.wikipedia.org/wiki/UTF-8) encoded PackedByteArray. This method
   --  is slightly slower than To_Ascii_Buffer, but supports all UTF-8 characters. For most cases, prefer using
   --  this method. This is the inverse of PackedByteArray.Get_String_From_Utf_8.
   function To_Utf_8_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Converts the string to a UTF-16 (https://en.wikipedia.org/wiki/UTF-16) encoded PackedByteArray. This is
   --  the inverse of PackedByteArray.Get_String_From_Utf_16.
   function To_Utf_16_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Converts the string to a UTF-32 (https://en.wikipedia.org/wiki/UTF-32) encoded PackedByteArray. This is
   --  the inverse of PackedByteArray.Get_String_From_Utf_32.
   function To_Utf_32_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Converts the string to a wide character (https://en.wikipedia.org/wiki/Wide_character) (wchar_t, UTF-16 on
   --  Windows, UTF-32 on other platforms) encoded PackedByteArray. This is the inverse of
   --  PackedByteArray.Get_String_From_Wchar.
   function To_Wchar_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   --  Converts the string to system multibyte code page encoded PackedByteArray. If conversion fails, empty
   --  array is returned.
   --  The values permitted for Encoding are system dependent. If Encoding is empty string, system default
   --  encoding is used.
   --  - For Windows, see Code Page Identifiers
   --  (https://learn.microsoft.com/en-us/windows/win32/Intl/code-page-identifiers) .NET names.
   --  - For macOS and Linux/BSD, see libiconv library documentation and iconv --list for a list of supported
   --  encodings.
   function To_Multibyte_Char_Buffer
     (Self     : Godot.GString;
      Encoding : Godot.GString := +"") return Godot.PackedByteArray;

   --  Decodes a hexadecimal string as a PackedByteArray.
   --
   --    var text = "hello world"
   --    var encoded = text.to_utf8_buffer().hex_encode() # outputs "68656c6c6f20776f726c64"
   --    print(encoded.hex_decode().get_string_from_utf8())
   function Hex_Decode (Self : Godot.GString) return Godot.PackedByteArray;

   --  Converts the given Number to a string representation, in scientific notation.
   --
   --    var n = -5.2e8
   --    print(n)                        # Prints -520000000
   --    print(String.num_scientific(n)) # Prints -5.2e+08
   --
   --  Note: In C#, this method is not implemented. To achieve similar results, see C#'s Standard numeric format
   --  strings (https://learn.microsoft.com/en-us/dotnet/standard/base-types/standard-numeric-format-strings).
   function Num_Scientific (Number : Long_Float) return Godot.GString;

   --  Converts a float to a string representation of a decimal number, with the number of decimal places
   --  specified in Decimals.
   --  If Decimals is -1 as by default, the string representation may only have up to 14 significant digits, with
   --  digits before the decimal point having priority over digits after.
   --  Trailing zeros are not included in the string. The last digit is rounded, not truncated.
   --
   --    String.num(3.141593)     # Returns "3.141593"
   --    String.num(3.141593, 3)  # Returns "3.142"
   --    String.num(3.14159300)   # Returns "3.141593"
   --
   --    # Here, the last digit will be rounded up,
   --    # which reduces the total digit count, since trailing zeros are removed:
   --    String.num(42.129999, 5) # Returns "42.13"
   --
   --    # If `decimals` is not specified, the maximum number of significant digits is 14:
   --    String.num(-0.0000012345432123454321)     # Returns "-0.00000123454321"
   --    String.num(-10000.0000012345432123454321) # Returns "-10000.0000012345"
   function Num (Number : Long_Float; Decimals : Long_Long_Integer := -1) return Godot.GString;

   --  Converts the given Number to a string representation, with the given Base.
   --  By default, Base is set to decimal (10). Other common bases in programming include binary (2), octal
   --  (https://en.wikipedia.org/wiki/Octal) (8), hexadecimal (16).
   --  If Capitalize_Hex is true, digits higher than 9 are represented in uppercase.
   function Num_Int_64
     (Number         : Long_Long_Integer;
      Base           : Long_Long_Integer := 10;
      Capitalize_Hex : Boolean := False) return Godot.GString;

   --  Converts the given unsigned int to a string representation, with the given Base.
   --  By default, Base is set to decimal (10). Other common bases in programming include binary (2), octal
   --  (https://en.wikipedia.org/wiki/Octal) (8), hexadecimal (16).
   --  If Capitalize_Hex is true, digits higher than 9 are represented in uppercase.
   function Num_Uint_64
     (Number         : Long_Long_Integer;
      Base           : Long_Long_Integer := 10;
      Capitalize_Hex : Boolean := False) return Godot.GString;

   --  Returns a single Unicode character from the integer Code. You may use unicodelookup.com
   --  (https://unicodelookup.com/) or unicode.org (https://www.unicode.org/charts/) as points of reference.
   --
   --    print(String.chr(65))     # Prints "A"
   --    print(String.chr(129302)) # Prints "?" (robot face emoji)
   --
   --  See also Unicode_At, @GDScript.Char, and @GDScript.Ord.
   function Chr (Code : Long_Long_Integer) return Godot.GString;

   --  Converts Size which represents a number of bytes into a human-readable form.
   --  The result is in IEC prefix format (https://en.wikipedia.org/wiki/Binary_prefix#IEC_prefixes), which may
   --  end in either "B", "KiB", "MiB", "GiB", "TiB", "PiB", or "EiB".
   function Humanize_Size (Size : Long_Long_Integer) return Godot.GString;

   function "=" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function "<" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function "<=" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function ">" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function ">=" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function "+" (Left : Godot.GString; Right : Godot.GString) return Godot.GString;

   function "+" (Left : Godot.GString; Right : Godot.StringName) return Godot.GString;

   -------------
   -- Vector2 --
   -------------

   --  Constructs a new Vector2 from Vector2i.
   --
   --  Computed in Ada: needs no engine.
   function To_Vector2 (From : Godot.Vector2i) return Godot.Vector2;

   --  Returns this vector's angle with respect to the positive X axis, or (1, 0) vector, in radians.
   --  For example, Vector2.RIGHT.angle() will return zero, Vector2.DOWN.angle() will return PI / 2 (a quarter
   --  turn, or 90 degrees), and Vector2(1, -1).angle() will return -PI / 4 (a negative eighth turn, or -45
   --  degrees).
   --  This is equivalent to calling @GlobalScope.Atan_2 with y and x.
   --  Illustration of the returned angle.
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/vector2_angle.png)
   --
   --  Computed in Ada: needs no engine.
   function Angle (Self : Godot.Vector2) return Long_Float;

   --  Returns the signed angle to the given vector, in radians. The result ranges from -PI to PI (inclusive).
   --  Illustration of the returned angle.
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/vector2_angle_to.png)
   --
   --  Computed in Ada: needs no engine.
   function Angle_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   --  Returns the signed angle between the X axis and the line from this vector to point To, in radians. The
   --  result ranges from -PI to PI (inclusive).
   --  a.angle_to_point(b) is equivalent to (b - a).angle(). See also Angle.
   --  Illustration of the returned angle.
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/vector2_angle_to_point.png)
   --
   --  Computed in Ada: needs no engine.
   function Angle_To_Point (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   --  Returns the normalized vector pointing from this vector to To.
   --  a.direction_to(b) is equivalent to (b - a).normalized(). See also Normalized.
   --
   --  Computed in Ada: needs no engine.
   function Direction_To (Self : Godot.Vector2; To : Godot.Vector2) return Godot.Vector2;

   --  Returns the Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this vector and
   --  To.
   --
   --  Computed in Ada: needs no engine.
   function Distance_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   --  Returns the squared Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this
   --  vector and To.
   --  This method runs faster than Distance_To, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Distance_Squared_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   --  Returns the length (magnitude) of this vector.
   --
   --  Computed in Ada: needs no engine.
   function Length (Self : Godot.Vector2) return Long_Float;

   --  Returns the squared length (squared magnitude) of this vector.
   --  This method runs faster than Length, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Length_Squared (Self : Godot.Vector2) return Long_Float;

   --  Returns the vector with a maximum length by limiting its length to Length. If the vector is non-finite,
   --  the result is undefined.
   --
   --  Computed in Ada: needs no engine.
   function Limit_Length (Self : Godot.Vector2; Length : Long_Float := 1.0) return Godot.Vector2;

   --  Returns the result of scaling the vector to unit length. Equivalent to v / v.length(). Returns (0, 0) if
   --  v.length() == 0. See also Is_Normalized.
   --  Note: This function may return incorrect values if the input vector length is near zero.
   --
   --  Computed in Ada: needs no engine.
   function Normalized (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns true if the vector is normalized, i.e. its length is approximately equal to 1.
   --
   --  Computed in Ada: needs no engine.
   function Is_Normalized (Self : Godot.Vector2) return Boolean;

   --  Returns true if this vector and To are approximately equal, by running @GlobalScope.Is_Equal_Approx on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Vector2; To : Godot.Vector2) return Boolean;

   --  Returns true if this vector's values are approximately zero, by running @GlobalScope.Is_Zero_Approx on
   --  each component.
   --  This method is faster than using Is_Equal_Approx with one value as a zero vector.
   --
   --  Computed in Ada: needs no engine.
   function Is_Zero_Approx (Self : Godot.Vector2) return Boolean;

   --  Returns true if this vector is finite, by calling @GlobalScope.Is_Finite on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Vector2) return Boolean;

   --  Returns the inverse of the vector. This is the same as Vector2(1.0 / v.x, 1.0 / v.y).
   --
   --  Computed in Ada: needs no engine.
   function Inverse (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns a vector composed of the @GlobalScope.Fposmod of this vector's components and Mod_Value.
   --
   --  Computed in Ada: needs no engine.
   function Posmod (Self : Godot.Vector2; Mod_Value : Long_Float) return Godot.Vector2;

   --  Returns a vector composed of the @GlobalScope.Fposmod of this vector's components and Modv's components.
   --
   --  Computed in Ada: needs no engine.
   function Posmodv (Self : Godot.Vector2; Modv : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector resulting from projecting this vector onto the given vector B. The resulting new
   --  vector is parallel to B. See also Slide.
   --  Note: If the vector B is a zero vector, the components of the resulting new vector will be @GDScript.NAN.
   --
   --  Computed in Ada: needs no engine.
   function Project (Self : Godot.Vector2; B : Godot.Vector2) return Godot.Vector2;

   --  Returns the result of the linear interpolation between this vector and To by amount Weight. Weight is on
   --  the range of 0.0 to 1.0, representing the amount of interpolation.
   --
   --  Computed in Ada: needs no engine.
   function Lerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   --  Returns the result of spherical linear interpolation between this vector and To, by amount Weight. Weight
   --  is on the range of 0.0 to 1.0, representing the amount of interpolation.
   --  This method also handles interpolating the lengths if the input vectors have different lengths. For the
   --  special case of one or both input vectors having zero length, this method behaves like Lerp.
   --
   --  Computed in Ada: needs no engine.
   function Slerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   --  Performs a cubic interpolation between this vector and B using Pre_A and Post_B as handles, and returns
   --  the result at position Weight. Weight is on the range of 0.0 to 1.0, representing the amount of
   --  interpolation.
   function Cubic_Interpolate
     (Self   : Godot.Vector2;
      B      : Godot.Vector2;
      Pre_A  : Godot.Vector2;
      Post_B : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   --  Performs a cubic interpolation between this vector and B using Pre_A and Post_B as handles, and returns
   --  the result at position Weight. Weight is on the range of 0.0 to 1.0, representing the amount of
   --  interpolation.
   --  It can perform smoother interpolation than Cubic_Interpolate by the time values.
   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector2;
      B        : Godot.Vector2;
      Pre_A    : Godot.Vector2;
      Post_B   : Godot.Vector2;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector2;

   --  Returns the point at the given T on the Bezier curve (https://en.wikipedia.org/wiki/B%C3%A9zier_curve)
   --  defined by this vector and the given Control_1, Control_2, and End_Value points.
   function Bezier_Interpolate
     (Self      : Godot.Vector2;
      Control_1 : Godot.Vector2;
      Control_2 : Godot.Vector2;
      End_Value : Godot.Vector2;
      T         : Long_Float) return Godot.Vector2;

   --  Returns the derivative at the given T on the Bezier curve
   --  (https://en.wikipedia.org/wiki/B%C3%A9zier_curve) defined by this vector and the given Control_1,
   --  Control_2, and End_Value points.
   function Bezier_Derivative
     (Self      : Godot.Vector2;
      Control_1 : Godot.Vector2;
      Control_2 : Godot.Vector2;
      End_Value : Godot.Vector2;
      T         : Long_Float) return Godot.Vector2;

   --  Returns the axis of the vector's highest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_X.
   --
   --  Computed in Ada: needs no engine.
   function Max_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer;

   --  Returns the axis of the vector's lowest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_Y.
   --
   --  Computed in Ada: needs no engine.
   function Min_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer;

   --  Returns a new vector moved toward To by the fixed Delta_Value amount. Will not go past the final value.
   --
   --  Computed in Ada: needs no engine.
   function Move_Toward
     (Self        : Godot.Vector2;
      To          : Godot.Vector2;
      Delta_Value : Long_Float) return Godot.Vector2;

   --  Returns the result of rotating this vector by Angle (in radians). See also @GlobalScope.Deg_To_Rad.
   --
   --  Computed in Ada: needs no engine.
   function Rotated (Self : Godot.Vector2; Angle : Long_Float) return Godot.Vector2;

   --  Returns a perpendicular vector rotated 90 degrees counter-clockwise compared to the original, with the
   --  same length.
   --
   --  Computed in Ada: needs no engine.
   function Orthogonal (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector with all components rounded down (towards negative infinity).
   --
   --  Computed in Ada: needs no engine.
   function Floor (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector with all components rounded up (towards positive infinity).
   --
   --  Computed in Ada: needs no engine.
   function Ceil (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector with all components rounded to the nearest integer, with halfway cases rounded away
   --  from zero.
   --
   --  Computed in Ada: needs no engine.
   function Round (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns this vector's aspect ratio, which is x divided by y.
   --
   --  Computed in Ada: needs no engine.
   function Aspect (Self : Godot.Vector2) return Long_Float;

   --  Returns the dot product of this vector and With_Value. This can be used to compare the angle between two
   --  vectors. For example, this can be used to determine whether an enemy is facing the player.
   --  The dot product will be 0 for a right angle (90 degrees), greater than 0 for angles narrower than 90
   --  degrees and lower than 0 for angles wider than 90 degrees.
   --  When using unit (normalized) vectors, the result will always be between -1.0 (180 degree angle) when the
   --  vectors are facing opposite directions, and 1.0 (0 degree angle) when the vectors are aligned.
   --  Note: a.dot(b) is equivalent to b.dot(a).
   --
   --  Computed in Ada: needs no engine.
   function Dot (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float;

   --  Returns a new vector resulting from sliding this vector along a line with normal N. The resulting new
   --  vector is perpendicular to N, and is equivalent to this vector minus its projection on N. See also
   --  Project.
   --  Note: The vector N must be normalized. See also Normalized.
   --
   --  Computed in Ada: needs no engine.
   function Slide (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2;

   --  Returns the vector "bounced off" from a line defined by the given normal N perpendicular to the line.
   --  Note: Bounce performs the operation that most engines and frameworks call [code
   --  skip-lint]reflect()[/code].
   --
   --  Computed in Ada: needs no engine.
   function Bounce (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2;

   --  Returns the result of reflecting the vector from a line defined by the given direction vector Line.
   --  Note: Reflect differs from what other engines and frameworks call [code skip-lint]reflect()[/code]. In
   --  other engines, [code skip-lint]reflect()[/code] takes a normal direction which is a direction
   --  perpendicular to the line. In Godot, you specify the direction of the line directly. See also Bounce which
   --  does what most engines call [code skip-lint]reflect()[/code].
   --
   --  Computed in Ada: needs no engine.
   function Reflect (Self : Godot.Vector2; Line : Godot.Vector2) return Godot.Vector2;

   --  Returns the 2D analog of the cross product for this vector and With_Value.
   --  This is the signed area of the parallelogram formed by the two vectors. If the second vector is clockwise
   --  from the first vector, then the cross product is the positive area. If counter-clockwise, the cross
   --  product is the negative area. If the two vectors are parallel this returns zero, making it useful for
   --  testing if two vectors are parallel.
   --  Note: Cross product is not defined in 2D mathematically. This method embeds the 2D vectors in the XY plane
   --  of 3D space and uses their cross product's Z component as the analog.
   --
   --  Computed in Ada: needs no engine.
   function Cross (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float;

   --  Returns a new vector with all components in absolute values (i.e. positive).
   --
   --  Computed in Ada: needs no engine.
   function Abs_Value (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector with each component set to 1.0 if it's positive, -1.0 if it's negative, and 0.0 if
   --  it's zero. The result is identical to calling @GlobalScope.Sign on each component.
   --
   --  Computed in Ada: needs no engine.
   function Sign (Self : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector with all components clamped between the components of Min and Max, by running
   --  @GlobalScope.Clamp on each component.
   --
   --  Computed in Ada: needs no engine.
   function Clamp
     (Self : Godot.Vector2;
      Min  : Godot.Vector2;
      Max  : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector with all components clamped between Min and Max, by running @GlobalScope.Clamp on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Clampf
     (Self : Godot.Vector2;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector2;

   --  Returns a new vector with each component snapped to the nearest multiple of the corresponding component in
   --  Step. This can also be used to round the components to an arbitrary number of decimals.
   --
   --  Computed in Ada: needs no engine.
   function Snapped (Self : Godot.Vector2; Step : Godot.Vector2) return Godot.Vector2;

   --  Returns a new vector with each component snapped to the nearest multiple of Step. This can also be used to
   --  round the components to an arbitrary number of decimals.
   --
   --  Computed in Ada: needs no engine.
   function Snappedf (Self : Godot.Vector2; Step : Long_Float) return Godot.Vector2;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector2(minf(x, with.x), minf(y,
   --  with.y)).
   --
   --  Computed in Ada: needs no engine.
   function Min (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector2(minf(x, with), minf(y,
   --  with)).
   --
   --  Computed in Ada: needs no engine.
   function Minf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector2(maxf(x, with.x), maxf(y,
   --  with.y)).
   --
   --  Computed in Ada: needs no engine.
   function Max (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector2(maxf(x, with), maxf(y,
   --  with)).
   --
   --  Computed in Ada: needs no engine.
   function Maxf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2;

   --  Creates a Vector2 rotated to the given Angle in radians. This is equivalent to doing Vector2(cos(angle),
   --  sin(angle)) or Vector2.RIGHT.rotated(angle).
   --
   --    print(Vector2.from_angle(0)) # Prints (1.0, 0.0)
   --    print(Vector2(1, 0).angle()) # Prints 0.0, which is the angle used above.
   --    print(Vector2.from_angle(PI / 2)) # Prints (0.0, 1.0)
   --
   --  Note: The length of the returned Vector2 is approximately 1.0, but is is not guaranteed to be exactly 1.0
   --  due to floating-point precision issues. Call Normalized on the returned Vector2 if you require a unit
   --  vector.
   --
   --  Computed in Ada: needs no engine.
   function From_Angle (Angle : Long_Float) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "<" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   --  Computed in Ada: needs no engine.
   function "<=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector2; Right : Godot.Transform2D) return Godot.Vector2;

   --------------
   -- Vector2i --
   --------------

   --  Constructs a new Vector2i from the given Vector2 by truncating components' fractional parts (rounding
   --  towards zero). For a different behavior consider passing the result of Vector2.Ceil, Vector2.Floor or
   --  Vector2.Round to this constructor instead.
   --
   --  Computed in Ada: needs no engine.
   function To_Vector2i (From : Godot.Vector2) return Godot.Vector2i;

   --  Returns the aspect ratio of this vector, the ratio of x to y.
   --
   --  Computed in Ada: needs no engine.
   function Aspect (Self : Godot.Vector2i) return Long_Float;

   --  Returns the axis of the vector's highest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_X.
   --
   --  Computed in Ada: needs no engine.
   function Max_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer;

   --  Returns the axis of the vector's lowest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_Y.
   --
   --  Computed in Ada: needs no engine.
   function Min_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer;

   --  Returns the Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this vector and
   --  To.
   --
   --  Computed in Ada: needs no engine.
   function Distance_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Float;

   --  Returns the squared Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this
   --  vector and To.
   --  This method runs faster than Distance_To, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Distance_Squared_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Long_Integer;

   --  Returns the length (magnitude) of this vector.
   --
   --  Computed in Ada: needs no engine.
   function Length (Self : Godot.Vector2i) return Long_Float;

   --  Returns the squared length (squared magnitude) of this vector.
   --  This method runs faster than Length, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Length_Squared (Self : Godot.Vector2i) return Long_Long_Integer;

   --  Returns a new vector with each component set to 1 if it's positive, -1 if it's negative, and 0 if it's
   --  zero. The result is identical to calling @GlobalScope.Sign on each component.
   --
   --  Computed in Ada: needs no engine.
   function Sign (Self : Godot.Vector2i) return Godot.Vector2i;

   --  Returns a new vector with all components in absolute values (i.e. positive).
   --
   --  Computed in Ada: needs no engine.
   function Abs_Value (Self : Godot.Vector2i) return Godot.Vector2i;

   --  Returns a new vector with all components clamped between the components of Min and Max, by running
   --  @GlobalScope.Clamp on each component.
   --
   --  Computed in Ada: needs no engine.
   function Clamp
     (Self : Godot.Vector2i;
      Min  : Godot.Vector2i;
      Max  : Godot.Vector2i) return Godot.Vector2i;

   --  Returns a new vector with all components clamped between Min and Max, by running @GlobalScope.Clamp on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Clampi
     (Self : Godot.Vector2i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector2i;

   --  Returns a new vector with each component snapped to the closest multiple of the corresponding component in
   --  Step.
   --
   --  Computed in Ada: needs no engine.
   function Snapped (Self : Godot.Vector2i; Step : Godot.Vector2i) return Godot.Vector2i;

   --  Returns a new vector with each component snapped to the closest multiple of Step.
   --
   --  Computed in Ada: needs no engine.
   function Snappedi (Self : Godot.Vector2i; Step : Long_Long_Integer) return Godot.Vector2i;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector2i(mini(x, with.x), mini(y,
   --  with.y)).
   --
   --  Computed in Ada: needs no engine.
   function Min (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector2i(mini(x, with), mini(y,
   --  with)).
   --
   --  Computed in Ada: needs no engine.
   function Mini (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector2i(maxi(x, with.x), maxi(y,
   --  with.y)).
   --
   --  Computed in Ada: needs no engine.
   function Max (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector2i(maxi(x, with), maxi(y,
   --  with)).
   --
   --  Computed in Ada: needs no engine.
   function Maxi (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector2i) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector2i) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "rem" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "<" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   --  Computed in Ada: needs no engine.
   function "<=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "rem" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   -----------
   -- Rect2 --
   -----------

   --  Constructs a Rect2 from a Rect2i.
   function To_Rect2 (From : Godot.Rect2i) return Godot.Rect2;

   --  Constructs a Rect2 by setting its position to (X, Y), and its size to (Width, Height).
   function To_Rect2
     (X      : Long_Float;
      Y      : Long_Float;
      Width  : Long_Float;
      Height : Long_Float) return Godot.Rect2;

   --  Returns the center point of the rectangle. This is the same as position + (size / 2.0).
   function Get_Center (Self : Godot.Rect2) return Godot.Vector2;

   --  Returns the rectangle's area. This is equivalent to size.x * size.y. See also Has_Area.
   function Get_Area (Self : Godot.Rect2) return Long_Float;

   --  Returns true if this rectangle has positive width and height. See also Get_Area.
   function Has_Area (Self : Godot.Rect2) return Boolean;

   --  Returns true if the rectangle contains the given Point. By convention, points on the right and bottom
   --  edges are not included.
   --  Note: This method is not reliable for Rect2 with a negative size. Use Abs_Value first to get a valid
   --  rectangle.
   function Has_Point (Self : Godot.Rect2; Point : Godot.Vector2) return Boolean;

   --  Returns true if this rectangle and Rect are approximately equal, by calling Vector2.Is_Equal_Approx on the
   --  position and the size.
   function Is_Equal_Approx (Self : Godot.Rect2; Rect : Godot.Rect2) return Boolean;

   --  Returns true if this rectangle's values are finite, by calling Vector2.Is_Finite on the position and the
   --  size.
   function Is_Finite (Self : Godot.Rect2) return Boolean;

   --  Returns true if this rectangle overlaps with the B rectangle. The edges of both rectangles are excluded,
   --  unless Include_Borders is true.
   function Intersects
     (Self            : Godot.Rect2;
      B               : Godot.Rect2;
      Include_Borders : Boolean := False) return Boolean;

   --  Returns true if this rectangle completely encloses the B rectangle.
   function Encloses (Self : Godot.Rect2; B : Godot.Rect2) return Boolean;

   --  Returns the intersection between this rectangle and B. If the rectangles do not intersect, returns an
   --  empty Rect2.
   --
   --    var rect1 = Rect2(0, 0, 5, 10)
   --    var rect2 = Rect2(2, 0, 8, 4)
   --
   --    var a = rect1.intersection(rect2) # a is Rect2(2, 0, 3, 4)
   --
   --  Note: If you only need to know whether two rectangles are overlapping, use Intersects, instead.
   function Intersection (Self : Godot.Rect2; B : Godot.Rect2) return Godot.Rect2;

   --  Returns a Rect2 that encloses both this rectangle and B around the edges. See also Encloses.
   function Merge (Self : Godot.Rect2; B : Godot.Rect2) return Godot.Rect2;

   --  Returns a copy of this rectangle expanded to align the edges with the given To point, if necessary.
   --
   --    var rect = Rect2(0, 0, 5, 2)
   --
   --    rect = rect.expand(Vector2(10, 0)) # rect is Rect2(0, 0, 10, 2)
   --    rect = rect.expand(Vector2(-5, 5)) # rect is Rect2(-5, 0, 15, 5)
   function Expand (Self : Godot.Rect2; To : Godot.Vector2) return Godot.Rect2;

   --  Returns the vertex's position of this rect that's the farthest in the given direction. This point is
   --  commonly known as the support point in collision detection algorithms.
   function Get_Support (Self : Godot.Rect2; Direction : Godot.Vector2) return Godot.Vector2;

   --  Returns a copy of this rectangle extended on all sides by the given Amount. A negative Amount shrinks the
   --  rectangle instead. See also Grow_Individual and Grow_Side.
   --
   --    var a = Rect2(4, 4, 8, 8).grow(4) # a is Rect2(0, 0, 16, 16)
   --    var b = Rect2(0, 0, 8, 4).grow(2) # b is Rect2(-2, -2, 12, 8)
   function Grow (Self : Godot.Rect2; Amount : Long_Float) return Godot.Rect2;

   --  Returns a copy of this rectangle with its Side extended by the given Amount (see Side constants). A
   --  negative Amount shrinks the rectangle, instead. See also Grow and Grow_Individual.
   function Grow_Side
     (Self   : Godot.Rect2;
      Side   : Long_Long_Integer;
      Amount : Long_Float) return Godot.Rect2;

   --  Returns a copy of this rectangle with its Left, Top, Right, and Bottom sides extended by the given
   --  amounts. Negative values shrink the sides, instead. See also Grow and Grow_Side.
   function Grow_Individual
     (Self   : Godot.Rect2;
      Left   : Long_Float;
      Top    : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float) return Godot.Rect2;

   --  Returns a Rect2 equivalent to this rectangle, with its width and height modified to be non-negative
   --  values, and with its position being the top-left corner of the rectangle.
   --
   --    var rect = Rect2(25, 25, -100, -50)
   --    var absolute = rect.abs() # absolute is Rect2(-75, -25, 100, 50)
   --
   --  Note: It's recommended to use this method when size is negative, as most other methods in Godot assume
   --  that the position is the top-left corner, and the end is the bottom-right corner.
   function Abs_Value (Self : Godot.Rect2) return Godot.Rect2;

   function "*" (Left : Godot.Rect2; Right : Godot.Transform2D) return Godot.Rect2;

   ------------
   -- Rect2i --
   ------------

   --  Constructs a Rect2i from a Rect2. The floating-point coordinates are truncated.
   function To_Rect2i (From : Godot.Rect2) return Godot.Rect2i;

   --  Constructs a Rect2i by setting its position to (X, Y), and its size to (Width, Height).
   function To_Rect2i
     (X      : Long_Long_Integer;
      Y      : Long_Long_Integer;
      Width  : Long_Long_Integer;
      Height : Long_Long_Integer) return Godot.Rect2i;

   --  Returns the center point of the rectangle. This is the same as position + (size / 2).
   --  Note: If the size is odd, the result will be rounded towards position.
   function Get_Center (Self : Godot.Rect2i) return Godot.Vector2i;

   --  Returns the rectangle's area. This is equivalent to size.x * size.y. See also Has_Area.
   function Get_Area (Self : Godot.Rect2i) return Long_Long_Integer;

   --  Returns true if this rectangle has positive width and height. See also Get_Area.
   function Has_Area (Self : Godot.Rect2i) return Boolean;

   --  Returns true if the rectangle contains the given Point. By convention, points on the right and bottom
   --  edges are not included.
   --  Note: This method is not reliable for Rect2i with a negative size. Use Abs_Value first to get a valid
   --  rectangle.
   function Has_Point (Self : Godot.Rect2i; Point : Godot.Vector2i) return Boolean;

   --  Returns true if this rectangle overlaps with the B rectangle. The edges of both rectangles are excluded.
   function Intersects (Self : Godot.Rect2i; B : Godot.Rect2i) return Boolean;

   --  Returns true if this Rect2i completely encloses another one.
   function Encloses (Self : Godot.Rect2i; B : Godot.Rect2i) return Boolean;

   --  Returns the intersection between this rectangle and B. If the rectangles do not intersect, returns an
   --  empty Rect2i.
   --
   --    var a = Rect2i(0, 0, 5, 10)
   --    var b = Rect2i(2, 0, 8, 4)
   --
   --    var c = a.intersection(b) # c is Rect2i(2, 0, 3, 4)
   --
   --  Note: If you only need to know whether two rectangles are overlapping, use Intersects, instead.
   function Intersection (Self : Godot.Rect2i; B : Godot.Rect2i) return Godot.Rect2i;

   --  Returns a Rect2i that encloses both this rectangle and B around the edges. See also Encloses.
   function Merge (Self : Godot.Rect2i; B : Godot.Rect2i) return Godot.Rect2i;

   --  Returns a copy of this rectangle expanded to align the edges with the given To point, if necessary.
   --
   --    var rect = Rect2i(0, 0, 5, 2)
   --
   --    rect = rect.expand(Vector2i(10, 0)) # rect is Rect2i(0, 0, 10, 2)
   --    rect = rect.expand(Vector2i(-5, 5)) # rect is Rect2i(-5, 0, 15, 5)
   function Expand (Self : Godot.Rect2i; To : Godot.Vector2i) return Godot.Rect2i;

   --  Returns a copy of this rectangle extended on all sides by the given Amount. A negative Amount shrinks the
   --  rectangle instead. See also Grow_Individual and Grow_Side.
   --
   --    var a = Rect2i(4, 4, 8, 8).grow(4) # a is Rect2i(0, 0, 16, 16)
   --    var b = Rect2i(0, 0, 8, 4).grow(2) # b is Rect2i(-2, -2, 12, 8)
   function Grow (Self : Godot.Rect2i; Amount : Long_Long_Integer) return Godot.Rect2i;

   --  Returns a copy of this rectangle with its Side extended by the given Amount (see Side constants). A
   --  negative Amount shrinks the rectangle, instead. See also Grow and Grow_Individual.
   function Grow_Side
     (Self   : Godot.Rect2i;
      Side   : Long_Long_Integer;
      Amount : Long_Long_Integer) return Godot.Rect2i;

   --  Returns a copy of this rectangle with its Left, Top, Right, and Bottom sides extended by the given
   --  amounts. Negative values shrink the sides, instead. See also Grow and Grow_Side.
   function Grow_Individual
     (Self   : Godot.Rect2i;
      Left   : Long_Long_Integer;
      Top    : Long_Long_Integer;
      Right  : Long_Long_Integer;
      Bottom : Long_Long_Integer) return Godot.Rect2i;

   --  Returns a Rect2i equivalent to this rectangle, with its width and height modified to be non-negative
   --  values, and with its position being the top-left corner of the rectangle.
   --
   --    var rect = Rect2i(25, 25, -100, -50)
   --    var absolute = rect.abs() # absolute is Rect2i(-75, -25, 100, 50)
   --
   --  Note: It's recommended to use this method when size is negative, as most other methods in Godot assume
   --  that the position is the top-left corner, and the end is the bottom-right corner.
   function Abs_Value (Self : Godot.Rect2i) return Godot.Rect2i;

   -------------
   -- Vector3 --
   -------------

   --  Constructs a new Vector3 from Vector3i.
   --
   --  Computed in Ada: needs no engine.
   function To_Vector3 (From : Godot.Vector3i) return Godot.Vector3;

   --  Returns the axis of the vector's lowest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_Z.
   --
   --  Computed in Ada: needs no engine.
   function Min_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer;

   --  Returns the axis of the vector's highest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_X.
   --
   --  Computed in Ada: needs no engine.
   function Max_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer;

   --  Returns the unsigned minimum angle to the given vector, in radians.
   --
   --  Computed in Ada: needs no engine.
   function Angle_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   --  Returns the signed angle to the given vector, in radians. The sign of the angle is positive in a
   --  counter-clockwise direction and negative in a clockwise direction when viewed from the side specified by
   --  the Axis.
   --
   --  Computed in Ada: needs no engine.
   function Signed_Angle_To
     (Self : Godot.Vector3;
      To   : Godot.Vector3;
      Axis : Godot.Vector3) return Long_Float;

   --  Returns the normalized vector pointing from this vector to To.
   --  a.direction_to(b) is equivalent to (b - a).normalized(). See also Normalized.
   --
   --  Computed in Ada: needs no engine.
   function Direction_To (Self : Godot.Vector3; To : Godot.Vector3) return Godot.Vector3;

   --  Returns the Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this vector and
   --  To.
   --
   --  Computed in Ada: needs no engine.
   function Distance_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   --  Returns the squared Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this
   --  vector and To.
   --  This method runs faster than Distance_To, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Distance_Squared_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   --  Returns the length (magnitude) of this vector.
   --
   --  Computed in Ada: needs no engine.
   function Length (Self : Godot.Vector3) return Long_Float;

   --  Returns the squared length (squared magnitude) of this vector.
   --  This method runs faster than Length, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Length_Squared (Self : Godot.Vector3) return Long_Float;

   --  Returns the vector with a maximum length by limiting its length to Length. If the vector is non-finite,
   --  the result is undefined.
   --
   --  Computed in Ada: needs no engine.
   function Limit_Length (Self : Godot.Vector3; Length : Long_Float := 1.0) return Godot.Vector3;

   --  Returns the result of scaling the vector to unit length. Equivalent to v / v.length(). Returns (0, 0, 0)
   --  if v.length() == 0. See also Is_Normalized.
   --  Note: This function may return incorrect values if the input vector length is near zero.
   --
   --  Computed in Ada: needs no engine.
   function Normalized (Self : Godot.Vector3) return Godot.Vector3;

   --  Returns true if the vector is normalized, i.e. its length is approximately equal to 1.
   --
   --  Computed in Ada: needs no engine.
   function Is_Normalized (Self : Godot.Vector3) return Boolean;

   --  Returns true if this vector and To are approximately equal, by running @GlobalScope.Is_Equal_Approx on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Vector3; To : Godot.Vector3) return Boolean;

   --  Returns true if this vector's values are approximately zero, by running @GlobalScope.Is_Zero_Approx on
   --  each component.
   --  This method is faster than using Is_Equal_Approx with one value as a zero vector.
   --
   --  Computed in Ada: needs no engine.
   function Is_Zero_Approx (Self : Godot.Vector3) return Boolean;

   --  Returns true if this vector is finite, by calling @GlobalScope.Is_Finite on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Vector3) return Boolean;

   --  Returns the inverse of the vector. This is the same as Vector3(1.0 / v.x, 1.0 / v.y, 1.0 / v.z).
   --
   --  Computed in Ada: needs no engine.
   function Inverse (Self : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector with all components clamped between the components of Min and Max, by running
   --  @GlobalScope.Clamp on each component.
   --
   --  Computed in Ada: needs no engine.
   function Clamp
     (Self : Godot.Vector3;
      Min  : Godot.Vector3;
      Max  : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector with all components clamped between Min and Max, by running @GlobalScope.Clamp on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Clampf
     (Self : Godot.Vector3;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector3;

   --  Returns a new vector with each component snapped to the nearest multiple of the corresponding component in
   --  Step. This can also be used to round the components to an arbitrary number of decimals.
   --
   --  Computed in Ada: needs no engine.
   function Snapped (Self : Godot.Vector3; Step : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector with each component snapped to the nearest multiple of Step. This can also be used to
   --  round the components to an arbitrary number of decimals.
   --
   --  Computed in Ada: needs no engine.
   function Snappedf (Self : Godot.Vector3; Step : Long_Float) return Godot.Vector3;

   --  Returns the result of rotating this vector around a given axis by Angle (in radians). The axis must be a
   --  normalized vector. See also @GlobalScope.Deg_To_Rad.
   --
   --  Computed in Ada: needs no engine.
   function Rotated
     (Self  : Godot.Vector3;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Vector3;

   --  Returns the result of the linear interpolation between this vector and To by amount Weight. Weight is on
   --  the range of 0.0 to 1.0, representing the amount of interpolation.
   --
   --  Computed in Ada: needs no engine.
   function Lerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   --  Returns the result of spherical linear interpolation between this vector and To, by amount Weight. Weight
   --  is on the range of 0.0 to 1.0, representing the amount of interpolation.
   --  This method also handles interpolating the lengths if the input vectors have different lengths. For the
   --  special case of one or both input vectors having zero length, this method behaves like Lerp.
   --
   --  Computed in Ada: needs no engine.
   function Slerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   --  Performs a cubic interpolation between this vector and B using Pre_A and Post_B as handles, and returns
   --  the result at position Weight. Weight is on the range of 0.0 to 1.0, representing the amount of
   --  interpolation.
   function Cubic_Interpolate
     (Self   : Godot.Vector3;
      B      : Godot.Vector3;
      Pre_A  : Godot.Vector3;
      Post_B : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   --  Performs a cubic interpolation between this vector and B using Pre_A and Post_B as handles, and returns
   --  the result at position Weight. Weight is on the range of 0.0 to 1.0, representing the amount of
   --  interpolation.
   --  It can perform smoother interpolation than Cubic_Interpolate by the time values.
   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector3;
      B        : Godot.Vector3;
      Pre_A    : Godot.Vector3;
      Post_B   : Godot.Vector3;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector3;

   --  Returns the point at the given T on the Bezier curve (https://en.wikipedia.org/wiki/B%C3%A9zier_curve)
   --  defined by this vector and the given Control_1, Control_2, and End_Value points.
   function Bezier_Interpolate
     (Self      : Godot.Vector3;
      Control_1 : Godot.Vector3;
      Control_2 : Godot.Vector3;
      End_Value : Godot.Vector3;
      T         : Long_Float) return Godot.Vector3;

   --  Returns the derivative at the given T on the Bezier curve
   --  (https://en.wikipedia.org/wiki/B%C3%A9zier_curve) defined by this vector and the given Control_1,
   --  Control_2, and End_Value points.
   function Bezier_Derivative
     (Self      : Godot.Vector3;
      Control_1 : Godot.Vector3;
      Control_2 : Godot.Vector3;
      End_Value : Godot.Vector3;
      T         : Long_Float) return Godot.Vector3;

   --  Returns a new vector moved toward To by the fixed Delta_Value amount. Will not go past the final value.
   --
   --  Computed in Ada: needs no engine.
   function Move_Toward
     (Self        : Godot.Vector3;
      To          : Godot.Vector3;
      Delta_Value : Long_Float) return Godot.Vector3;

   --  Returns the dot product of this vector and With_Value. This can be used to compare the angle between two
   --  vectors. For example, this can be used to determine whether an enemy is facing the player.
   --  The dot product will be 0 for a right angle (90 degrees), greater than 0 for angles narrower than 90
   --  degrees and lower than 0 for angles wider than 90 degrees.
   --  When using unit (normalized) vectors, the result will always be between -1.0 (180 degree angle) when the
   --  vectors are facing opposite directions, and 1.0 (0 degree angle) when the vectors are aligned.
   --  Note: a.dot(b) is equivalent to b.dot(a).
   --
   --  Computed in Ada: needs no engine.
   function Dot (Self : Godot.Vector3; With_Value : Godot.Vector3) return Long_Float;

   --  Returns the cross product of this vector and With_Value.
   --  This returns a vector perpendicular to both this and With_Value, which would be the normal vector of the
   --  plane defined by the two vectors. As there are two such vectors, in opposite directions, this method
   --  returns the vector defined by a right-handed coordinate system. If the two vectors are parallel this
   --  returns an empty vector, making it useful for testing if two vectors are parallel.
   --
   --  Computed in Ada: needs no engine.
   function Cross (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   --  Returns the outer product with With_Value.
   --
   --  Computed in Ada: needs no engine.
   function Outer (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Basis;

   --  Returns a new vector with all components in absolute values (i.e. positive).
   --
   --  Computed in Ada: needs no engine.
   function Abs_Value (Self : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector with all components rounded down (towards negative infinity).
   --
   --  Computed in Ada: needs no engine.
   function Floor (Self : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector with all components rounded up (towards positive infinity).
   --
   --  Computed in Ada: needs no engine.
   function Ceil (Self : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector with all components rounded to the nearest integer, with halfway cases rounded away
   --  from zero.
   --
   --  Computed in Ada: needs no engine.
   function Round (Self : Godot.Vector3) return Godot.Vector3;

   --  Returns a vector composed of the @GlobalScope.Fposmod of this vector's components and Mod_Value.
   --
   --  Computed in Ada: needs no engine.
   function Posmod (Self : Godot.Vector3; Mod_Value : Long_Float) return Godot.Vector3;

   --  Returns a vector composed of the @GlobalScope.Fposmod of this vector's components and Modv's components.
   --
   --  Computed in Ada: needs no engine.
   function Posmodv (Self : Godot.Vector3; Modv : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector resulting from projecting this vector onto the given vector B. The resulting new
   --  vector is parallel to B. See also Slide.
   --  Note: If the vector B is a zero vector, the components of the resulting new vector will be @GDScript.NAN.
   --
   --  Computed in Ada: needs no engine.
   function Project (Self : Godot.Vector3; B : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector resulting from sliding this vector along a plane with normal N. The resulting new
   --  vector is perpendicular to N, and is equivalent to this vector minus its projection on N. See also
   --  Project.
   --  Note: The vector N must be normalized. See also Normalized.
   --
   --  Computed in Ada: needs no engine.
   function Slide (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   --  Returns the vector "bounced off" from a plane defined by the given normal N.
   --  Note: Bounce performs the operation that most engines and frameworks call [code
   --  skip-lint]reflect()[/code].
   --
   --  Computed in Ada: needs no engine.
   function Bounce (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   --  Returns the result of reflecting the vector through a plane defined by the given normal vector N.
   --  Note: Reflect differs from what other engines and frameworks call [code skip-lint]reflect()[/code]. In
   --  other engines, [code skip-lint]reflect()[/code] returns the result of the vector reflected by the given
   --  plane. The reflection thus passes through the given normal. While in Godot the reflection passes through
   --  the plane and can be thought of as bouncing off the normal. See also Bounce which does what most engines
   --  call [code skip-lint]reflect()[/code].
   --
   --  Computed in Ada: needs no engine.
   function Reflect (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   --  Returns a new vector with each component set to 1.0 if it's positive, -1.0 if it's negative, and 0.0 if
   --  it's zero. The result is identical to calling @GlobalScope.Sign on each component.
   --
   --  Computed in Ada: needs no engine.
   function Sign (Self : Godot.Vector3) return Godot.Vector3;

   --  Returns the octahedral-encoded (oct32) form of this Vector3 as a Vector2. Since a Vector2 occupies 1/3
   --  less memory compared to Vector3, this form of compression can be used to pass greater amounts of
   --  Normalized Vector3s without increasing storage or memory requirements. See also Octahedron_Decode.
   --  Note: Octahedron_Encode can only be used for Normalized vectors. Octahedron_Encode does not check whether
   --  this Vector3 is normalized, and will return a value that does not decompress to the original value if the
   --  Vector3 is not normalized.
   --  Note: Octahedral compression is lossy, although visual differences are rarely perceptible in real world
   --  scenarios.
   function Octahedron_Encode (Self : Godot.Vector3) return Godot.Vector2;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector3(minf(x, with.x), minf(y,
   --  with.y), minf(z, with.z)).
   --
   --  Computed in Ada: needs no engine.
   function Min (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector3(minf(x, with), minf(y,
   --  with), minf(z, with)).
   --
   --  Computed in Ada: needs no engine.
   function Minf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector3(maxf(x, with.x), maxf(y,
   --  with.y), maxf(z, with.z)).
   --
   --  Computed in Ada: needs no engine.
   function Max (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector3(maxf(x, with), maxf(y,
   --  with), maxf(z, with)).
   --
   --  Computed in Ada: needs no engine.
   function Maxf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3;

   --  Returns the Vector3 from an octahedral-compressed form created using Octahedron_Encode (stored as a
   --  Vector2).
   function Octahedron_Decode (Uv : Godot.Vector2) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "<" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   --  Computed in Ada: needs no engine.
   function "<=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3; Right : Godot.Quaternion) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3; Right : Godot.Basis) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3; Right : Godot.Transform3D) return Godot.Vector3;

   --------------
   -- Vector3i --
   --------------

   --  Constructs a new Vector3i from the given Vector3 by truncating components' fractional parts (rounding
   --  towards zero). For a different behavior consider passing the result of Vector3.Ceil, Vector3.Floor or
   --  Vector3.Round to this constructor instead.
   --
   --  Computed in Ada: needs no engine.
   function To_Vector3i (From : Godot.Vector3) return Godot.Vector3i;

   --  Returns the axis of the vector's lowest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_Z.
   --
   --  Computed in Ada: needs no engine.
   function Min_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer;

   --  Returns the axis of the vector's highest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_X.
   --
   --  Computed in Ada: needs no engine.
   function Max_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer;

   --  Returns the Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this vector and
   --  To.
   --
   --  Computed in Ada: needs no engine.
   function Distance_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Float;

   --  Returns the squared Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this
   --  vector and To.
   --  This method runs faster than Distance_To, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Distance_Squared_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Long_Integer;

   --  Returns the length (magnitude) of this vector.
   --
   --  Computed in Ada: needs no engine.
   function Length (Self : Godot.Vector3i) return Long_Float;

   --  Returns the squared length (squared magnitude) of this vector.
   --  This method runs faster than Length, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Length_Squared (Self : Godot.Vector3i) return Long_Long_Integer;

   --  Returns a new vector with each component set to 1 if it's positive, -1 if it's negative, and 0 if it's
   --  zero. The result is identical to calling @GlobalScope.Sign on each component.
   --
   --  Computed in Ada: needs no engine.
   function Sign (Self : Godot.Vector3i) return Godot.Vector3i;

   --  Returns a new vector with all components in absolute values (i.e. positive).
   --
   --  Computed in Ada: needs no engine.
   function Abs_Value (Self : Godot.Vector3i) return Godot.Vector3i;

   --  Returns a new vector with all components clamped between the components of Min and Max, by running
   --  @GlobalScope.Clamp on each component.
   --
   --  Computed in Ada: needs no engine.
   function Clamp
     (Self : Godot.Vector3i;
      Min  : Godot.Vector3i;
      Max  : Godot.Vector3i) return Godot.Vector3i;

   --  Returns a new vector with all components clamped between Min and Max, by running @GlobalScope.Clamp on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Clampi
     (Self : Godot.Vector3i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector3i;

   --  Returns a new vector with each component snapped to the closest multiple of the corresponding component in
   --  Step.
   --
   --  Computed in Ada: needs no engine.
   function Snapped (Self : Godot.Vector3i; Step : Godot.Vector3i) return Godot.Vector3i;

   --  Returns a new vector with each component snapped to the closest multiple of Step.
   --
   --  Computed in Ada: needs no engine.
   function Snappedi (Self : Godot.Vector3i; Step : Long_Long_Integer) return Godot.Vector3i;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector3i(mini(x, with.x), mini(y,
   --  with.y), mini(z, with.z)).
   --
   --  Computed in Ada: needs no engine.
   function Min (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector3i(mini(x, with), mini(y,
   --  with), mini(z, with)).
   --
   --  Computed in Ada: needs no engine.
   function Mini (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector3i(maxi(x, with.x), maxi(y,
   --  with.y), maxi(z, with.z)).
   --
   --  Computed in Ada: needs no engine.
   function Max (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector3i(maxi(x, with), maxi(y,
   --  with), maxi(z, with)).
   --
   --  Computed in Ada: needs no engine.
   function Maxi (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector3i) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector3i) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "rem" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "<" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   --  Computed in Ada: needs no engine.
   function "<=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "rem" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   -----------------
   -- Transform2D --
   -----------------

   --  Constructs a Transform2D from a given angle (in radians) and position.
   --
   --  Computed in Ada: needs no engine.
   function To_Transform2D (Rotation : Long_Float; Position : Godot.Vector2) return Godot.Transform2D;

   --  Constructs a Transform2D from a given angle (in radians), scale, skew (in radians), and position.
   function To_Transform2D
     (Rotation : Long_Float;
      Scale    : Godot.Vector2;
      Skew     : Long_Float;
      Position : Godot.Vector2) return Godot.Transform2D;

   --  Returns the inverted version of this transform (https://en.wikipedia.org/wiki/Invertible_matrix).
   --  Note: For this method to return correctly, the transform's basis needs to be orthonormal (see
   --  Orthonormalized). That means the basis should only represent a rotation. If it does not, use
   --  Affine_Inverse instead.
   --
   --  Computed in Ada: needs no engine.
   function Inverse (Self : Godot.Transform2D) return Godot.Transform2D;

   --  Returns the inverted version of this transform. Unlike Inverse, this method works with almost any basis,
   --  including non-uniform ones, but is slower.
   --  Note: For this method to return correctly, the transform's basis needs to have a determinant that is not
   --  exactly 0.0 (see Determinant).
   --
   --  Computed in Ada: needs no engine.
   function Affine_Inverse (Self : Godot.Transform2D) return Godot.Transform2D;

   --  Returns this transform's rotation (in radians). This is equivalent to x's angle (see Vector2.Angle).
   --
   --  Computed in Ada: needs no engine.
   function Get_Rotation (Self : Godot.Transform2D) return Long_Float;

   --  Returns this transform's translation. Equivalent to origin.
   --
   --  Computed in Ada: needs no engine.
   function Get_Origin (Self : Godot.Transform2D) return Godot.Vector2;

   --  Returns the length of both x and y, as a Vector2. If this transform's basis is not skewed, this value is
   --  the scaling factor. It is not affected by rotation.
   --
   --    var my_transform = Transform2D(
   --        Vector2(2, 0),
   --        Vector2(0, 4),
   --        Vector2(0, 0)
   --    )
   --    # Rotating the Transform2D in any way preserves its scale.
   --    my_transform = my_transform.rotated(TAU / 2)
   --
   --    print(my_transform.get_scale()) # Prints (2.0, 4.0)
   --
   --  Note: If the value returned by Determinant is negative, the scale is also negative.
   --
   --  Computed in Ada: needs no engine.
   function Get_Scale (Self : Godot.Transform2D) return Godot.Vector2;

   --  Returns this transform's skew (in radians).
   --
   --  Computed in Ada: needs no engine.
   function Get_Skew (Self : Godot.Transform2D) return Long_Float;

   --  Returns a copy of this transform with its basis orthonormalized. An orthonormal basis is both orthogonal
   --  (the axes are perpendicular to each other) and normalized (the axes have a length of 1.0), which also
   --  means it can only represent a rotation.
   --
   --  Computed in Ada: needs no engine.
   function Orthonormalized (Self : Godot.Transform2D) return Godot.Transform2D;

   --  Returns a copy of this transform rotated by the given Angle (in radians).
   --  If Angle is positive, the transform is rotated clockwise.
   --  This method is an optimized version of multiplying the given transform X with a corresponding rotation
   --  transform R from the left, i.e., R * X.
   --  This can be seen as transforming with respect to the global/parent frame.
   --
   --  Computed in Ada: needs no engine.
   function Rotated (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D;

   --  Returns a copy of the transform rotated by the given Angle (in radians).
   --  This method is an optimized version of multiplying the given transform X with a corresponding rotation
   --  transform R from the right, i.e., X * R.
   --  This can be seen as transforming with respect to the local frame.
   --
   --  Computed in Ada: needs no engine.
   function Rotated_Local (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D;

   --  Returns a copy of the transform scaled by the given Scale factor.
   --  This method is an optimized version of multiplying the given transform X with a corresponding scaling
   --  transform S from the left, i.e., S * X.
   --  This can be seen as transforming with respect to the global/parent frame.
   --
   --  Computed in Ada: needs no engine.
   function Scaled (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D;

   --  Returns a copy of the transform scaled by the given Scale factor.
   --  This method is an optimized version of multiplying the given transform X with a corresponding scaling
   --  transform S from the right, i.e., X * S.
   --  This can be seen as transforming with respect to the local frame.
   --
   --  Computed in Ada: needs no engine.
   function Scaled_Local (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D;

   --  Returns a copy of the transform translated by the given Offset.
   --  This method is an optimized version of multiplying the given transform X with a corresponding translation
   --  transform T from the left, i.e., T * X.
   --  This can be seen as transforming with respect to the global/parent frame.
   --
   --  Computed in Ada: needs no engine.
   function Translated (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D;

   --  Returns a copy of the transform translated by the given Offset.
   --  This method is an optimized version of multiplying the given transform X with a corresponding translation
   --  transform T from the right, i.e., X * T.
   --  This can be seen as transforming with respect to the local frame.
   --
   --  Computed in Ada: needs no engine.
   function Translated_Local (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D;

   --  Returns the determinant (https://en.wikipedia.org/wiki/Determinant) of this transform basis's matrix. For
   --  advanced math, this number can be used to determine a few attributes:
   --  - If the determinant is exactly 0.0, the basis is not invertible (see Inverse).
   --  - If the determinant is a negative number, the basis represents a negative scale.
   --  Note: If the basis's scale is the same for every axis, its determinant is always that scale by the power
   --  of 2.
   --
   --  Computed in Ada: needs no engine.
   function Determinant (Self : Godot.Transform2D) return Long_Float;

   --  Returns a copy of the V vector, transformed (multiplied) by the transform basis's matrix. Unlike the
   --  multiplication operator (*), this method ignores the origin.
   --
   --  Computed in Ada: needs no engine.
   function Basis_Xform (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2;

   --  Returns a copy of the V vector, transformed (multiplied) by the inverse transform basis's matrix (see
   --  Inverse). This method ignores the origin.
   --  Note: This method assumes that this transform's basis is orthonormal (see Orthonormalized). If the basis
   --  is not orthonormal, transform.affine_inverse().basis_xform(vector) should be used instead (see
   --  Affine_Inverse).
   --
   --  Computed in Ada: needs no engine.
   function Basis_Xform_Inv (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2;

   --  Returns the result of the linear interpolation between this transform and Xform by the given Weight.
   --  The Weight should be between 0.0 and 1.0 (inclusive). Values outside this range are allowed and can be
   --  used to perform extrapolation instead.
   function Interpolate_With
     (Self   : Godot.Transform2D;
      Xform  : Godot.Transform2D;
      Weight : Long_Float) return Godot.Transform2D;

   --  Returns true if this transform's basis is conformal. A conformal basis is both orthogonal (the axes are
   --  perpendicular to each other) and uniform (the axes share the same length). This method can be especially
   --  useful during physics calculations.
   --
   --  Computed in Ada: needs no engine.
   function Is_Conformal (Self : Godot.Transform2D) return Boolean;

   --  Returns true if this transform and Xform are approximately equal, by running @GlobalScope.Is_Equal_Approx
   --  on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Transform2D; Xform : Godot.Transform2D) return Boolean;

   --  Returns true if this transform is finite, by calling @GlobalScope.Is_Finite on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Transform2D) return Boolean;

   --  Returns a copy of the transform rotated such that the rotated X-axis points towards the Target position,
   --  in global space.
   function Looking_At
     (Self   : Godot.Transform2D;
      Target : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.Transform2D;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform2D; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Transform2D; Right : Godot.Rect2) return Godot.Rect2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform2D; Right : Godot.Transform2D) return Godot.Transform2D;

   function "*" (Left : Godot.Transform2D; Right : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   -------------
   -- Vector4 --
   -------------

   --  Constructs a new Vector4 from the given Vector4i.
   --
   --  Computed in Ada: needs no engine.
   function To_Vector4 (From : Godot.Vector4i) return Godot.Vector4;

   --  Returns the axis of the vector's lowest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_W.
   --
   --  Computed in Ada: needs no engine.
   function Min_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer;

   --  Returns the axis of the vector's highest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_X.
   --
   --  Computed in Ada: needs no engine.
   function Max_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer;

   --  Returns the length (magnitude) of this vector.
   --
   --  Computed in Ada: needs no engine.
   function Length (Self : Godot.Vector4) return Long_Float;

   --  Returns the squared length (squared magnitude) of this vector.
   --  This method runs faster than Length, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Length_Squared (Self : Godot.Vector4) return Long_Float;

   --  Returns a new vector with all components in absolute values (i.e. positive).
   --
   --  Computed in Ada: needs no engine.
   function Abs_Value (Self : Godot.Vector4) return Godot.Vector4;

   --  Returns a new vector with each component set to 1.0 if it's positive, -1.0 if it's negative, and 0.0 if
   --  it's zero. The result is identical to calling @GlobalScope.Sign on each component.
   --
   --  Computed in Ada: needs no engine.
   function Sign (Self : Godot.Vector4) return Godot.Vector4;

   --  Returns a new vector with all components rounded down (towards negative infinity).
   --
   --  Computed in Ada: needs no engine.
   function Floor (Self : Godot.Vector4) return Godot.Vector4;

   --  Returns a new vector with all components rounded up (towards positive infinity).
   --
   --  Computed in Ada: needs no engine.
   function Ceil (Self : Godot.Vector4) return Godot.Vector4;

   --  Returns a new vector with all components rounded to the nearest integer, with halfway cases rounded away
   --  from zero.
   --
   --  Computed in Ada: needs no engine.
   function Round (Self : Godot.Vector4) return Godot.Vector4;

   --  Returns the result of the linear interpolation between this vector and To by amount Weight. Weight is on
   --  the range of 0.0 to 1.0, representing the amount of interpolation.
   --
   --  Computed in Ada: needs no engine.
   function Lerp
     (Self   : Godot.Vector4;
      To     : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4;

   --  Performs a cubic interpolation between this vector and B using Pre_A and Post_B as handles, and returns
   --  the result at position Weight. Weight is on the range of 0.0 to 1.0, representing the amount of
   --  interpolation.
   function Cubic_Interpolate
     (Self   : Godot.Vector4;
      B      : Godot.Vector4;
      Pre_A  : Godot.Vector4;
      Post_B : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4;

   --  Performs a cubic interpolation between this vector and B using Pre_A and Post_B as handles, and returns
   --  the result at position Weight. Weight is on the range of 0.0 to 1.0, representing the amount of
   --  interpolation.
   --  It can perform smoother interpolation than Cubic_Interpolate by the time values.
   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector4;
      B        : Godot.Vector4;
      Pre_A    : Godot.Vector4;
      Post_B   : Godot.Vector4;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector4;

   --  Returns a vector composed of the @GlobalScope.Fposmod of this vector's components and Mod_Value.
   --
   --  Computed in Ada: needs no engine.
   function Posmod (Self : Godot.Vector4; Mod_Value : Long_Float) return Godot.Vector4;

   --  Returns a vector composed of the @GlobalScope.Fposmod of this vector's components and Modv's components.
   --
   --  Computed in Ada: needs no engine.
   function Posmodv (Self : Godot.Vector4; Modv : Godot.Vector4) return Godot.Vector4;

   --  Returns a new vector with each component snapped to the nearest multiple of the corresponding component in
   --  Step. This can also be used to round the components to an arbitrary number of decimals.
   --
   --  Computed in Ada: needs no engine.
   function Snapped (Self : Godot.Vector4; Step : Godot.Vector4) return Godot.Vector4;

   --  Returns a new vector with each component snapped to the nearest multiple of Step. This can also be used to
   --  round the components to an arbitrary number of decimals.
   --
   --  Computed in Ada: needs no engine.
   function Snappedf (Self : Godot.Vector4; Step : Long_Float) return Godot.Vector4;

   --  Returns a new vector with all components clamped between the components of Min and Max, by running
   --  @GlobalScope.Clamp on each component.
   --
   --  Computed in Ada: needs no engine.
   function Clamp
     (Self : Godot.Vector4;
      Min  : Godot.Vector4;
      Max  : Godot.Vector4) return Godot.Vector4;

   --  Returns a new vector with all components clamped between Min and Max, by running @GlobalScope.Clamp on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Clampf
     (Self : Godot.Vector4;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector4;

   --  Returns the result of scaling the vector to unit length. Equivalent to v / v.length(). Returns (0, 0, 0,
   --  0) if v.length() == 0. See also Is_Normalized.
   --  Note: This function may return incorrect values if the input vector length is near zero.
   --
   --  Computed in Ada: needs no engine.
   function Normalized (Self : Godot.Vector4) return Godot.Vector4;

   --  Returns true if the vector is normalized, i.e. its length is approximately equal to 1.
   --
   --  Computed in Ada: needs no engine.
   function Is_Normalized (Self : Godot.Vector4) return Boolean;

   --  Returns the normalized vector pointing from this vector to To.
   --  a.direction_to(b) is equivalent to (b - a).normalized(). See also Normalized.
   --
   --  Computed in Ada: needs no engine.
   function Direction_To (Self : Godot.Vector4; To : Godot.Vector4) return Godot.Vector4;

   --  Returns the Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this vector and
   --  To.
   --
   --  Computed in Ada: needs no engine.
   function Distance_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float;

   --  Returns the squared Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this
   --  vector and To.
   --  This method runs faster than Distance_To, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Distance_Squared_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float;

   --  Returns the dot product of this vector and With_Value.
   --
   --  Computed in Ada: needs no engine.
   function Dot (Self : Godot.Vector4; With_Value : Godot.Vector4) return Long_Float;

   --  Returns the inverse of the vector. This is the same as Vector4(1.0 / v.x, 1.0 / v.y, 1.0 / v.z, 1.0 /
   --  v.w).
   --
   --  Computed in Ada: needs no engine.
   function Inverse (Self : Godot.Vector4) return Godot.Vector4;

   --  Returns true if this vector and To are approximately equal, by running @GlobalScope.Is_Equal_Approx on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Vector4; To : Godot.Vector4) return Boolean;

   --  Returns true if this vector's values are approximately zero, by running @GlobalScope.Is_Zero_Approx on
   --  each component.
   --  This method is faster than using Is_Equal_Approx with one value as a zero vector.
   --
   --  Computed in Ada: needs no engine.
   function Is_Zero_Approx (Self : Godot.Vector4) return Boolean;

   --  Returns true if this vector is finite, by calling @GlobalScope.Is_Finite on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Vector4) return Boolean;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector4(minf(x, with.x), minf(y,
   --  with.y), minf(z, with.z), minf(w, with.w)).
   --
   --  Computed in Ada: needs no engine.
   function Min (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector4(minf(x, with), minf(y,
   --  with), minf(z, with), minf(w, with)).
   --
   --  Computed in Ada: needs no engine.
   function Minf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector4(maxf(x, with.x), maxf(y,
   --  with.y), maxf(z, with.z), maxf(w, with.w)).
   --
   --  Computed in Ada: needs no engine.
   function Max (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector4(maxf(x, with), maxf(y,
   --  with), maxf(z, with), maxf(w, with)).
   --
   --  Computed in Ada: needs no engine.
   function Maxf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector4) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector4) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "<" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   --  Computed in Ada: needs no engine.
   function "<=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Godot.Projection) return Godot.Vector4;

   --------------
   -- Vector4i --
   --------------

   --  Constructs a new Vector4i from the given Vector4 by truncating components' fractional parts (rounding
   --  towards zero). For a different behavior consider passing the result of Vector4.Ceil, Vector4.Floor or
   --  Vector4.Round to this constructor instead.
   --
   --  Computed in Ada: needs no engine.
   function To_Vector4i (From : Godot.Vector4) return Godot.Vector4i;

   --  Returns the axis of the vector's lowest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_W.
   --
   --  Computed in Ada: needs no engine.
   function Min_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer;

   --  Returns the axis of the vector's highest value. See AXIS_* constants. If all components are equal, this
   --  method returns AXIS_X.
   --
   --  Computed in Ada: needs no engine.
   function Max_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer;

   --  Returns the length (magnitude) of this vector.
   --
   --  Computed in Ada: needs no engine.
   function Length (Self : Godot.Vector4i) return Long_Float;

   --  Returns the squared length (squared magnitude) of this vector.
   --  This method runs faster than Length, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Length_Squared (Self : Godot.Vector4i) return Long_Long_Integer;

   --  Returns a new vector with each component set to 1 if it's positive, -1 if it's negative, and 0 if it's
   --  zero. The result is identical to calling @GlobalScope.Sign on each component.
   --
   --  Computed in Ada: needs no engine.
   function Sign (Self : Godot.Vector4i) return Godot.Vector4i;

   --  Returns a new vector with all components in absolute values (i.e. positive).
   --
   --  Computed in Ada: needs no engine.
   function Abs_Value (Self : Godot.Vector4i) return Godot.Vector4i;

   --  Returns a new vector with all components clamped between the components of Min and Max, by running
   --  @GlobalScope.Clamp on each component.
   --
   --  Computed in Ada: needs no engine.
   function Clamp
     (Self : Godot.Vector4i;
      Min  : Godot.Vector4i;
      Max  : Godot.Vector4i) return Godot.Vector4i;

   --  Returns a new vector with all components clamped between Min and Max, by running @GlobalScope.Clamp on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Clampi
     (Self : Godot.Vector4i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector4i;

   --  Returns a new vector with each component snapped to the closest multiple of the corresponding component in
   --  Step.
   --
   --  Computed in Ada: needs no engine.
   function Snapped (Self : Godot.Vector4i; Step : Godot.Vector4i) return Godot.Vector4i;

   --  Returns a new vector with each component snapped to the closest multiple of Step.
   --
   --  Computed in Ada: needs no engine.
   function Snappedi (Self : Godot.Vector4i; Step : Long_Long_Integer) return Godot.Vector4i;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector4i(mini(x, with.x), mini(y,
   --  with.y), mini(z, with.z), mini(w, with.w)).
   --
   --  Computed in Ada: needs no engine.
   function Min (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i;

   --  Returns the component-wise minimum of this and With_Value, equivalent to Vector4i(mini(x, with), mini(y,
   --  with), mini(z, with), mini(w, with)).
   --
   --  Computed in Ada: needs no engine.
   function Mini (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector4i(maxi(x, with.x), maxi(y,
   --  with.y), maxi(z, with.z), maxi(w, with.w)).
   --
   --  Computed in Ada: needs no engine.
   function Max (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i;

   --  Returns the component-wise maximum of this and With_Value, equivalent to Vector4i(maxi(x, with), maxi(y,
   --  with), maxi(z, with), maxi(w, with)).
   --
   --  Computed in Ada: needs no engine.
   function Maxi (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i;

   --  Returns the Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this vector and
   --  To.
   --
   --  Computed in Ada: needs no engine.
   function Distance_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Float;

   --  Returns the squared Euclidean distance (https://en.wikipedia.org/wiki/Euclidean_distance) between this
   --  vector and To.
   --  This method runs faster than Distance_To, so prefer it if you need to compare vectors or need the squared
   --  distance for some formula.
   --
   --  Computed in Ada: needs no engine.
   function Distance_Squared_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Long_Integer;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector4i) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector4i) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "rem" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "<" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   --  Computed in Ada: needs no engine.
   function "<=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   --  Computed in Ada: needs no engine.
   function ">=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "rem" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   -----------
   -- Plane --
   -----------

   --  Creates a plane from the normal vector. The plane will intersect the origin.
   --  The Normal of the plane must be a unit vector.
   --
   --  Computed in Ada: needs no engine.
   function To_Plane (Normal : Godot.Vector3) return Godot.Plane;

   --  Creates a plane from the normal vector and a point on the plane.
   --  The Normal of the plane must be a unit vector.
   --
   --  Computed in Ada: needs no engine.
   function To_Plane (Normal : Godot.Vector3; Point : Godot.Vector3) return Godot.Plane;

   --  Creates a plane from the three points, given in clockwise order.
   --
   --  Computed in Ada: needs no engine.
   function To_Plane
     (Point_1 : Godot.Vector3;
      Point_2 : Godot.Vector3;
      Point_3 : Godot.Vector3) return Godot.Plane;

   --  Creates a plane from the four parameters. The three components of the resulting plane's normal are A, B
   --  and C, and the plane has a distance of D from the origin.
   --
   --  Computed in Ada: needs no engine.
   function To_Plane
     (A : Long_Float;
      B : Long_Float;
      C : Long_Float;
      D : Long_Float) return Godot.Plane;

   --  Returns a copy of the plane, with normalized normal (so it's a unit vector). Returns Plane(0, 0, 0, 0) if
   --  normal can't be normalized (it has zero length).
   --
   --  Computed in Ada: needs no engine.
   function Normalized (Self : Godot.Plane) return Godot.Plane;

   --  Returns the center of the plane.
   --
   --  Computed in Ada: needs no engine.
   function Get_Center (Self : Godot.Plane) return Godot.Vector3;

   --  Returns true if this plane and To_Plane are approximately equal, by running @GlobalScope.Is_Equal_Approx
   --  on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Plane; To_Plane : Godot.Plane) return Boolean;

   --  Returns true if this plane is finite, by calling @GlobalScope.Is_Finite on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Plane) return Boolean;

   --  Returns true if Point is located above the plane.
   --
   --  Computed in Ada: needs no engine.
   function Is_Point_Over (Self : Godot.Plane; Point : Godot.Vector3) return Boolean;

   --  Returns the shortest distance from the plane to the position Point. If the point is above the plane, the
   --  distance will be positive. If below, the distance will be negative.
   --
   --  Computed in Ada: needs no engine.
   function Distance_To (Self : Godot.Plane; Point : Godot.Vector3) return Long_Float;

   --  Returns true if Point is inside the plane. Comparison uses a custom minimum Tolerance threshold.
   --
   --  Computed in Ada: needs no engine.
   function Has_Point
     (Self      : Godot.Plane;
      Point     : Godot.Vector3;
      Tolerance : Long_Float := 1.0E-5) return Boolean;

   --  Returns the orthogonal projection of Point into a point in the plane.
   --
   --  Computed in Ada: needs no engine.
   function Project (Self : Godot.Plane; Point : Godot.Vector3) return Godot.Vector3;

   --  Returns the intersection point of the three planes B, C and this plane. If no intersection is found, null
   --  is returned.
   function Intersect_3
     (Self : Godot.Plane;
      B    : Godot.Plane;
      C    : Godot.Plane) return Godot.Variant;

   --  Returns the intersection point of a ray consisting of the position From and the direction normal Dir with
   --  this plane. If no intersection is found, null is returned.
   function Intersects_Ray
     (Self : Godot.Plane;
      From : Godot.Vector3;
      Dir  : Godot.Vector3) return Godot.Variant;

   --  Returns the intersection point of a segment from position From to position To with this plane. If no
   --  intersection is found, null is returned.
   function Intersects_Segment
     (Self : Godot.Plane;
      From : Godot.Vector3;
      To   : Godot.Vector3) return Godot.Variant;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Plane) return Godot.Plane;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Plane) return Godot.Plane;

   function "*" (Left : Godot.Plane; Right : Godot.Transform3D) return Godot.Plane;

   ----------------
   -- Quaternion --
   ----------------

   --  Constructs a Quaternion from the given rotation Basis.
   --  This constructor is faster than Basis.Get_Rotation_Quaternion, but the given basis must be orthonormalized
   --  (see Basis.Orthonormalized). Otherwise, the constructor fails and returns IDENTITY.
   --
   --  Computed in Ada: needs no engine.
   function To_Quaternion (From : Godot.Basis) return Godot.Quaternion;

   --  Constructs a Quaternion representing rotation around the Axis by the given Angle, in radians. The axis
   --  must be a normalized vector.
   --
   --  Computed in Ada: needs no engine.
   function To_Quaternion (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Quaternion;

   --  Constructs a Quaternion representing the shortest arc between Arc_From and Arc_To. These can be imagined
   --  as two points intersecting a sphere's surface, with a radius of 1.0.
   function To_Quaternion (Arc_From : Godot.Vector3; Arc_To : Godot.Vector3) return Godot.Quaternion;

   --  Returns this quaternion's length, also called magnitude.
   --
   --  Computed in Ada: needs no engine.
   function Length (Self : Godot.Quaternion) return Long_Float;

   --  Returns this quaternion's length, squared.
   --  Note: This method is faster than Length, so prefer it if you only need to compare quaternion lengths.
   --
   --  Computed in Ada: needs no engine.
   function Length_Squared (Self : Godot.Quaternion) return Long_Float;

   --  Returns a copy of this quaternion, normalized so that its length is 1.0. See also Is_Normalized.
   --
   --  Computed in Ada: needs no engine.
   function Normalized (Self : Godot.Quaternion) return Godot.Quaternion;

   --  Returns true if this quaternion is normalized. See also Normalized.
   --
   --  Computed in Ada: needs no engine.
   function Is_Normalized (Self : Godot.Quaternion) return Boolean;

   --  Returns true if this quaternion and To are approximately equal, by calling @GlobalScope.Is_Equal_Approx on
   --  each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Quaternion; To : Godot.Quaternion) return Boolean;

   --  Returns true if this quaternion is finite, by calling @GlobalScope.Is_Finite on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Quaternion) return Boolean;

   --  Returns the inverse version of this quaternion, inverting the sign of every component except w.
   --
   --  Computed in Ada: needs no engine.
   function Inverse (Self : Godot.Quaternion) return Godot.Quaternion;

   --  Returns the logarithm of this quaternion. Multiplies this quaternion's rotation axis by its rotation
   --  angle, and stores the result in the returned quaternion's vector part (x, y, and z). The returned
   --  quaternion's real part (w) is always 0.0.
   function Log (Self : Godot.Quaternion) return Godot.Quaternion;

   --  Returns the exponential of this quaternion. The rotation axis of the result is the normalized rotation
   --  axis of this quaternion, the angle of the result is the length of the vector part of this quaternion.
   function Exp (Self : Godot.Quaternion) return Godot.Quaternion;

   --  Returns the angle between this quaternion and To. This is the magnitude of the angle you would need to
   --  rotate by to get from one to the other.
   --  Note: The magnitude of the floating-point error for this method is abnormally high, so methods such as
   --  is_zero_approx will not work reliably.
   --
   --  Computed in Ada: needs no engine.
   function Angle_To (Self : Godot.Quaternion; To : Godot.Quaternion) return Long_Float;

   --  Returns the dot product between this quaternion and With_Value.
   --  This is equivalent to (quat.x * with.x) + (quat.y * with.y) + (quat.z * with.z) + (quat.w * with.w).
   --
   --  Computed in Ada: needs no engine.
   function Dot (Self : Godot.Quaternion; With_Value : Godot.Quaternion) return Long_Float;

   --  Performs a spherical-linear interpolation with the To quaternion, given a Weight and returns the result.
   --  Both this quaternion and To must be normalized.
   --
   --  Computed in Ada: needs no engine.
   function Slerp
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion;

   --  Performs a spherical-linear interpolation with the To quaternion, given a Weight and returns the result.
   --  Unlike Slerp, this method does not check if the rotation path is smaller than 90 degrees. Both this
   --  quaternion and To must be normalized.
   function Slerpni
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion;

   --  Performs a spherical cubic interpolation between quaternions Pre_A, this quaternion, B, and Post_B, by the
   --  given amount Weight.
   function Spherical_Cubic_Interpolate
     (Self   : Godot.Quaternion;
      B      : Godot.Quaternion;
      Pre_A  : Godot.Quaternion;
      Post_B : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion;

   --  Performs a spherical cubic interpolation between quaternions Pre_A, this quaternion, B, and Post_B, by the
   --  given amount Weight.
   --  It can perform smoother interpolation than Spherical_Cubic_Interpolate by the time values.
   function Spherical_Cubic_Interpolate_In_Time
     (Self     : Godot.Quaternion;
      B        : Godot.Quaternion;
      Pre_A    : Godot.Quaternion;
      Post_B   : Godot.Quaternion;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Quaternion;

   --  Returns this quaternion's rotation as a Vector3 of Euler angles
   --  (https://en.wikipedia.org/wiki/Euler_angles), in radians.
   --  The order of each consecutive rotation can be changed with Order (see EulerOrder constants). In Godot,
   --  Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used
   --  (EULER_ORDER_YXZ): since we are decomposing, local Z (roll) is calculated first, then local X (pitch), and
   --  lastly local Y (yaw). When using the opposite method From_Euler to compose a rotation, this order is
   --  reversed.
   --
   --  Computed in Ada: needs no engine.
   function Get_Euler (Self : Godot.Quaternion; Order : Long_Long_Integer := 2) return Godot.Vector3;

   --  Constructs a new Quaternion from the given Vector3 of Euler angles
   --  (https://en.wikipedia.org/wiki/Euler_angles), in radians. In Godot, Euler angles always use intrinsic
   --  order. This method always uses the intrinsic YXZ convention (EULER_ORDER_YXZ).
   --
   --  Computed in Ada: needs no engine.
   function From_Euler (Euler : Godot.Vector3) return Godot.Quaternion;

   --  Returns the rotation axis of the rotation represented by this quaternion.
   --
   --  Computed in Ada: needs no engine.
   function Get_Axis (Self : Godot.Quaternion) return Godot.Vector3;

   --  Returns the angle of the rotation represented by this quaternion.
   --  Note: The quaternion must be normalized.
   --
   --  Computed in Ada: needs no engine.
   function Get_Angle (Self : Godot.Quaternion) return Long_Float;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Quaternion) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Quaternion) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Quaternion; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   ----------
   -- AABB --
   ----------

   --  Returns an AABB equivalent to this bounding box, with its width, height, and depth modified to be
   --  non-negative values.
   --
   --    var box = AABB(Vector3(5, 0, 5), Vector3(-20, -10, -5))
   --    var absolute = box.abs()
   --    print(absolute.position) # Prints (-15.0, -10.0, 0.0)
   --    print(absolute.size)     # Prints (20.0, 10.0, 5.0)
   --
   --  Note: It's recommended to use this method when size is negative, as most other methods in Godot assume
   --  that the size's components are greater than 0.
   function Abs_Value (Self : Godot.AABB) return Godot.AABB;

   --  Returns the center point of the bounding box. This is the same as position + (size / 2.0).
   function Get_Center (Self : Godot.AABB) return Godot.Vector3;

   --  Returns the bounding box's volume. This is equivalent to size.x * size.y * size.z. See also Has_Volume.
   function Get_Volume (Self : Godot.AABB) return Long_Float;

   --  Returns true if this bounding box's width, height, and depth are all positive. See also Get_Volume.
   function Has_Volume (Self : Godot.AABB) return Boolean;

   --  Returns true if this bounding box has a surface or a length, that is, at least one component of size is
   --  greater than 0. Otherwise, returns false.
   function Has_Surface (Self : Godot.AABB) return Boolean;

   --  Returns true if the bounding box contains the given Point. By convention, points exactly on the right,
   --  top, and front sides are not included.
   --  Note: This method is not reliable for AABB with a negative size. Use Abs_Value first to get a valid
   --  bounding box.
   function Has_Point (Self : Godot.AABB; Point : Godot.Vector3) return Boolean;

   --  Returns true if this bounding box and Aabb are approximately equal, by calling Vector3.Is_Equal_Approx on
   --  the position and the size.
   function Is_Equal_Approx (Self : Godot.AABB; Aabb_Value : Godot.AABB) return Boolean;

   --  Returns true if this bounding box's values are finite, by calling Vector3.Is_Finite on the position and
   --  the size.
   function Is_Finite (Self : Godot.AABB) return Boolean;

   --  Returns true if this bounding box overlaps with the box With_Value. The edges of both boxes are always
   --  excluded.
   function Intersects (Self : Godot.AABB; With_Value : Godot.AABB) return Boolean;

   --  Returns true if this bounding box completely encloses the With_Value box. The edges of both boxes are
   --  included.
   --
   --    var a = AABB(Vector3(0, 0, 0), Vector3(4, 4, 4))
   --    var b = AABB(Vector3(1, 1, 1), Vector3(3, 3, 3))
   --    var c = AABB(Vector3(2, 2, 2), Vector3(8, 8, 8))
   --
   --    print(a.encloses(a)) # Prints true
   --    print(a.encloses(b)) # Prints true
   --    print(a.encloses(c)) # Prints false
   function Encloses (Self : Godot.AABB; With_Value : Godot.AABB) return Boolean;

   --  Returns true if this bounding box is on both sides of the given Plane.
   function Intersects_Plane (Self : Godot.AABB; Plane_Value : Godot.Plane) return Boolean;

   --  Returns the intersection between this bounding box and With_Value. If the boxes do not intersect, returns
   --  an empty AABB. If the boxes intersect at the edge, returns a flat AABB with no volume (see Has_Surface and
   --  Has_Volume).
   --
   --    var box1 = AABB(Vector3(0, 0, 0), Vector3(5, 2, 8))
   --    var box2 = AABB(Vector3(2, 0, 2), Vector3(8, 4, 4))
   --
   --    var intersection = box1.intersection(box2)
   --    print(intersection.position) # Prints (2.0, 0.0, 2.0)
   --    print(intersection.size)     # Prints (3.0, 2.0, 4.0)
   --
   --  Note: If you only need to know whether two bounding boxes are intersecting, use Intersects, instead.
   function Intersection (Self : Godot.AABB; With_Value : Godot.AABB) return Godot.AABB;

   --  Returns an AABB that encloses both this bounding box and With_Value around the edges. See also Encloses.
   function Merge (Self : Godot.AABB; With_Value : Godot.AABB) return Godot.AABB;

   --  Returns a copy of this bounding box expanded to align the edges with the given To_Point, if necessary.
   --
   --    var box = AABB(Vector3(0, 0, 0), Vector3(5, 2, 5))
   --
   --    box = box.expand(Vector3(10, 0, 0))
   --    print(box.position) # Prints (0.0, 0.0, 0.0)
   --    print(box.size)     # Prints (10.0, 2.0, 5.0)
   --
   --    box = box.expand(Vector3(-5, 0, 5))
   --    print(box.position) # Prints (-5.0, 0.0, 0.0)
   --    print(box.size)     # Prints (15.0, 2.0, 5.0)
   function Expand (Self : Godot.AABB; To_Point : Godot.Vector3) return Godot.AABB;

   --  Returns a copy of this bounding box extended on all sides by the given amount By. A negative amount
   --  shrinks the box instead.
   --
   --    var a = AABB(Vector3(4, 4, 4), Vector3(8, 8, 8)).grow(4)
   --    print(a.position) # Prints (0.0, 0.0, 0.0)
   --    print(a.size)     # Prints (16.0, 16.0, 16.0)
   --
   --    var b = AABB(Vector3(0, 0, 0), Vector3(8, 4, 2)).grow(2)
   --    print(b.position) # Prints (-2.0, -2.0, -2.0)
   --    print(b.size)     # Prints (12.0, 8.0, 6.0)
   function Grow (Self : Godot.AABB; By : Long_Float) return Godot.AABB;

   --  Returns the vertex's position of this bounding box that's the farthest in the given direction. This point
   --  is commonly known as the support point in collision detection algorithms.
   function Get_Support (Self : Godot.AABB; Direction : Godot.Vector3) return Godot.Vector3;

   --  Returns the longest normalized axis of this bounding box's size, as a Vector3 (Vector3.RIGHT, Vector3.UP,
   --  or Vector3.BACK).
   --
   --    var box = AABB(Vector3(0, 0, 0), Vector3(2, 4, 8))
   --
   --    print(box.get_longest_axis())       # Prints (0.0, 0.0, 1.0)
   --    print(box.get_longest_axis_index()) # Prints 2
   --    print(box.get_longest_axis_size())  # Prints 8.0
   --
   --  See also Get_Longest_Axis_Index and Get_Longest_Axis_Size.
   function Get_Longest_Axis (Self : Godot.AABB) return Godot.Vector3;

   --  Returns the index to the longest axis of this bounding box's size (see Vector3.AXIS_X, Vector3.AXIS_Y, and
   --  Vector3.AXIS_Z).
   --  For an example, see Get_Longest_Axis.
   function Get_Longest_Axis_Index (Self : Godot.AABB) return Long_Long_Integer;

   --  Returns the longest dimension of this bounding box's size.
   --  For an example, see Get_Longest_Axis.
   function Get_Longest_Axis_Size (Self : Godot.AABB) return Long_Float;

   --  Returns the shortest normalized axis of this bounding box's size, as a Vector3 (Vector3.RIGHT, Vector3.UP,
   --  or Vector3.BACK).
   --
   --    var box = AABB(Vector3(0, 0, 0), Vector3(2, 4, 8))
   --
   --    print(box.get_shortest_axis())       # Prints (1.0, 0.0, 0.0)
   --    print(box.get_shortest_axis_index()) # Prints 0
   --    print(box.get_shortest_axis_size())  # Prints 2.0
   --
   --  See also Get_Shortest_Axis_Index and Get_Shortest_Axis_Size.
   function Get_Shortest_Axis (Self : Godot.AABB) return Godot.Vector3;

   --  Returns the index to the shortest axis of this bounding box's size (see Vector3.AXIS_X, Vector3.AXIS_Y,
   --  and Vector3.AXIS_Z).
   --  For an example, see Get_Shortest_Axis.
   function Get_Shortest_Axis_Index (Self : Godot.AABB) return Long_Long_Integer;

   --  Returns the shortest dimension of this bounding box's size.
   --  For an example, see Get_Shortest_Axis.
   function Get_Shortest_Axis_Size (Self : Godot.AABB) return Long_Float;

   --  Returns the position of one of the 8 vertices that compose this bounding box. With an Idx of 0 this is the
   --  same as position, and an Idx of 7 is the same as end.
   function Get_Endpoint (Self : Godot.AABB; Idx : Long_Long_Integer) return Godot.Vector3;

   --  Returns the first point where this bounding box and the given segment intersect, as a Vector3. If no
   --  intersection occurs, returns null.
   --  The segment begins at From and ends at To.
   function Intersects_Segment
     (Self : Godot.AABB;
      From : Godot.Vector3;
      To   : Godot.Vector3) return Godot.Variant;

   --  Returns the first point where this bounding box and the given ray intersect, as a Vector3. If no
   --  intersection occurs, returns null.
   --  The ray begin at From, faces Dir and extends towards infinity.
   function Intersects_Ray
     (Self : Godot.AABB;
      From : Godot.Vector3;
      Dir  : Godot.Vector3) return Godot.Variant;

   function "*" (Left : Godot.AABB; Right : Godot.Transform3D) return Godot.AABB;

   -----------
   -- Basis --
   -----------

   --  Constructs a Basis that only represents rotation from the given Quaternion.
   --  Note: Quaternions only store rotation, not scale. Because of this, conversions from Basis to Quaternion
   --  cannot always be reversed.
   --
   --  Computed in Ada: needs no engine.
   function To_Basis (From : Godot.Quaternion) return Godot.Basis;

   --  Constructs a Basis that only represents rotation, rotated around the Axis by the given Angle, in radians.
   --  The axis must be a normalized vector.
   --  Note: This is the same as using Rotated on the IDENTITY basis. With more than one angle consider using
   --  From_Euler, instead.
   --
   --  Computed in Ada: needs no engine.
   function To_Basis (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Basis;

   --  Constructs a Basis from 3 axis vectors. These are the columns of the basis matrix.
   --
   --  Computed in Ada: needs no engine.
   function To_Basis
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3) return Godot.Basis;

   --  Returns the inverse of this basis's matrix (https://en.wikipedia.org/wiki/Invertible_matrix).
   --
   --  Computed in Ada: needs no engine.
   function Inverse (Self : Godot.Basis) return Godot.Basis;

   --  Returns the transposed version of this basis. This turns the basis matrix's columns into rows, and its
   --  rows into columns.
   --
   --    var my_basis = Basis(
   --        Vector3(1, 2, 3),
   --        Vector3(4, 5, 6),
   --        Vector3(7, 8, 9)
   --    )
   --    my_basis = my_basis.transposed()
   --
   --    print(my_basis.x) # Prints (1.0, 4.0, 7.0)
   --    print(my_basis.y) # Prints (2.0, 5.0, 8.0)
   --    print(my_basis.z) # Prints (3.0, 6.0, 9.0)
   --
   --  Computed in Ada: needs no engine.
   function Transposed (Self : Godot.Basis) return Godot.Basis;

   --  Returns the orthonormalized version of this basis. An orthonormal basis is both orthogonal (the axes are
   --  perpendicular to each other) and normalized (the axes have a length of 1.0), which also means it can only
   --  represent a rotation.
   --  It is often useful to call this method to avoid rounding errors on a rotating basis:
   --
   --    # Rotate this Node3D every frame.
   --    func _process(delta):
   --        basis = basis.rotated(Vector3.UP, TAU * delta)
   --        basis = basis.rotated(Vector3.RIGHT, TAU * delta)
   --        basis = basis.orthonormalized()
   --
   --  Computed in Ada: needs no engine.
   function Orthonormalized (Self : Godot.Basis) return Godot.Basis;

   --  Returns the determinant (https://en.wikipedia.org/wiki/Determinant) of this basis's matrix. For advanced
   --  math, this number can be used to determine a few attributes:
   --  - If the determinant is exactly 0.0, the basis is not invertible (see Inverse).
   --  - If the determinant is a negative number, the basis represents a negative scale.
   --  Note: If the basis's scale is the same for every axis, its determinant is always that scale by the power
   --  of 3.
   --
   --  Computed in Ada: needs no engine.
   function Determinant (Self : Godot.Basis) return Long_Float;

   --  Returns a copy of this basis rotated around the given Axis by the given Angle (in radians).
   --  The Axis must be a normalized vector (see Vector3.Normalized). If Angle is positive, the basis is rotated
   --  counter-clockwise around the axis.
   --
   --    var my_basis = Basis.IDENTITY
   --    var angle = TAU / 2
   --
   --    my_basis = my_basis.rotated(Vector3.UP, angle)    # Rotate around the up axis (yaw).
   --    my_basis = my_basis.rotated(Vector3.RIGHT, angle) # Rotate around the right axis (pitch).
   --    my_basis = my_basis.rotated(Vector3.BACK, angle)  # Rotate around the back axis (roll).
   --
   --  Computed in Ada: needs no engine.
   function Rotated
     (Self  : Godot.Basis;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Basis;

   --  Returns this basis with each axis's components scaled by the given Scale's components.
   --  The basis matrix's rows are multiplied by Scale's components. This operation is a global scale (relative
   --  to the parent).
   --
   --    var my_basis = Basis(
   --        Vector3(1, 1, 1),
   --        Vector3(2, 2, 2),
   --        Vector3(3, 3, 3)
   --    )
   --    my_basis = my_basis.scaled(Vector3(0, 2, -2))
   --
   --    print(my_basis.x) # Prints (0.0, 2.0, -2.0)
   --    print(my_basis.y) # Prints (0.0, 4.0, -4.0)
   --    print(my_basis.z) # Prints (0.0, 6.0, -6.0)
   --
   --  Computed in Ada: needs no engine.
   function Scaled (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis;

   --  Returns this basis with each axis scaled by the corresponding component in the given Scale.
   --  The basis matrix's columns are multiplied by Scale's components. This operation is a local scale (relative
   --  to self).
   --
   --    var my_basis = Basis(
   --        Vector3(1, 1, 1),
   --        Vector3(2, 2, 2),
   --        Vector3(3, 3, 3)
   --    )
   --    my_basis = my_basis.scaled_local(Vector3(0, 2, -2))
   --
   --    print(my_basis.x) # Prints (0.0, 0.0, 0.0)
   --    print(my_basis.y) # Prints (4.0, 4.0, 4.0)
   --    print(my_basis.z) # Prints (-6.0, -6.0, -6.0)
   --
   --  Computed in Ada: needs no engine.
   function Scaled_Local (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis;

   --  Returns the length of each axis of this basis, as a Vector3. If the basis is not sheared, this value is
   --  the scaling factor. It is not affected by rotation.
   --
   --    var my_basis = Basis(
   --        Vector3(2, 0, 0),
   --        Vector3(0, 4, 0),
   --        Vector3(0, 0, 8)
   --    )
   --    # Rotating the Basis in any way preserves its scale.
   --    my_basis = my_basis.rotated(Vector3.UP, TAU / 2)
   --    my_basis = my_basis.rotated(Vector3.RIGHT, TAU / 4)
   --
   --    print(my_basis.get_scale()) # Prints (2.0, 4.0, 8.0)
   --
   --  Note: If the value returned by Determinant is negative, the scale is also negative.
   --
   --  Computed in Ada: needs no engine.
   function Get_Scale (Self : Godot.Basis) return Godot.Vector3;

   --  Returns this basis's rotation as a Vector3 of Euler angles (https://en.wikipedia.org/wiki/Euler_angles),
   --  in radians. For the returned value:
   --  - The Vector3.x contains the angle around the x axis (pitch);
   --  - The Vector3.y contains the angle around the y axis (yaw);
   --  - The Vector3.z contains the angle around the z axis (roll).
   --  The order of each consecutive rotation can be changed with Order (see EulerOrder constants). In Godot,
   --  Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used
   --  (EULER_ORDER_YXZ): since we are decomposing, local Z (roll) is calculated first, then local X (pitch), and
   --  lastly local Y (yaw). When using the opposite method From_Euler to compose a rotation, this order is
   --  reversed.
   --  Note: For this method to return correctly, the basis needs to be orthonormal (see Orthonormalized).
   --  Note: Euler angles are much more intuitive but are not suitable for 3D math. Because of this, consider
   --  using the Get_Rotation_Quaternion method instead, which returns a Quaternion.
   --  Note: In the Inspector dock, a basis's rotation is often displayed in Euler angles (in degrees), as is the
   --  case with the Node3D.rotation property.
   --
   --  Computed in Ada: needs no engine.
   function Get_Euler (Self : Godot.Basis; Order : Long_Long_Integer := 2) return Godot.Vector3;

   --  Returns the transposed dot product between With_Value and the x axis (see Transposed).
   --  This is equivalent to basis.x.dot(vector).
   --
   --  Computed in Ada: needs no engine.
   function Tdotx (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   --  Returns the transposed dot product between With_Value and the y axis (see Transposed).
   --  This is equivalent to basis.y.dot(vector).
   --
   --  Computed in Ada: needs no engine.
   function Tdoty (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   --  Returns the transposed dot product between With_Value and the z axis (see Transposed).
   --  This is equivalent to basis.z.dot(vector).
   --
   --  Computed in Ada: needs no engine.
   function Tdotz (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   --  Performs a spherical-linear interpolation with the To basis, given a Weight. Both this basis and To should
   --  represent a rotation.
   --  Example: Smoothly rotate a Node3D to the target basis over time, with a Tween:
   --
   --    var start_basis = Basis.IDENTITY
   --    var target_basis = Basis.IDENTITY.rotated(Vector3.UP, TAU / 2)
   --
   --    func _ready():
   --        create_tween().tween_method(interpolate, 0.0, 1.0, 5.0).set_trans(Tween.TRANS_EXPO)
   --
   --    func interpolate(weight):
   --        basis = start_basis.slerp(target_basis, weight)
   --
   --  Computed in Ada: needs no engine.
   function Slerp
     (Self   : Godot.Basis;
      To     : Godot.Basis;
      Weight : Long_Float) return Godot.Basis;

   --  Returns true if this basis is conformal. A conformal basis is both orthogonal (the axes are perpendicular
   --  to each other) and uniform (the axes share the same length). This method can be especially useful during
   --  physics calculations.
   --
   --  Computed in Ada: needs no engine.
   function Is_Conformal (Self : Godot.Basis) return Boolean;

   --  Returns true if this basis and B are approximately equal, by calling @GlobalScope.Is_Equal_Approx on all
   --  vector components.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Basis; B : Godot.Basis) return Boolean;

   --  Returns true if this basis is finite, by calling @GlobalScope.Is_Finite on all vector components.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Basis) return Boolean;

   --  Returns true if this basis is orthonormal. An orthonormal basis is both orthogonal (the axes are
   --  perpendicular to each other) and normalized (the length of every axis is 1.0). This method can be
   --  especially useful during physics calculations.
   --
   --  Computed in Ada: needs no engine.
   function Is_Orthonormal (Self : Godot.Basis) return Boolean;

   --  Returns this basis's rotation as a Quaternion.
   --  Note: Quaternions are much more suitable for 3D math but are less intuitive. For user interfaces, consider
   --  using the Get_Euler method, which returns Euler angles.
   --
   --  Computed in Ada: needs no engine.
   function Get_Rotation_Quaternion (Self : Godot.Basis) return Godot.Quaternion;

   --  Creates a new Basis with a rotation such that the forward axis (-Z) points towards the Target position.
   --  By default, the -Z axis (camera forward) is treated as forward (implies +X is right). If Use_Model_Front
   --  is true, the +Z axis (asset front) is treated as forward (implies +X is left) and points toward the Target
   --  position.
   --  The up axis (+Y) points as close to the Up vector as possible while staying perpendicular to the forward
   --  axis. The returned basis is orthonormalized (see Orthonormalized).
   --  The Target and the Up cannot be Vector3.ZERO, and shouldn't be colinear to avoid unintended rotation
   --  around local Z axis.
   --
   --  Computed in Ada: needs no engine.
   function Looking_At
     (Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Basis;

   --  Constructs a new Basis that only represents scale, with no rotation or shear, from the given Scale vector.
   --
   --    var my_basis = Basis.from_scale(Vector3(2, 4, 8))
   --
   --    print(my_basis.x) # Prints (2.0, 0.0, 0.0)
   --    print(my_basis.y) # Prints (0.0, 4.0, 0.0)
   --    print(my_basis.z) # Prints (0.0, 0.0, 8.0)
   --
   --  Note: In linear algebra, the matrix of this basis is also known as a diagonal matrix
   --  (https://en.wikipedia.org/wiki/Diagonal_matrix).
   --
   --  Computed in Ada: needs no engine.
   function From_Scale (Scale : Godot.Vector3) return Godot.Basis;

   --  Constructs a new Basis that only represents rotation from the given Vector3 of Euler angles
   --  (https://en.wikipedia.org/wiki/Euler_angles), in radians.
   --  - The Vector3.x should contain the angle around the x axis (pitch);
   --  - The Vector3.y should contain the angle around the y axis (yaw);
   --  - The Vector3.z should contain the angle around the z axis (roll).
   --
   --    # Creates a Basis whose z axis points down.
   --    var my_basis = Basis.from_euler(Vector3(TAU / 4, 0, 0))
   --
   --    print(my_basis.z) # Prints (0.0, -1.0, 0.0)
   --
   --  The order of each consecutive rotation can be changed with Order (see EulerOrder constants). In Godot,
   --  Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used
   --  (EULER_ORDER_YXZ): the basis rotates first around the local Y axis (yaw), then local X (pitch), and lastly
   --  local Z (roll). When using the opposite method Get_Euler to decompose a rotation, this order is reversed.
   --
   --  Computed in Ada: needs no engine.
   function From_Euler (Euler : Godot.Vector3; Order : Long_Long_Integer := 2) return Godot.Basis;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Basis; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Basis; Right : Godot.Basis) return Godot.Basis;

   -----------------
   -- Transform3D --
   -----------------

   --  Constructs a Transform3D from four Vector3 values (also called matrix columns).
   --  The first three arguments are the basis's axes (Basis.x, Basis.y, and Basis.z).
   --
   --  Computed in Ada: needs no engine.
   function To_Transform3D
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3;
      Origin : Godot.Vector3) return Godot.Transform3D;

   --  Constructs a Transform3D from a Projection. Because Transform3D is a 3x4 matrix and Projection is a 4x4
   --  matrix, this operation trims the last row of the projection matrix (from.x.w, from.y.w, from.z.w, and
   --  from.w.w are not included in the new transform).
   function To_Transform3D (From : Godot.Projection) return Godot.Transform3D;

   --  Returns the inverted version of this transform (https://en.wikipedia.org/wiki/Invertible_matrix). See also
   --  Basis.Inverse.
   --  Note: For this method to return correctly, the transform's basis needs to be orthonormal (see
   --  Orthonormalized). That means the basis should only represent a rotation. If it does not, use
   --  Affine_Inverse instead.
   --
   --  Computed in Ada: needs no engine.
   function Inverse (Self : Godot.Transform3D) return Godot.Transform3D;

   --  Returns the inverted version of this transform. Unlike Inverse, this method works with almost any basis,
   --  including non-uniform ones, but is slower. See also Basis.Inverse.
   --  Note: For this method to return correctly, the transform's basis needs to have a determinant that is not
   --  exactly 0.0 (see Basis.Determinant).
   --
   --  Computed in Ada: needs no engine.
   function Affine_Inverse (Self : Godot.Transform3D) return Godot.Transform3D;

   --  Returns a copy of this transform with its basis orthonormalized. An orthonormal basis is both orthogonal
   --  (the axes are perpendicular to each other) and normalized (the axes have a length of 1.0), which also
   --  means it can only represent a rotation. See also Basis.Orthonormalized.
   --
   --  Computed in Ada: needs no engine.
   function Orthonormalized (Self : Godot.Transform3D) return Godot.Transform3D;

   --  Returns a copy of this transform rotated around the given Axis by the given Angle (in radians).
   --  The Axis must be a normalized vector (see Vector3.Normalized). If Angle is positive, the basis is rotated
   --  counter-clockwise around the axis.
   --  This method is an optimized version of multiplying the given transform X with a corresponding rotation
   --  transform R from the left, i.e., R * X.
   --  This can be seen as transforming with respect to the global/parent frame.
   --
   --  Computed in Ada: needs no engine.
   function Rotated
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D;

   --  Returns a copy of this transform rotated around the given Axis by the given Angle (in radians).
   --  The Axis must be a normalized vector in the transform's local coordinate system. For example, to rotate
   --  around the local X-axis, use Vector3.RIGHT.
   --  This method is an optimized version of multiplying the given transform X with a corresponding rotation
   --  transform R from the right, i.e., X * R.
   --  This can be seen as transforming with respect to the local frame.
   --
   --  Computed in Ada: needs no engine.
   function Rotated_Local
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D;

   --  Returns a copy of this transform scaled by the given Scale factor.
   --  This method is an optimized version of multiplying the given transform X with a corresponding scaling
   --  transform S from the left, i.e., S * X.
   --  This can be seen as transforming with respect to the global/parent frame.
   --
   --  Computed in Ada: needs no engine.
   function Scaled (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D;

   --  Returns a copy of this transform scaled by the given Scale factor.
   --  This method is an optimized version of multiplying the given transform X with a corresponding scaling
   --  transform S from the right, i.e., X * S.
   --  This can be seen as transforming with respect to the local frame.
   --
   --  Computed in Ada: needs no engine.
   function Scaled_Local (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D;

   --  Returns a copy of this transform translated by the given Offset.
   --  This method is an optimized version of multiplying the given transform X with a corresponding translation
   --  transform T from the left, i.e., T * X.
   --  This can be seen as transforming with respect to the global/parent frame.
   --
   --  Computed in Ada: needs no engine.
   function Translated (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D;

   --  Returns a copy of this transform translated by the given Offset.
   --  This method is an optimized version of multiplying the given transform X with a corresponding translation
   --  transform T from the right, i.e., X * T.
   --  This can be seen as transforming with respect to the local frame.
   --
   --  Computed in Ada: needs no engine.
   function Translated_Local (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D;

   --  Returns a copy of this transform rotated so that the forward axis (-Z) points towards the Target position.
   --  The up axis (+Y) points as close to the Up vector as possible while staying perpendicular to the forward
   --  axis. The resulting transform is orthonormalized. The existing rotation, scale, and skew information from
   --  the original transform is discarded. The Target and Up vectors cannot be zero, cannot be parallel to each
   --  other, and are defined in global/parent space.
   --  If Use_Model_Front is true, the +Z axis (asset front) is treated as forward (implies +X is left) and
   --  points toward the Target position. By default, the -Z axis (camera forward) is treated as forward (implies
   --  +X is right).
   --
   --  Computed in Ada: needs no engine.
   function Looking_At
     (Self            : Godot.Transform3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Transform3D;

   --  Returns the result of the linear interpolation between this transform and Xform by the given Weight.
   --  The Weight should be between 0.0 and 1.0 (inclusive). Values outside this range are allowed and can be
   --  used to perform extrapolation instead.
   --
   --  Computed in Ada: needs no engine.
   function Interpolate_With
     (Self   : Godot.Transform3D;
      Xform  : Godot.Transform3D;
      Weight : Long_Float) return Godot.Transform3D;

   --  Returns true if this transform and Xform are approximately equal, by running @GlobalScope.Is_Equal_Approx
   --  on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Transform3D; Xform : Godot.Transform3D) return Boolean;

   --  Returns true if this transform is finite, by calling @GlobalScope.Is_Finite on each component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Finite (Self : Godot.Transform3D) return Boolean;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform3D; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Transform3D; Right : Godot.Plane) return Godot.Plane;

   function "*" (Left : Godot.Transform3D; Right : Godot.AABB) return Godot.AABB;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Transform3D; Right : Godot.Transform3D) return Godot.Transform3D;

   function "*" (Left : Godot.Transform3D; Right : Godot.PackedVector3Array) return Godot.PackedVector3Array;

   ----------------
   -- Projection --
   ----------------

   --  Constructs a Projection as a copy of the given Transform3D.
   function To_Projection (From : Godot.Transform3D) return Godot.Projection;

   --  Creates a new Projection that projects positions from a depth range of -1 to 1 to one that ranges from 0
   --  to 1, and flips the projected positions vertically, according to Flip_Y.
   function Create_Depth_Correction (Flip_Y : Boolean) return Godot.Projection;

   --  Creates a new Projection that projects positions into the given Rect2.
   function Create_Light_Atlas_Rect (Rect : Godot.Rect2) return Godot.Projection;

   --  Creates a new Projection that projects positions using a perspective projection with the given Y-axis
   --  field of view (in degrees), X:Y aspect ratio, and clipping planes.
   --  Flip_Fov determines whether the projection's field of view is flipped over its diagonal.
   function Create_Perspective
     (Fovy     : Long_Float;
      Aspect   : Long_Float;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection;

   --  Creates a new Projection that projects positions using a perspective projection with the given Y-axis
   --  field of view (in degrees), X:Y aspect ratio, and clipping distances. The projection is adjusted for a
   --  head-mounted display with the given distance between eyes and distance to a point that can be focused on.
   --  Eye creates the projection for the left eye when set to 1, or the right eye when set to 2.
   --  Flip_Fov determines whether the projection's field of view is flipped over its diagonal.
   function Create_Perspective_Hmd
     (Fovy             : Long_Float;
      Aspect           : Long_Float;
      Z_Near           : Long_Float;
      Z_Far            : Long_Float;
      Flip_Fov         : Boolean;
      Eye              : Long_Long_Integer;
      Intraocular_Dist : Long_Float;
      Convergence_Dist : Long_Float) return Godot.Projection;

   --  Creates a new Projection for projecting positions onto a head-mounted display with the given X:Y aspect
   --  ratio, distance between eyes, display width, distance to lens, oversampling factor, and depth clipping
   --  planes.
   --  Eye creates the projection for the left eye when set to 1, or the right eye when set to 2.
   function Create_For_Hmd
     (Eye              : Long_Long_Integer;
      Aspect           : Long_Float;
      Intraocular_Dist : Long_Float;
      Display_Width    : Long_Float;
      Display_To_Lens  : Long_Float;
      Oversample       : Long_Float;
      Z_Near           : Long_Float;
      Z_Far            : Long_Float) return Godot.Projection;

   --  Creates a new Projection that projects positions using an orthogonal projection with the given clipping
   --  planes.
   function Create_Orthogonal
     (Left   : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float;
      Top    : Long_Float;
      Z_Near : Long_Float;
      Z_Far  : Long_Float) return Godot.Projection;

   --  Creates a new Projection that projects positions using an orthogonal projection with the given size, X:Y
   --  aspect ratio, and clipping planes.
   --  Flip_Fov determines whether the projection's field of view is flipped over its diagonal.
   function Create_Orthogonal_Aspect
     (Size     : Long_Float;
      Aspect   : Long_Float;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection;

   --  Creates a new Projection that projects positions in a frustum with the given clipping planes.
   function Create_Frustum
     (Left   : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float;
      Top    : Long_Float;
      Z_Near : Long_Float;
      Z_Far  : Long_Float) return Godot.Projection;

   --  Creates a new Projection that projects positions in a frustum with the given size, X:Y aspect ratio,
   --  offset, and clipping planes.
   --  Flip_Fov determines whether the projection's field of view is flipped over its diagonal.
   function Create_Frustum_Aspect
     (Size     : Long_Float;
      Aspect   : Long_Float;
      Offset   : Godot.Vector2;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection;

   --  Creates a new Projection that scales a given projection to fit around a given AABB in projection space.
   function Create_Fit_Aabb (Aabb_Value : Godot.AABB) return Godot.Projection;

   --  Returns a scalar value that is the signed factor by which areas are scaled by this matrix. If the sign is
   --  negative, the matrix flips the orientation of the area.
   --  The determinant can be used to calculate the invertibility of a matrix or solve linear systems of
   --  equations involving the matrix, among other applications.
   function Determinant (Self : Godot.Projection) return Long_Float;

   --  Returns a Projection with the near clipping distance adjusted to be New_Znear.
   --  Note: The original Projection must be a perspective projection.
   function Perspective_Znear_Adjusted (Self : Godot.Projection; New_Znear : Long_Float) return Godot.Projection;

   --  Returns the clipping plane of this Projection whose index is given by Plane.
   --  Plane should be equal to one of PLANE_NEAR, PLANE_FAR, PLANE_LEFT, PLANE_TOP, PLANE_RIGHT, or
   --  PLANE_BOTTOM.
   function Get_Projection_Plane (Self : Godot.Projection; Plane_Value : Long_Long_Integer) return Godot.Plane;

   --  Returns a copy of this Projection with the signs of the values of the Y column flipped.
   function Flipped_Y (Self : Godot.Projection) return Godot.Projection;

   --  Returns a Projection with the X and Y values from the given Vector2 added to the first and second values
   --  of the final column respectively.
   function Jitter_Offseted (Self : Godot.Projection; Offset : Godot.Vector2) return Godot.Projection;

   --  Returns the vertical field of view of the projection (in degrees) associated with the given horizontal
   --  field of view (in degrees) and aspect ratio.
   --  Note: Unlike most methods of Projection, Aspect is expected to be 1 divided by the X:Y aspect ratio.
   function Get_Fovy (Fovx : Long_Float; Aspect : Long_Float) return Long_Float;

   --  Returns the distance for this Projection beyond which positions are clipped.
   function Get_Z_Far (Self : Godot.Projection) return Long_Float;

   --  Returns the distance for this Projection before which positions are clipped.
   function Get_Z_Near (Self : Godot.Projection) return Long_Float;

   --  Returns the X:Y aspect ratio of this Projection's viewport.
   function Get_Aspect (Self : Godot.Projection) return Long_Float;

   --  Returns the horizontal field of view of the projection (in degrees).
   function Get_Fov (Self : Godot.Projection) return Long_Float;

   --  Returns true if this Projection performs an orthogonal projection.
   function Is_Orthogonal (Self : Godot.Projection) return Boolean;

   --  Returns the dimensions of the viewport plane that this Projection projects positions onto, divided by two.
   function Get_Viewport_Half_Extents (Self : Godot.Projection) return Godot.Vector2;

   --  Returns the dimensions of the far clipping plane of the projection, divided by two.
   function Get_Far_Plane_Half_Extents (Self : Godot.Projection) return Godot.Vector2;

   --  Returns a Projection that performs the inverse of this Projection's projective transformation.
   function Inverse (Self : Godot.Projection) return Godot.Projection;

   --  Returns For_Pixel_Width divided by the viewport's width measured in meters on the near plane, after this
   --  Projection is applied.
   function Get_Pixels_Per_Meter
     (Self            : Godot.Projection;
      For_Pixel_Width : Long_Long_Integer) return Long_Long_Integer;

   --  Returns the factor by which the visible level of detail is scaled by this Projection.
   function Get_Lod_Multiplier (Self : Godot.Projection) return Long_Float;

   function "*" (Left : Godot.Projection; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Projection; Right : Godot.Projection) return Godot.Projection;

   -----------
   -- Color --
   -----------

   --  Constructs a Color from the existing color, with a set to the given Alpha value.
   --
   --    var red = Color(Color.RED, 0.2) # 20% opaque red.
   function To_Color (From : Godot.Color; Alpha : Long_Float) return Godot.Color;

   --  Constructs a Color from RGB values, typically between 0.0 and 1.0. a is set to 1.0.
   --
   --    var color = Color(0.2, 1.0, 0.7) # Similar to `Color.from_rgba8(51, 255, 178, 255)`
   function To_Color
     (R : Long_Float;
      G : Long_Float;
      B : Long_Float) return Godot.Color;

   --  Constructs a Color either from an HTML color code or from a standardized color name. The supported color
   --  names are the same as the constants.
   function To_Color (Code : Godot.GString) return Godot.Color;

   --  Constructs a Color either from an HTML color code or from a standardized color name, with Alpha on the
   --  range of 0.0 to 1.0. The supported color names are the same as the constants.
   function To_Color (Code : Godot.GString; Alpha : Long_Float) return Godot.Color;

   --  Returns the color converted to a 32-bit integer in ARGB format (each component is 8 bits). ARGB is more
   --  compatible with DirectX.
   --
   --    var color = Color(1, 0.5, 0.2)
   --    print(color.to_argb32()) # Prints 4294934323
   function To_Argb_32 (Self : Godot.Color) return Long_Long_Integer;

   --  Returns the color converted to a 32-bit integer in ABGR format (each component is 8 bits). ABGR is the
   --  reversed version of the default RGBA format.
   --
   --    var color = Color(1, 0.5, 0.2)
   --    print(color.to_abgr32()) # Prints 4281565439
   function To_Abgr_32 (Self : Godot.Color) return Long_Long_Integer;

   --  Returns the color converted to a 32-bit integer in RGBA format (each component is 8 bits). RGBA is Godot's
   --  default format. This method is the inverse of Hex.
   --
   --    var color = Color(1, 0.5, 0.2)
   --    print(color.to_rgba32()) # Prints 4286526463
   function To_Rgba_32 (Self : Godot.Color) return Long_Long_Integer;

   --  Returns the color converted to a 64-bit integer in ARGB format (each component is 16 bits). ARGB is more
   --  compatible with DirectX.
   --
   --    var color = Color(1, 0.5, 0.2)
   --    print(color.to_argb64()) # Prints -2147470541
   function To_Argb_64 (Self : Godot.Color) return Long_Long_Integer;

   --  Returns the color converted to a 64-bit integer in ABGR format (each component is 16 bits). ABGR is the
   --  reversed version of the default RGBA format.
   --
   --    var color = Color(1, 0.5, 0.2)
   --    print(color.to_abgr64()) # Prints -225178692812801
   function To_Abgr_64 (Self : Godot.Color) return Long_Long_Integer;

   --  Returns the color converted to a 64-bit integer in RGBA format (each component is 16 bits). RGBA is
   --  Godot's default format. This method is the inverse of Hex_64.
   --
   --    var color = Color(1, 0.5, 0.2)
   --    print(color.to_rgba64()) # Prints -140736629309441
   function To_Rgba_64 (Self : Godot.Color) return Long_Long_Integer;

   --  Returns the color converted to an HTML hexadecimal color String in RGBA format, without the hash (#)
   --  prefix.
   --  Setting With_Alpha to false, excludes alpha from the hexadecimal string, using RGB format instead of RGBA
   --  format.
   --
   --    var white = Color(1, 1, 1, 0.5)
   --    var with_alpha = white.to_html() # Returns "ffffff7f"
   --    var without_alpha = white.to_html(false) # Returns "ffffff"
   function To_Html (Self : Godot.Color; With_Alpha : Boolean := True) return Godot.GString;

   --  Returns a new color with all components clamped between the components of Min and Max, by running
   --  @GlobalScope.Clamp on each component.
   --
   --  Computed in Ada: needs no engine.
   function Clamp
     (Self : Godot.Color;
      Min  : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0);
      Max  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) return Godot.Color;

   --  Returns the color with its r, g, and b components inverted ((1 - r, 1 - g, 1 - b, a)).
   --
   --    var black = Color.WHITE.inverted()
   --    var color = Color(0.3, 0.4, 0.9)
   --    var inverted_color = color.inverted() # Equivalent to `Color(0.7, 0.6, 0.1)`
   --
   --  Computed in Ada: needs no engine.
   function Inverted (Self : Godot.Color) return Godot.Color;

   --  Returns the linear interpolation between this color's components and To's components. The interpolation
   --  factor Weight should be between 0.0 and 1.0 (inclusive). See also @GlobalScope.Lerp.
   --
   --    var red = Color(1.0, 0.0, 0.0)
   --    var aqua = Color(0.0, 1.0, 0.8)
   --
   --    red.lerp(aqua, 0.2) # Returns Color(0.8, 0.2, 0.16)
   --    red.lerp(aqua, 0.5) # Returns Color(0.5, 0.5, 0.4)
   --    red.lerp(aqua, 1.0) # Returns Color(0.0, 1.0, 0.8)
   --
   --  Computed in Ada: needs no engine.
   function Lerp
     (Self   : Godot.Color;
      To     : Godot.Color;
      Weight : Long_Float) return Godot.Color;

   --  Returns a new color resulting from making this color lighter by the specified Amount, which should be a
   --  ratio from 0.0 to 1.0. See also Darkened.
   --
   --    var green = Color(0.0, 1.0, 0.0)
   --    var light_green = green.lightened(0.2) # 20% lighter than regular green
   --
   --  Computed in Ada: needs no engine.
   function Lightened (Self : Godot.Color; Amount : Long_Float) return Godot.Color;

   --  Returns a new color resulting from making this color darker by the specified Amount (ratio from 0.0 to
   --  1.0). See also Lightened.
   --
   --    var green = Color(0.0, 1.0, 0.0)
   --    var darkgreen = green.darkened(0.2) # 20% darker than regular green
   --
   --  Computed in Ada: needs no engine.
   function Darkened (Self : Godot.Color; Amount : Long_Float) return Godot.Color;

   --  Returns a new color resulting from overlaying this color over the given color. In a painting program, you
   --  can imagine it as the Over color painted over this color (including alpha).
   --
   --    var bg = Color(0.0, 1.0, 0.0, 0.5) # Green with alpha of 50%
   --    var fg = Color(1.0, 0.0, 0.0, 0.5) # Red with alpha of 50%
   --    var blended_color = bg.blend(fg) # Brown with alpha of 75%
   --
   --  Computed in Ada: needs no engine.
   function Blend (Self : Godot.Color; Over : Godot.Color) return Godot.Color;

   --  Returns the light intensity of the color, as a value between 0.0 and 1.0 (inclusive). This is useful when
   --  determining light or dark color. Colors with a luminance smaller than 0.5 can be generally considered
   --  dark.
   --  Note: Get_Luminance relies on the color using linear encoding to return an accurate relative luminance
   --  value. If the color uses the default nonlinear sRGB encoding, use Srgb_To_Linear to convert it to linear
   --  encoding first.
   --
   --  Computed in Ada: needs no engine.
   function Get_Luminance (Self : Godot.Color) return Long_Float;

   --  Returns a copy of the color that uses linear encoding. This method requires the original color to be
   --  encoded using the nonlinear sRGB transfer function (https://en.wikipedia.org/wiki/SRGB). See also
   --  Linear_To_Srgb which performs the opposite operation.
   --  Note: The color's alpha channel (a) is not affected. The alpha channel is always stored with linear
   --  encoding, regardless of the color space of the other color channels.
   --
   --  Computed in Ada: needs no engine.
   function Srgb_To_Linear (Self : Godot.Color) return Godot.Color;

   --  Returns a copy of the color that is encoded using the nonlinear sRGB transfer function
   --  (https://en.wikipedia.org/wiki/SRGB). This method requires the original color to use linear encoding. See
   --  also Srgb_To_Linear which performs the opposite operation.
   --  Note: The color's alpha channel (a) is not affected. The alpha channel is always stored with linear
   --  encoding, regardless of the color space of the other color channels.
   --
   --  Computed in Ada: needs no engine.
   function Linear_To_Srgb (Self : Godot.Color) return Godot.Color;

   --  Returns true if this color and To are approximately equal, by running @GlobalScope.Is_Equal_Approx on each
   --  component.
   --
   --  Computed in Ada: needs no engine.
   function Is_Equal_Approx (Self : Godot.Color; To : Godot.Color) return Boolean;

   --  Returns the Color associated with the provided Hex integer in 32-bit RGBA format (8 bits per channel).
   --  This method is the inverse of To_Rgba_32.
   --  In GDScript and C#, the int is best visualized with hexadecimal notation ("0x" prefix, making it
   --  "0xRRGGBBAA").
   --
   --    var red = Color.hex(0xff0000ff)
   --    var dark_cyan = Color.hex(0x008b8bff)
   --    var my_color = Color.hex(0xbbefd2a4)
   --
   --  If you want to use hex notation in a constant expression, use the equivalent constructor instead (i.e.
   --  Color(0xRRGGBBAA)).
   function Hex (Hex_Value : Long_Long_Integer) return Godot.Color;

   --  Returns the Color associated with the provided Hex integer in 64-bit RGBA format (16 bits per channel).
   --  This method is the inverse of To_Rgba_64.
   --  In GDScript and C#, the int is best visualized with hexadecimal notation ("0x" prefix, making it
   --  "0xRRRRGGGGBBBBAAAA").
   function Hex_64 (Hex : Long_Long_Integer) return Godot.Color;

   --  Returns a new color from Rgba, an HTML hexadecimal color string. Rgba is not case-sensitive, and may be
   --  prefixed by a hash sign (#).
   --  Rgba must be a valid three-digit or six-digit hexadecimal color string, and may contain an alpha channel
   --  value. If Rgba does not contain an alpha channel value, an alpha channel value of 1.0 is applied. If Rgba
   --  is invalid, returns an empty color.
   --
   --    var blue = Color.html("#0000ff") # blue is Color(0.0, 0.0, 1.0, 1.0)
   --    var green = Color.html("#0F0")   # green is Color(0.0, 1.0, 0.0, 1.0)
   --    var col = Color.html("663399cc") # col is Color(0.4, 0.2, 0.6, 0.8)
   function Html (Rgba : Godot.GString) return Godot.Color;

   --  Returns true if Color is a valid HTML hexadecimal color string. The string must be a hexadecimal value
   --  (case-insensitive) of either 3, 4, 6 or 8 digits, and may be prefixed by a hash sign (#). This method is
   --  identical to String.Is_Valid_Html_Color.
   --
   --    Color.html_is_valid("#55aaFF")   # Returns true
   --    Color.html_is_valid("#55AAFF20") # Returns true
   --    Color.html_is_valid("55AAFF")    # Returns true
   --    Color.html_is_valid("#F2C")      # Returns true
   --
   --    Color.html_is_valid("#AABBC")    # Returns false
   --    Color.html_is_valid("#55aaFF5")  # Returns false
   function Html_Is_Valid (Color : Godot.GString) return Boolean;

   --  Creates a Color from the given string, which can be either an HTML color code or a named color
   --  (case-insensitive). Returns Default if the color cannot be inferred from the string.
   --  If you want to create a color from String in a constant expression, use the equivalent constructor instead
   --  (i.e. Color("color string")).
   function From_String (Str : Godot.GString; Default : Godot.Color) return Godot.Color;

   --  Constructs a color from an HSV profile (https://en.wikipedia.org/wiki/HSL_and_HSV). The hue (H),
   --  saturation (S), and value (V) are typically between 0.0 and 1.0.
   --
   --    var color = Color.from_hsv(0.58, 0.5, 0.79, 0.8)
   function From_Hsv
     (H     : Long_Float;
      S     : Long_Float;
      V     : Long_Float;
      Alpha : Long_Float := 1.0) return Godot.Color;

   --  Constructs a color from an OK HSL profile (https://bottosson.github.io/posts/colorpicker/). The hue (H),
   --  saturation (S), and lightness (L) are typically between 0.0 and 1.0.
   --
   --    var color = Color.from_ok_hsl(0.58, 0.5, 0.79, 0.8)
   function From_Ok_Hsl
     (H     : Long_Float;
      S     : Long_Float;
      L     : Long_Float;
      Alpha : Long_Float := 1.0) return Godot.Color;

   --  Decodes a Color from an RGBE9995 format integer. See Image.FORMAT_RGBE9995.
   function From_Rgbe_9995 (Rgbe : Long_Long_Integer) return Godot.Color;

   --  Returns a Color constructed from red (R_8), green (G_8), blue (B_8), and optionally alpha (A_8) integer
   --  channels, each divided by 255.0 for their final value.
   --
   --    var red = Color.from_rgba8(255, 0, 0)             # Same as Color(1, 0, 0).
   --    var dark_blue = Color.from_rgba8(0, 0, 51)        # Same as Color(0, 0, 0.2).
   --    var my_color = Color.from_rgba8(306, 255, 0, 102) # Same as Color(1.2, 1, 0, 0.4).
   --
   --  Note: Due to the lower precision of From_Rgba_8 compared to the standard Color constructor, a color
   --  created with From_Rgba_8 will generally not be equal to the same color created with the standard Color
   --  constructor. Use Is_Equal_Approx for comparisons to avoid issues with floating-point precision error.
   function From_Rgba_8
     (R_8 : Long_Long_Integer;
      G_8 : Long_Long_Integer;
      B_8 : Long_Long_Integer;
      A_8 : Long_Long_Integer := 255) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Color) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Color) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Color; Right : Long_Float) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Color; Right : Long_Float) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "+" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "-" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "/" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   ----------------
   -- StringName --
   ----------------

   --  Creates a new StringName from the given String. In GDScript, StringName("example") is equivalent to
   --  &"example".
   function To_StringName (From : Godot.GString) return Godot.StringName;

   --  Performs a case-sensitive comparison to another string. Returns -1 if less than, 1 if greater than, or 0
   --  if equal. "Less than" and "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order.
   --  With different string lengths, returns 1 if this string is longer than the To string, or -1 if shorter.
   --  Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Nocasecmp_To,
   --  Filecasecmp_To, and Naturalcasecmp_To.
   function Casecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   --  Performs a case-insensitive comparison to another string. Returns -1 if less than, 1 if greater than, or 0
   --  if equal. "Less than" or "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order. Internally, lowercase characters are converted to uppercase for the comparison.
   --  With different string lengths, returns 1 if this string is longer than the To string, or -1 if shorter.
   --  Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Casecmp_To,
   --  Filenocasecmp_To, and Naturalnocasecmp_To.
   function Nocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   --  Performs a case-sensitive, natural order comparison to another string. Returns -1 if less than, 1 if
   --  greater than, or 0 if equal. "Less than" or "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order.
   --  When used for sorting, natural order comparison orders sequences of numbers by the combined value of each
   --  digit as is often expected, instead of the single digit's value. A sorted sequence of numbered strings
   --  will be ["1", "2", "3", ...], not ["1", "10", "2", "3", ...].
   --  With different string lengths, returns 1 if this string is longer than the To string, or -1 if shorter.
   --  Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Naturalnocasecmp_To,
   --  Filecasecmp_To, and Nocasecmp_To.
   function Naturalcasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   --  Performs a case-insensitive, natural order comparison to another string. Returns -1 if less than, 1 if
   --  greater than, or 0 if equal. "Less than" or "greater than" are determined by the Unicode code points
   --  (https://en.wikipedia.org/wiki/List_of_Unicode_characters) of each string, which roughly matches the
   --  alphabetical order. Internally, lowercase characters are converted to uppercase for the comparison.
   --  When used for sorting, natural order comparison orders sequences of numbers by the combined value of each
   --  digit as is often expected, instead of the single digit's value. A sorted sequence of numbered strings
   --  will be ["1", "2", "3", ...], not ["1", "10", "2", "3", ...].
   --  With different string lengths, returns 1 if this string is longer than the To string, or -1 if shorter.
   --  Note that the length of empty strings is always 0.
   --  To get a bool result from a string comparison, use the == operator instead. See also Naturalcasecmp_To,
   --  Filenocasecmp_To, and Casecmp_To.
   function Naturalnocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   --  Like Naturalcasecmp_To but prioritizes strings that begin with periods (.) and underscores (_) before any
   --  other character. Useful when sorting folders or file names.
   --  To get a bool result from a string comparison, use the == operator instead. See also Filenocasecmp_To,
   --  Naturalcasecmp_To, and Casecmp_To.
   function Filecasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   --  Like Naturalnocasecmp_To but prioritizes strings that begin with periods (.) and underscores (_) before
   --  any other character. Useful when sorting folders or file names.
   --  To get a bool result from a string comparison, use the == operator instead. See also Filecasecmp_To,
   --  Naturalnocasecmp_To, and Nocasecmp_To.
   function Filenocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   --  Returns the number of characters in the string. Empty strings ("") always return 0. See also Is_Empty.
   function Length (Self : Godot.StringName) return Long_Long_Integer;

   --  Returns part of the string from the position From with length Len. If Len is -1 (as by default), returns
   --  the rest of the string starting from the given position.
   function Substr
     (Self : Godot.StringName;
      From : Long_Long_Integer;
      Len  : Long_Long_Integer := -1) return Godot.GString;

   --  Splits the string using a Delimiter and returns the substring at index Slice. Returns the original string
   --  if Delimiter does not occur in the string. Returns an empty string if the Slice does not exist.
   --  This is faster than Split, if you only need one substring.
   --
   --    print("i/am/example/hi".get_slice("/", 2)) # Prints "example"
   function Get_Slice
     (Self      : Godot.StringName;
      Delimiter : Godot.GString;
      Slice     : Long_Long_Integer) return Godot.GString;

   --  Splits the string using a Unicode character with code Delimiter and returns the substring at index Slice.
   --  Returns an empty string if the Slice does not exist.
   --  This is faster than Split, if you only need one substring.
   function Get_Slicec
     (Self      : Godot.StringName;
      Delimiter : Long_Long_Integer;
      Slice     : Long_Long_Integer) return Godot.GString;

   --  Returns the total number of slices when the string is split with the given Delimiter (see Split).
   function Get_Slice_Count (Self : Godot.StringName; Delimiter : Godot.GString) return Long_Long_Integer;

   --  Returns the index of the first occurrence of What in this string, or -1 if there are none. The search's
   --  start can be specified with From, continuing to the end of the string.
   --
   --    print("Team".find("I")) # Prints -1
   --
   --    print("Potato".find("t"))    # Prints 2
   --    print("Potato".find("t", 3)) # Prints 4
   --    print("Potato".find("t", 5)) # Prints -1
   --
   --  Note: If you just want to know whether the string contains What, use Contains. In GDScript, you may also
   --  use the in operator.
   --  Note: A negative value of From is converted to a starting index by counting back from the last possible
   --  index with enough space to find What.
   function Find
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the index of the first case-insensitive occurrence of What in this string, or -1 if there are
   --  none. The starting search index can be specified with From, continuing to the end of the string.
   function Findn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the number of occurrences of the substring What between From and To positions. If To is 0, the
   --  search continues until the end of the string.
   function Count
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the number of occurrences of the substring What between From and To positions, ignoring case. If
   --  To is 0, the search continues until the end of the string.
   function Countn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the index of the last occurrence of What in this string, or -1 if there are none. The search's
   --  start can be specified with From, continuing to the beginning of the string. This method is the reverse of
   --  Find.
   --  Note: A negative value of From is converted to a starting index by counting back from the last possible
   --  index with enough space to find What.
   --  Note: A value of From that is greater than the last possible index with enough space to find What is
   --  considered out-of-bounds, and returns -1.
   function Rfind
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the index of the last case-insensitive occurrence of What in this string, or -1 if there are none.
   --  The starting search index can be specified with From, continuing to the beginning of the string. This
   --  method is the reverse of Findn.
   function Rfindn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Does a simple expression match (also called "glob" or "globbing"), where * matches zero or more arbitrary
   --  characters and ? matches any single character except a period (.). An empty string or empty expression
   --  always evaluates to false.
   function Match (Self : Godot.StringName; Expr : Godot.GString) return Boolean;

   --  Does a simple case-insensitive expression match, where * matches zero or more arbitrary characters and ?
   --  matches any single character except a period (.). An empty string or empty expression always evaluates to
   --  false.
   function Matchn (Self : Godot.StringName; Expr : Godot.GString) return Boolean;

   --  Returns true if the string begins with the given Text. See also Ends_With.
   function Begins_With (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   --  Returns true if the string ends with the given Text. See also Begins_With.
   function Ends_With (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   --  Returns true if all characters of this string can be found in Text in their original order. This is not
   --  the same as Contains.
   --
   --    var text = "Wow, incredible!"
   --
   --    print("inedible".is_subsequence_of(text)) # Prints true
   --    print("Word!".is_subsequence_of(text))    # Prints true
   --    print("Window".is_subsequence_of(text))   # Prints false
   --    print("".is_subsequence_of(text))         # Prints true
   function Is_Subsequence_Of (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   --  Returns true if all characters of this string can be found in Text in their original order, ignoring case.
   --  This is not the same as Containsn.
   function Is_Subsequence_Ofn (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   --  Returns an array containing the bigrams (pairs of consecutive characters) of this string.
   --
   --    print("Get up!".bigrams()) # Prints ["Ge", "et", "t ", " u", "up", "p!"]
   function Bigrams (Self : Godot.StringName) return Godot.PackedStringArray;

   --  Returns the similarity index (S?rensen-Dice coefficient
   --  (https://en.wikipedia.org/wiki/S%C3%B8rensen%E2%80%93Dice_coefficient)) of this string compared to
   --  another. A result of 1.0 means totally similar, while 0.0 means totally dissimilar.
   --
   --    print("ABC123".similarity("ABC123")) # Prints 1.0
   --    print("ABC123".similarity("XYZ456")) # Prints 0.0
   --    print("ABC123".similarity("123ABC")) # Prints 0.8
   --    print("ABC123".similarity("abc123")) # Prints 0.4
   function Similarity (Self : Godot.StringName; Text : Godot.GString) return Long_Float;

   --  Formats the string by replacing all occurrences of Placeholder with the elements of Values.
   --  Values can be a Dictionary, an Array, or an Object. Any underscores in Placeholder will be replaced with
   --  the corresponding keys in advance. Array elements use their index as keys.
   --
   --    # Prints "Waiting for Godot is a play by Samuel Beckett, and Godot Engine is named after it."
   --    var use_array_values = "Waiting for {0} is a play by {1}, and {0} Engine is named after it."
   --    print(use_array_values.format(["Godot", "Samuel Beckett"]))
   --
   --    # Prints "User 42 is Godot."
   --    print("User {id} is {name}.".format({"id": 42, "name": "Godot"}))
   --
   --  Some additional handling is performed when Values is an Array. If Placeholder does not contain an
   --  underscore, the elements of the Values array will be used to replace one occurrence of the placeholder in
   --  order; If an element of Values is another 2-element array, it'll be interpreted as a key-value pair.
   --
   --    # Prints "User 42 is Godot."
   --    print("User {} is {}.".format([42, "Godot"], "{}"))
   --    print("User {id} is {name}.".format([["id", 42], ["name", "Godot"]]))
   --
   --  When passing an Object, the property names from Object.Get_Property_List are used as keys.
   --
   --    # Prints "Visible true, position (0, 0)"
   --    var node = Node2D.new()
   --    print("Visible {visible}, position {position}".format(node))
   --
   --  See also the GDScript format string ($DOCS_URL/tutorials/scripting/gdscript/gdscript_format_string.html)
   --  tutorial.
   --  Note: Each replacement is done sequentially for each element of Values, not all at once. This means that
   --  if any element is inserted and it contains another placeholder, it may be changed by the next replacement.
   --  While this can be very useful, it often causes unexpected results. If not necessary, make sure Values's
   --  elements do not contain placeholders.
   --
   --    print("{0} {1}".format(["{1}", "x"]))           # Prints "x x"
   --    print("{0} {1}".format(["x", "{0}"]))           # Prints "x {0}"
   --    print("{a} {b}".format({"a": "{b}", "b": "c"})) # Prints "c c"
   --    print("{a} {b}".format({"b": "c", "a": "{b}"})) # Prints "{b} c"
   --
   --  Note: In C#, it's recommended to interpolate strings with "$"
   --  (https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/tokens/interpolated), instead.
   function Format
     (Self        : Godot.StringName;
      Values      : Godot.Variant;
      Placeholder : Godot.GString := +"{_}") return Godot.GString;

   --  Replaces all occurrences of What inside the string with the given Forwhat.
   function Replace
     (Self    : Godot.StringName;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   --  Replaces all case-insensitive occurrences of What inside the string with the given Forwhat.
   function Replacen
     (Self    : Godot.StringName;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   --  Replaces all occurrences of the Unicode character with code Key with the Unicode character with code
   --  With_Value. Faster version of Replace when the key is only one character long. To get a single character
   --  use "X".unicode_at(0) (note that some strings, like compound letters and emoji, can be composed of
   --  multiple unicode codepoints, and will not work with this method, use Length to make sure).
   function Replace_Char
     (Self       : Godot.StringName;
      Key        : Long_Long_Integer;
      With_Value : Long_Long_Integer) return Godot.GString;

   --  Replaces any occurrence of the characters in Keys with the Unicode character with code With_Value. See
   --  also Replace_Char.
   function Replace_Chars
     (Self       : Godot.StringName;
      Keys       : Godot.GString;
      With_Value : Long_Long_Integer) return Godot.GString;

   --  Removes all occurrences of the Unicode character with code What. Faster version of Replace when the key is
   --  only one character long and the replacement is "".
   function Remove_Char (Self : Godot.StringName; What : Long_Long_Integer) return Godot.GString;

   --  Removes all occurrences of the characters in Chars. See also Remove_Char.
   function Remove_Chars (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString;

   --  Repeats this string a number of times. Count needs to be greater than 0. Otherwise, returns an empty
   --  string.
   function Repeat (Self : Godot.StringName; Count : Long_Long_Integer) return Godot.GString;

   --  Returns the copy of this string in reverse order. This operation works on unicode codepoints, rather than
   --  sequences of codepoints, and may break things like compound letters or emojis.
   function Reverse_Value (Self : Godot.StringName) return Godot.GString;

   --  Inserts What at the given Position in the string.
   function Insert
     (Self     : Godot.StringName;
      Position : Long_Long_Integer;
      What     : Godot.GString) return Godot.GString;

   --  Returns a string with Chars characters erased starting from Position. If Chars goes beyond the string's
   --  length given the specified Position, fewer characters will be erased from the returned string. Returns an
   --  empty string if either Position or Chars is negative. Returns the original string unmodified if Chars is
   --  0.
   function Erase
     (Self     : Godot.StringName;
      Position : Long_Long_Integer;
      Chars    : Long_Long_Integer := 1) return Godot.GString;

   --  Changes the appearance of the string: replaces underscores (_) with spaces, adds spaces before uppercase
   --  letters in the middle of a word, converts all letters to lowercase, then converts the first one and each
   --  one following a space to uppercase.
   --
   --    "move_local_x".capitalize()   # Returns "Move Local X"
   --    "sceneFile_path".capitalize() # Returns "Scene File Path"
   --    "2D, FPS, PNG".capitalize()   # Returns "2d, Fps, Png"
   function Capitalize (Self : Godot.StringName) return Godot.GString;

   --  Returns the string converted to camelCase.
   function To_Camel_Case (Self : Godot.StringName) return Godot.GString;

   --  Returns the string converted to PascalCase.
   function To_Pascal_Case (Self : Godot.StringName) return Godot.GString;

   --  Returns the string converted to snake_case.
   --  Note: Numbers followed by a single letter are not separated in the conversion to keep some words (such as
   --  "2D") together.
   --
   --    "Node2D".to_snake_case()               # Returns "node_2d"
   --    "2nd place".to_snake_case()            # Returns "2_nd_place"
   --    "Texture3DAssetFolder".to_snake_case() # Returns "texture_3d_asset_folder"
   function To_Snake_Case (Self : Godot.StringName) return Godot.GString;

   --  Returns the string converted to kebab-case.
   --  Note: Numbers followed by a single letter are not separated in the conversion to keep some words (such as
   --  "2D") together.
   --
   --    "Node2D".to_kebab_case()               # Returns "node-2d"
   --    "2nd place".to_kebab_case()            # Returns "2-nd-place"
   --    "Texture3DAssetFolder".to_kebab_case() # Returns "texture-3d-asset-folder"
   function To_Kebab_Case (Self : Godot.StringName) return Godot.GString;

   --  Splits the string using a Delimiter and returns an array of the substrings. If Delimiter is an empty
   --  string, each substring will be a single character. This method is the opposite of Join.
   --  If Allow_Empty is false, empty strings between adjacent delimiters are excluded from the array.
   --  If Maxsplit is greater than 0, the number of splits may not exceed Maxsplit. By default, the entire string
   --  is split.
   --
   --    var some_array = "One,Two,Three,Four".split(",", true, 2)
   --
   --    print(some_array.size()) # Prints 3
   --    print(some_array[0])     # Prints "One"
   --    print(some_array[1])     # Prints "Two"
   --    print(some_array[2])     # Prints "Three,Four"
   --
   --  Note: If you only need one substring from the array, consider using Get_Slice which is faster. If you need
   --  to split strings with more complex rules, use the RegEx class instead.
   function Split
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   --  Splits the string using a Delimiter and returns an array of the substrings, starting from the end of the
   --  string. The splits in the returned array appear in the same order as the original string. If Delimiter is
   --  an empty string, each substring will be a single character.
   --  If Allow_Empty is false, empty strings between adjacent delimiters are excluded from the array.
   --  If Maxsplit is greater than 0, the number of splits may not exceed Maxsplit. By default, the entire string
   --  is split, which is mostly identical to Split.
   --
   --    var some_string = "One,Two,Three,Four"
   --    var some_array = some_string.rsplit(",", true, 1)
   --
   --    print(some_array.size()) # Prints 2
   --    print(some_array[0])     # Prints "One,Two,Three"
   --    print(some_array[1])     # Prints "Four"
   function Rsplit
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   --  Splits the string into floats by using a Delimiter and returns a PackedFloat64Array.
   --  If Allow_Empty is false, empty or invalid float conversions between adjacent delimiters are excluded.
   --
   --    var a = "1,2,4.5".split_floats(",")         # a is [1.0, 2.0, 4.5]
   --    var c = "1| ||4.5".split_floats("|")        # c is [1.0, 0.0, 0.0, 4.5]
   --    var b = "1| ||4.5".split_floats("|", false) # b is [1.0, 4.5]
   function Split_Floats
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString;
      Allow_Empty : Boolean := True) return Godot.PackedFloat64Array;

   --  Returns the concatenation of Parts' elements, with each element separated by the string calling this
   --  method. This method is the opposite of Split.
   --
   --    var fruits = ["Apple", "Orange", "Pear", "Kiwi"]
   --
   --    print(", ".join(fruits))  # Prints "Apple, Orange, Pear, Kiwi"
   --    print("---".join(fruits)) # Prints "Apple---Orange---Pear---Kiwi"
   function Join (Self : Godot.StringName; Parts : Godot.PackedStringArray) return Godot.GString;

   --  Returns the string converted to UPPERCASE.
   function To_Upper (Self : Godot.StringName) return Godot.GString;

   --  Returns the string converted to lowercase.
   function To_Lower (Self : Godot.StringName) return Godot.GString;

   --  Returns the first Length characters from the beginning of the string. If Length is negative, strips the
   --  last Length characters from the string's end.
   --
   --    print("Hello World!".left(3))  # Prints "Hel"
   --    print("Hello World!".left(-4)) # Prints "Hello Wo"
   function Left (Self : Godot.StringName; Length : Long_Long_Integer) return Godot.GString;

   --  Returns the last Length characters from the end of the string. If Length is negative, strips the first
   --  Length characters from the string's beginning.
   --
   --    print("Hello World!".right(3))  # Prints "ld!"
   --    print("Hello World!".right(-4)) # Prints "o World!"
   function Right (Self : Godot.StringName; Length : Long_Long_Integer) return Godot.GString;

   --  Strips all non-printable characters from the beginning and the end of the string. These include spaces,
   --  tabulations (\t), and newlines (\n \r).
   --  If Left is false, ignores the string's beginning. Likewise, if Right is false, ignores the string's end.
   function Strip_Edges
     (Self  : Godot.StringName;
      Left  : Boolean := True;
      Right : Boolean := True) return Godot.GString;

   --  Strips all escape characters from the string. These include all non-printable control characters of the
   --  first page of the ASCII table (values from 0 to 31), such as tabulation (\t) and newline (\n, \r)
   --  characters, but not spaces.
   function Strip_Escapes (Self : Godot.StringName) return Godot.GString;

   --  Removes a set of characters defined in Chars from the string's beginning. See also Rstrip.
   --  Note: Chars is not a prefix. Use Trim_Prefix to remove a single prefix, rather than a set of characters.
   function Lstrip (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString;

   --  Removes a set of characters defined in Chars from the string's end. See also Lstrip.
   --  Note: Chars is not a suffix. Use Trim_Suffix to remove a single suffix, rather than a set of characters.
   function Rstrip (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString;

   --  If the string is a valid file name or path, returns the file extension without the leading period (.).
   --  Otherwise, returns an empty string.
   --
   --    var a = "/path/to/file.txt".get_extension() # a is "txt"
   --    var b = "cool.txt".get_extension()          # b is "txt"
   --    var c = "cool.font.tres".get_extension()    # c is "tres"
   --    var d = ".pack1".get_extension()            # d is "pack1"
   --
   --    var e = "file.txt.".get_extension()  # e is ""
   --    var f = "file.txt..".get_extension() # f is ""
   --    var g = "txt".get_extension()        # g is ""
   --    var h = "".get_extension()           # h is ""
   function Get_Extension (Self : Godot.StringName) return Godot.GString;

   --  If the string is a valid file path, returns the full file path, without the extension.
   --
   --    var base = "/path/to/file.txt".get_basename() # base is "/path/to/file"
   function Get_Basename (Self : Godot.StringName) return Godot.GString;

   --  Concatenates Path at the end of the string as a subpath, adding / if necessary.
   --  Example: "this/is".path_join("path") == "this/is/path".
   function Path_Join (Self : Godot.StringName; Path : Godot.GString) return Godot.GString;

   --  Returns the character code at position At_Value.
   --  See also String.Chr, @GDScript.Char, and @GDScript.Ord.
   function Unicode_At (Self : Godot.StringName; At_Value : Long_Long_Integer) return Long_Long_Integer;

   --  Indents every line of the string with the given Prefix. Empty lines are not indented. See also Dedent to
   --  remove indentation.
   --  For example, the string can be indented with two tabulations using "\t\t", or four spaces using " ".
   function Indent (Self : Godot.StringName; Prefix : Godot.GString) return Godot.GString;

   --  Returns a copy of the string with indentation (leading tabs and spaces) removed. See also Indent to add
   --  indentation.
   function Dedent (Self : Godot.StringName) return Godot.GString;

   --  Returns the MD5 hash (https://en.wikipedia.org/wiki/MD5) of the string as another String.
   function Md_5_Text (Self : Godot.StringName) return Godot.GString;

   --  Returns the SHA-1 (https://en.wikipedia.org/wiki/SHA-1) hash of the string as another String.
   function Sha_1_Text (Self : Godot.StringName) return Godot.GString;

   --  Returns the SHA-256 (https://en.wikipedia.org/wiki/SHA-2) hash of the string as another String.
   function Sha_256_Text (Self : Godot.StringName) return Godot.GString;

   --  Returns the MD5 hash (https://en.wikipedia.org/wiki/MD5) of the string as a PackedByteArray.
   function Md_5_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Returns the SHA-1 (https://en.wikipedia.org/wiki/SHA-1) hash of the string as a PackedByteArray.
   function Sha_1_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Returns the SHA-256 (https://en.wikipedia.org/wiki/SHA-2) hash of the string as a PackedByteArray.
   function Sha_256_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Returns true if the string's length is 0 (""). See also Length.
   function Is_Empty (Self : Godot.StringName) return Boolean;

   --  Returns true if the string contains What. In GDScript, this corresponds to the in operator.
   --
   --    print("Node".contains("de")) # Prints true
   --    print("team".contains("I"))  # Prints false
   --    print("I" in "team")         # Prints false
   --
   --  If you need to know where What is within the string, use Find. See also Containsn.
   function Contains (Self : Godot.StringName; What : Godot.GString) return Boolean;

   --  Returns true if the string contains What, ignoring case.
   --  If you need to know where What is within the string, use Findn. See also Contains.
   function Containsn (Self : Godot.StringName; What : Godot.GString) return Boolean;

   --  Returns true if the string is a path to a file or directory, and its starting point is explicitly defined.
   --  This method is the opposite of Is_Relative_Path.
   --  This includes all paths starting with "res://", "user://", "C:\", "/", etc.
   function Is_Absolute_Path (Self : Godot.StringName) return Boolean;

   --  Returns true if the string is a path, and its starting point is dependent on context. The path could begin
   --  from the current directory, or the current Node (if the string is derived from a NodePath), and may
   --  sometimes be prefixed with "./". This method is the opposite of Is_Absolute_Path.
   function Is_Relative_Path (Self : Godot.StringName) return Boolean;

   --  If the string is a valid file path, converts the string into a canonical path. This is the shortest
   --  possible path, without "./", and all the unnecessary ".." and "/".
   --
   --    var simple_path = "./path/to///../file".simplify_path()
   --    print(simple_path) # Prints "path/file"
   function Simplify_Path (Self : Godot.StringName) return Godot.GString;

   --  If the string is a valid file path, returns the base directory name.
   --
   --    var dir_path = "/path/to/file.txt".get_base_dir() # dir_path is "/path/to"
   function Get_Base_Dir (Self : Godot.StringName) return Godot.GString;

   --  If the string is a valid file path, returns the file name, including the extension.
   --
   --    var file = "/path/to/icon.png".get_file() # file is "icon.png"
   function Get_File (Self : Godot.StringName) return Godot.GString;

   --  Returns a copy of the string with special characters escaped using the XML standard. If Escape_Quotes is
   --  true, the single quote (') and double quote (") characters are also escaped.
   function Xml_Escape (Self : Godot.StringName; Escape_Quotes : Boolean := False) return Godot.GString;

   --  Returns a copy of the string with escaped characters replaced by their meanings according to the XML
   --  standard.
   function Xml_Unescape (Self : Godot.StringName) return Godot.GString;

   --  Encodes the string to URL-friendly format. This method is meant to properly encode the parameters in a URL
   --  when sending an HTTP request. See also Uri_Decode.
   --
   --    var prefix = "$DOCS_URL/?highlight="
   --    var url = prefix + "Godot Engine:docs".uri_encode()
   --
   --    print(url) # Prints "$DOCS_URL/?highlight=Godot%20Engine%3%docs"
   function Uri_Encode (Self : Godot.StringName) return Godot.GString;

   --  Decodes the string from its URL-encoded format. This method is meant to properly decode the parameters in
   --  a URL when receiving an HTTP request. See also Uri_Encode.
   --
   --    var url = "$DOCS_URL/?highlight=Godot%20Engine%3%docs"
   --    print(url.uri_decode()) # Prints "$DOCS_URL/?highlight=Godot Engine:docs"
   --
   --  Note: This method decodes + as space.
   function Uri_Decode (Self : Godot.StringName) return Godot.GString;

   --  Decodes the file path from its URL-encoded format. Unlike Uri_Decode this method leaves + as is.
   function Uri_File_Decode (Self : Godot.StringName) return Godot.GString;

   --  Returns a copy of the string with special characters escaped using the C language standard.
   function C_Escape (Self : Godot.StringName) return Godot.GString;

   --  Returns a copy of the string with escaped characters replaced by their meanings. Supported escape
   --  sequences are \', \", \\, \a, \b, \f, \n, \r, \t, \v.
   --  Note: Unlike the GDScript parser, this method doesn't support the \uXXXX escape sequence.
   function C_Unescape (Self : Godot.StringName) return Godot.GString;

   --  Returns a copy of the string with special characters escaped using the JSON standard. Because it closely
   --  matches the C standard, it is possible to use C_Unescape to unescape the string, if necessary.
   function Json_Escape (Self : Godot.StringName) return Godot.GString;

   --  Returns a copy of the string with all characters that are not allowed in Node.name (. : @ / " %) replaced
   --  with underscores.
   function Validate_Node_Name (Self : Godot.StringName) return Godot.GString;

   --  Returns a copy of the string with all characters that are not allowed in Is_Valid_Filename replaced with
   --  underscores.
   function Validate_Filename (Self : Godot.StringName) return Godot.GString;

   --  Returns true if this string is a valid ASCII identifier. A valid ASCII identifier may contain only
   --  letters, digits, and underscores (_), and the first character may not be a digit.
   --
   --    print("node_2d".is_valid_ascii_identifier())    # Prints true
   --    print("TYPE_FLOAT".is_valid_ascii_identifier()) # Prints true
   --    print("1st_method".is_valid_ascii_identifier()) # Prints false
   --    print("MyMethod#2".is_valid_ascii_identifier()) # Prints false
   --
   --  See also Is_Valid_Unicode_Identifier.
   function Is_Valid_Ascii_Identifier (Self : Godot.StringName) return Boolean;

   --  Returns true if this string is a valid Unicode identifier.
   --  A valid Unicode identifier must begin with a Unicode character of class XID_Start or "_", and may contain
   --  Unicode characters of class XID_Continue in the other positions.
   --
   --    print("node_2d".is_valid_unicode_identifier())      # Prints true
   --    print("1st_method".is_valid_unicode_identifier())   # Prints false
   --    print("MyMethod#2".is_valid_unicode_identifier())   # Prints false
   --    print("allokepesseg".is_valid_unicode_identifier()) # Prints true
   --    print("????????????".is_valid_unicode_identifier()) # Prints true
   --    print("??".is_valid_unicode_identifier())         # Prints true
   --
   --  See also Is_Valid_Ascii_Identifier.
   --  Note: This method checks identifiers the same way as GDScript. See TextServer.Is_Valid_Identifier for more
   --  advanced checks.
   function Is_Valid_Unicode_Identifier (Self : Godot.StringName) return Boolean;

   --  Returns true if this string is a valid identifier. A valid identifier may contain only letters, digits and
   --  underscores (_), and the first character may not be a digit.
   --
   --    print("node_2d".is_valid_identifier())    # Prints true
   --    print("TYPE_FLOAT".is_valid_identifier()) # Prints true
   --    print("1st_method".is_valid_identifier()) # Prints false
   --    print("MyMethod#2".is_valid_identifier()) # Prints false
   function Is_Valid_Identifier (Self : Godot.StringName) return Boolean;

   --  Returns true if this string represents a valid integer. A valid integer only contains digits, and may be
   --  prefixed with a positive (+) or negative (-) sign. See also To_Int.
   --
   --    print("7".is_valid_int())    # Prints true
   --    print("1.65".is_valid_int()) # Prints false
   --    print("Hi".is_valid_int())   # Prints false
   --    print("+3".is_valid_int())   # Prints true
   --    print("-12".is_valid_int())  # Prints true
   function Is_Valid_Int (Self : Godot.StringName) return Boolean;

   --  Returns true if this string represents a valid floating-point number. A valid float may contain only
   --  digits, one decimal point (.), and the exponent letter (e). It may also be prefixed with a positive (+) or
   --  negative (-) sign. Any valid integer is also a valid float (see Is_Valid_Int). See also To_Float.
   --
   --    print("1.7".is_valid_float())   # Prints true
   --    print("24".is_valid_float())    # Prints true
   --    print("7e3".is_valid_float())   # Prints true
   --    print("Hello".is_valid_float()) # Prints false
   function Is_Valid_Float (Self : Godot.StringName) return Boolean;

   --  Returns true if this string is a valid hexadecimal number. A valid hexadecimal number only contains digits
   --  or letters A to F (either uppercase or lowercase), and may be prefixed with a positive (+) or negative (-)
   --  sign.
   --  If With_Prefix is true, the hexadecimal number needs to prefixed by "0x" to be considered valid.
   --
   --    print("A08E".is_valid_hex_number())    # Prints true
   --    print("-AbCdEf".is_valid_hex_number()) # Prints true
   --    print("2.5".is_valid_hex_number())     # Prints false
   --
   --    print("0xDEADC0DE".is_valid_hex_number(true)) # Prints true
   function Is_Valid_Hex_Number (Self : Godot.StringName; With_Prefix : Boolean := False) return Boolean;

   --  Returns true if this string is a valid color in hexadecimal HTML notation. The string must be a
   --  hexadecimal value (see Is_Valid_Hex_Number) of either 3, 4, 6 or 8 digits, and may be prefixed by a hash
   --  sign (#). Other HTML notations for colors, such as names or hsl(), are not considered valid. See also
   --  Color.Html.
   function Is_Valid_Html_Color (Self : Godot.StringName) return Boolean;

   --  Returns true if this string represents a well-formatted IPv4 or IPv6 address. This method considers
   --  reserved IP addresses (https://en.wikipedia.org/wiki/Reserved_IP_addresses) such as "0.0.0.0" and
   --  "ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff" as valid.
   function Is_Valid_Ip_Address (Self : Godot.StringName) return Boolean;

   --  Returns true if this string is a valid file name. A valid file name cannot be empty, begin or end with
   --  space characters, or contain characters that are not allowed (: / \ ? * " | % < >).
   function Is_Valid_Filename (Self : Godot.StringName) return Boolean;

   --  Converts the string representing an integer number into an int. This method removes any non-number
   --  character and stops at the first decimal point (.). See also Is_Valid_Int.
   --
   --    var a = "123".to_int()    # a is 123
   --    var b = "x1y2z3".to_int() # b is 123
   --    var c = "-1.2.3".to_int() # c is -1
   --    var d = "Hello!".to_int() # d is 0
   function To_Int (Self : Godot.StringName) return Long_Long_Integer;

   --  Converts the string representing a decimal number into a float. This method stops on the first non-number
   --  character, except the first decimal point (.) and the exponent letter (e). See also Is_Valid_Float.
   --
   --    var a = "12.35".to_float()  # a is 12.35
   --    var b = "1.2.3".to_float()  # b is 1.2
   --    var c = "12xy3".to_float()  # c is 12.0
   --    var d = "1e3".to_float()    # d is 1000.0
   --    var e = "Hello!".to_float() # e is 0.0
   function To_Float (Self : Godot.StringName) return Long_Float;

   --  Converts the string representing a hexadecimal number into an int. The string may be optionally prefixed
   --  with "0x", and an additional - prefix for negative numbers.
   --
   --    print("0xff".hex_to_int()) # Prints 255
   --    print("ab".hex_to_int())   # Prints 171
   function Hex_To_Int (Self : Godot.StringName) return Long_Long_Integer;

   --  Converts the string representing a binary number into an int. The string may optionally be prefixed with
   --  "0b", and an additional - prefix for negative numbers.
   --
   --    print("101".bin_to_int())   # Prints 5
   --    print("0b101".bin_to_int()) # Prints 5
   --    print("-0b10".bin_to_int()) # Prints -2
   function Bin_To_Int (Self : Godot.StringName) return Long_Long_Integer;

   --  Formats the string to be at least Min_Length long by adding Characters to the left of the string, if
   --  necessary. See also Rpad.
   function Lpad
     (Self       : Godot.StringName;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   --  Formats the string to be at least Min_Length long, by adding Characters to the right of the string, if
   --  necessary. See also Lpad.
   function Rpad
     (Self       : Godot.StringName;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   --  Formats the string representing a number to have an exact number of Digits_Value after the decimal point.
   function Pad_Decimals (Self : Godot.StringName; Digits_Value : Long_Long_Integer) return Godot.GString;

   --  Formats the string representing a number to have an exact number of Digits_Value before the decimal point.
   function Pad_Zeros (Self : Godot.StringName; Digits_Value : Long_Long_Integer) return Godot.GString;

   --  Removes the given Prefix from the start of the string, or returns the string unchanged.
   function Trim_Prefix (Self : Godot.StringName; Prefix : Godot.GString) return Godot.GString;

   --  Removes the given Suffix from the end of the string, or returns the string unchanged.
   function Trim_Suffix (Self : Godot.StringName; Suffix : Godot.GString) return Godot.GString;

   --  Converts the string to an ASCII (https://en.wikipedia.org/wiki/ASCII)/Latin-1 encoded PackedByteArray.
   --  This method is slightly faster than To_Utf_8_Buffer, but replaces all unsupported characters with spaces.
   --  This is the inverse of PackedByteArray.Get_String_From_Ascii.
   function To_Ascii_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Converts the string to a UTF-8 (https://en.wikipedia.org/wiki/UTF-8) encoded PackedByteArray. This method
   --  is slightly slower than To_Ascii_Buffer, but supports all UTF-8 characters. For most cases, prefer using
   --  this method. This is the inverse of PackedByteArray.Get_String_From_Utf_8.
   function To_Utf_8_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Converts the string to a UTF-16 (https://en.wikipedia.org/wiki/UTF-16) encoded PackedByteArray. This is
   --  the inverse of PackedByteArray.Get_String_From_Utf_16.
   function To_Utf_16_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Converts the string to a UTF-32 (https://en.wikipedia.org/wiki/UTF-32) encoded PackedByteArray. This is
   --  the inverse of PackedByteArray.Get_String_From_Utf_32.
   function To_Utf_32_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Converts the string to a wide character (https://en.wikipedia.org/wiki/Wide_character) (wchar_t, UTF-16 on
   --  Windows, UTF-32 on other platforms) encoded PackedByteArray. This is the inverse of
   --  PackedByteArray.Get_String_From_Wchar.
   function To_Wchar_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Converts the string to system multibyte code page encoded PackedByteArray. If conversion fails, empty
   --  array is returned.
   --  The values permitted for Encoding are system dependent. If Encoding is empty string, system default
   --  encoding is used.
   --  - For Windows, see Code Page Identifiers
   --  (https://learn.microsoft.com/en-us/windows/win32/Intl/code-page-identifiers) .NET names.
   --  - For macOS and Linux/BSD, see libiconv library documentation and iconv --list for a list of supported
   --  encodings.
   function To_Multibyte_Char_Buffer
     (Self     : Godot.StringName;
      Encoding : Godot.GString := +"") return Godot.PackedByteArray;

   --  Decodes a hexadecimal string as a PackedByteArray.
   --
   --    var text = "hello world"
   --    var encoded = text.to_utf8_buffer().hex_encode() # outputs "68656c6c6f20776f726c64"
   --    print(encoded.hex_decode().get_string_from_utf8())
   function Hex_Decode (Self : Godot.StringName) return Godot.PackedByteArray;

   --  Returns the 32-bit hash value representing the string's contents.
   --  Note: Strings with equal hash values are not guaranteed to be the same, as a result of hash collisions. On
   --  the contrary, strings with different hash values are guaranteed to be different.
   function Hash (Self : Godot.StringName) return Long_Long_Integer;

   function "+" (Left : Godot.StringName; Right : Godot.GString) return Godot.GString;

   function "=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function "<" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function "<=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function ">" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function ">=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function "+" (Left : Godot.StringName; Right : Godot.StringName) return Godot.GString;

   --------------
   -- NodePath --
   --------------

   --  Constructs a NodePath from a String. The created path is absolute if prefixed with a slash (see
   --  Is_Absolute).
   --  The "subnames" optionally included after the path to the target node can point to properties, and can also
   --  be nested.
   --  The following strings can be valid node paths:
   --
   --    # Points to the Sprite2D node.
   --    "Level/RigidBody2D/Sprite2D"
   --
   --    # Points to the Sprite2D node and its "texture" resource.
   --    # get_node() would retrieve the Sprite2D, while get_node_and_resource()
   --    # would retrieve both the Sprite2D node and the "texture" resource.
   --    "Level/RigidBody2D/Sprite2D:texture"
   --
   --    # Points to the Sprite2D node and its "position" property.
   --    "Level/RigidBody2D/Sprite2D:position"
   --
   --    # Points to the Sprite2D node and the "x" component of its "position" property.
   --    "Level/RigidBody2D/Sprite2D:position:x"
   --
   --    # Points to the RigidBody2D node as an absolute path beginning from the SceneTree.
   --    "/root/Level/RigidBody2D"
   --
   --  Note: In GDScript, it's also possible to convert a constant string into a node path by prefixing it with
   --  ^. ^"path/to/node" is equivalent to NodePath("path/to/node").
   function To_NodePath (From : Godot.GString) return Godot.NodePath;

   --  Returns true if the node path is absolute. Unlike a relative path, an absolute path is represented by a
   --  leading slash character (/) and always begins from the SceneTree. It can be used to reliably access nodes
   --  from the root node (e.g. "/root/Global" if an autoload named "Global" exists).
   function Is_Absolute (Self : Godot.NodePath) return Boolean;

   --  Returns the number of node names in the path. Property subnames are not included.
   --  For example, "../RigidBody2D/Sprite2D:texture" contains 3 node names.
   function Get_Name_Count (Self : Godot.NodePath) return Long_Long_Integer;

   --  Returns the node name indicated by Idx, starting from 0. If Idx is out of bounds, an error is generated.
   --  See also Get_Subname_Count and Get_Name_Count.
   --
   --    var sprite_path = NodePath("../RigidBody2D/Sprite2D")
   --    print(sprite_path.get_name(0)) # Prints ".."
   --    print(sprite_path.get_name(1)) # Prints "RigidBody2D"
   --    print(sprite_path.get_name(2)) # Prints "Sprite"
   function Get_Name (Self : Godot.NodePath; Idx : Long_Long_Integer) return Godot.StringName;

   --  Returns the number of property names ("subnames") in the path. Each subname in the node path is listed
   --  after a colon character (:).
   --  For example, "Level/RigidBody2D/Sprite2D:texture:resource_name" contains 2 subnames.
   function Get_Subname_Count (Self : Godot.NodePath) return Long_Long_Integer;

   --  Returns the 32-bit hash value representing the node path's contents.
   --  Note: Node paths with equal hash values are not guaranteed to be the same, as a result of hash collisions.
   --  Node paths with different hash values are guaranteed to be different.
   function Hash (Self : Godot.NodePath) return Long_Long_Integer;

   --  Returns the property name indicated by Idx, starting from 0. If Idx is out of bounds, an error is
   --  generated. See also Get_Subname_Count.
   --
   --    var path_to_name = NodePath("Sprite2D:texture:resource_name")
   --    print(path_to_name.get_subname(0)) # Prints "texture"
   --    print(path_to_name.get_subname(1)) # Prints "resource_name"
   function Get_Subname (Self : Godot.NodePath; Idx : Long_Long_Integer) return Godot.StringName;

   --  Returns all node names concatenated with a slash character (/) as a single StringName.
   function Get_Concatenated_Names (Self : Godot.NodePath) return Godot.StringName;

   --  Returns all property subnames concatenated with a colon character (:) as a single StringName.
   --
   --    var node_path = ^"Sprite2D:texture:resource_name"
   --    print(node_path.get_concatenated_subnames()) # Prints "texture:resource_name"
   function Get_Concatenated_Subnames (Self : Godot.NodePath) return Godot.StringName;

   --  Returns the slice of the NodePath, from Begin_Value (inclusive) to End_Value (exclusive), as a new
   --  NodePath.
   --  The absolute value of Begin_Value and End_Value will be clamped to the sum of Get_Name_Count and
   --  Get_Subname_Count, so the default value for End_Value makes it slice to the end of the NodePath by default
   --  (i.e. path.slice(1) is a shorthand for path.slice(1, path.get_name_count() + path.get_subname_count())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the NodePath (i.e.
   --  path.slice(0, -2) is a shorthand for path.slice(0, path.get_name_count() + path.get_subname_count() - 2)).
   function Slice
     (Self        : Godot.NodePath;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.NodePath;

   --  Returns a copy of this node path with a colon character (:) prefixed, transforming it to a pure property
   --  path with no node names (relative to the current node).
   --
   --    # node_path points to the "x" property of the child node named "position".
   --    var node_path = ^"position:x"
   --
   --    # property_path points to the "position" in the "x" axis of this node.
   --    var property_path = node_path.get_as_property_path()
   --    print(property_path) # Prints ":position:x"
   function Get_As_Property_Path (Self : Godot.NodePath) return Godot.NodePath;

   --  Returns true if the node path has been constructed from an empty String ("").
   function Is_Empty (Self : Godot.NodePath) return Boolean;

   function "=" (Left : Godot.NodePath; Right : Godot.NodePath) return Boolean;

   ---------
   -- RID --
   ---------

   --  Returns true if the RID is not 0.
   function Is_Valid (Self : Godot.RID) return Boolean;

   --  Returns the ID of the referenced low-level resource.
   function Get_Id (Self : Godot.RID) return Long_Long_Integer;

   function "<" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   function "<=" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   function ">" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   function ">=" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   --------------
   -- Callable --
   --------------

   --  Creates a new Callable for the method named Method in the specified Object.
   --  Note: For methods of built-in Variant types, use Create instead.
   function To_Callable (Object : Godot.Wrapper'Class; Method : Godot.StringName) return Godot.Callable;

   --  Creates a new Callable for the method named Method in the specified Variant. To represent a method of a
   --  built-in Variant type, a custom callable is used (see Is_Custom). If Variant is Object, then a standard
   --  callable will be created instead.
   --  Note: This method is always necessary for the Dictionary type, as property syntax is used to access its
   --  entries. You may also use this method when Variant's type is not known in advance (for polymorphism).
   function Create (Variant_Value : Godot.Variant; Method : Godot.StringName) return Godot.Callable;

   --  Calls the method represented by this Callable. Unlike Call, this method expects all arguments to be
   --  contained inside the Arguments Array.
   function Callv (Self : Godot.Callable; Arguments : Godot.GArray) return Godot.Variant;

   --  Returns true if this Callable has no target to call the method on. Equivalent to callable == Callable().
   --  Note: This is not the same as not is_valid() and using not is_null() will not guarantee that this callable
   --  can be called. Use Is_Valid instead.
   function Is_Null (Self : Godot.Callable) return Boolean;

   --  Returns true if this Callable is a custom callable. Custom callables are used:
   --  - for binding/unbinding arguments (see Bind and Unbind);
   --  - for representing methods of built-in Variant types (see Create);
   --  - for representing global and lambda functions in GDScript;
   --  - for other purposes in the core, GDExtension, and C#.
   function Is_Custom (Self : Godot.Callable) return Boolean;

   --  Returns true if this Callable is a standard callable. This method is the opposite of Is_Custom. Returns
   --  false if this callable is a lambda function.
   function Is_Standard (Self : Godot.Callable) return Boolean;

   --  Returns true if the callable's object exists and has a valid method name assigned, or is a custom
   --  callable.
   function Is_Valid (Self : Godot.Callable) return Boolean;

   --  Returns the object on which this Callable is called.
   function Get_Object (Self : Godot.Callable) return Godot.Wrapper'Class;

   --  Returns the ID of this Callable's object (see Object.Get_Instance_Id).
   function Get_Object_Id (Self : Godot.Callable) return Long_Long_Integer;

   --  Returns the name of the method represented by this Callable. If the callable is a GDScript lambda
   --  function, returns the function's name or "<anonymous lambda>".
   function Get_Method (Self : Godot.Callable) return Godot.StringName;

   --  Returns the total number of arguments this Callable should take, including optional arguments. This means
   --  that any arguments bound with Bind are subtracted from the result, and any arguments unbound with Unbind
   --  are added to the result.
   function Get_Argument_Count (Self : Godot.Callable) return Long_Long_Integer;

   --  Returns the total amount of arguments bound via successive Bind or Unbind calls. This is the same as the
   --  size of the array returned by Get_Bound_Arguments. See Get_Bound_Arguments for details.
   --  Note: The Get_Bound_Arguments_Count and Get_Unbound_Arguments_Count methods can both return positive
   --  values.
   function Get_Bound_Arguments_Count (Self : Godot.Callable) return Long_Long_Integer;

   --  Returns the array of arguments bound via successive Bind or Unbind calls. These arguments will be added
   --  after the arguments passed to the call, from which Get_Unbound_Arguments_Count arguments on the right have
   --  been previously excluded.
   --
   --    func get_effective_arguments(callable, call_args):
   --        assert(call_args.size() - callable.get_unbound_arguments_count() >= 0)
   --        var result = call_args.slice(0, call_args.size() - callable.get_unbound_arguments_count())
   --        result.append_array(callable.get_bound_arguments())
   --        return result
   function Get_Bound_Arguments (Self : Godot.Callable) return Godot.GArray;

   --  Returns the total amount of arguments unbound via successive Bind or Unbind calls. See Get_Bound_Arguments
   --  for details.
   --  Note: The Get_Bound_Arguments_Count and Get_Unbound_Arguments_Count methods can both return positive
   --  values.
   function Get_Unbound_Arguments_Count (Self : Godot.Callable) return Long_Long_Integer;

   --  Returns the 32-bit hash value of this Callable's object.
   --  Note: Callables with equal content will always produce identical hash values. However, the reverse is not
   --  true. Returning identical hash values does not imply the callables are equal, because different callables
   --  can have identical hash values due to hash collisions. The engine uses a 32-bit hash algorithm for Hash.
   function Hash (Self : Godot.Callable) return Long_Long_Integer;

   --  Returns a copy of this Callable with one or more arguments bound, reading them from an array. When called,
   --  the bound arguments are passed after the arguments supplied by Call. See also Unbind.
   --  Note: When this method is chained with other similar methods, the order in which the argument list is
   --  modified is read from right to left.
   function Bindv (Self : in out Godot.Callable; Arguments : Godot.GArray) return Godot.Callable;

   --  Returns a copy of this Callable with a number of arguments unbound. In other words, when the new callable
   --  is called the last few arguments supplied by the user are ignored, according to Argcount. The remaining
   --  arguments are passed to the callable. This allows to use the original callable in a context that attempts
   --  to pass more arguments than this callable can handle, e.g. a signal with a fixed number of arguments. See
   --  also Bind.
   --  Note: When this method is chained with other similar methods, the order in which the argument list is
   --  modified is read from right to left.
   --
   --    func _ready():
   --        foo.unbind(1).call(1, 2) # Calls foo(1).
   --        foo.bind(3, 4).unbind(1).call(1, 2) # Calls foo(1, 3, 4), note that it does not change the arguments from b
   --  ind.
   function Unbind (Self : Godot.Callable; Argcount : Long_Long_Integer) return Godot.Callable;

   --  Calls the method represented by this Callable. Arguments can be passed and should match the method's
   --  signature.
   function Call (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   --  Calls the method represented by this Callable in deferred mode, i.e. at the end of the current frame.
   --  Arguments can be passed and should match the method's signature.
   --
   --    func _ready():
   --        grab_focus.call_deferred()
   --
   --  Note: Deferred calls are processed at idle time. Idle time happens mainly at the end of process and
   --  physics frames. In it, deferred calls will be run until there are none left, which means you can defer
   --  calls from other deferred calls and they'll still be run in the current idle time cycle. This means you
   --  should not call a method deferred from itself (or from a method called by it), as this causes infinite
   --  recursion the same way as if you had called the method directly.
   --  See also Object.Call_Deferred.
   procedure Call_Deferred (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Perform an RPC (Remote Procedure Call) on all connected peers. This is used for multiplayer and is
   --  normally not available, unless the function being called has been marked as RPC (using @GDScript.@rpc or
   --  Node.Rpc_Config). Calling this method on unsupported functions will result in an error. See Node.Rpc.
   procedure Rpc (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Perform an RPC (Remote Procedure Call) on a specific peer ID (see multiplayer documentation for
   --  reference). This is used for multiplayer and is normally not available unless the function being called
   --  has been marked as RPC (using @GDScript.@rpc or Node.Rpc_Config). Calling this method on unsupported
   --  functions will result in an error. See Node.Rpc_Id.
   procedure Rpc_Id
     (Self      : Godot.Callable;
      Peer_Id   : Long_Long_Integer;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Returns a copy of this Callable with one or more arguments bound. When called, the bound arguments are
   --  passed after the arguments supplied by Call. See also Unbind.
   --  Note: When this method is chained with other similar methods, the order in which the argument list is
   --  modified is read from right to left.
   function Bind (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Callable;

   function "=" (Left : Godot.Callable; Right : Godot.Callable) return Boolean;

   ------------
   -- Signal --
   ------------

   --  Creates a Signal object referencing a signal named Signal in the specified Object.
   function To_Signal (Object : Godot.Wrapper'Class; Signal : Godot.StringName) return Godot.Signal;

   --  Returns true if this Signal has no object and the signal name is empty. Equivalent to signal == Signal().
   function Is_Null (Self : Godot.Signal) return Boolean;

   --  Returns the object emitting this signal.
   function Get_Object (Self : Godot.Signal) return Godot.Wrapper'Class;

   --  Returns the ID of the object emitting this signal (see Object.Get_Instance_Id).
   function Get_Object_Id (Self : Godot.Signal) return Long_Long_Integer;

   --  Returns the name of this signal.
   function Get_Name (Self : Godot.Signal) return Godot.StringName;

   --  Connects this signal to the specified Callable. Optional Flags can be also added to configure the
   --  connection's behavior (see Object.ConnectFlags constants). You can provide additional arguments to the
   --  connected Callable by using Callable.Bind. Returns OK if the signal was successfully connected, or
   --  ERR_INVALID_PARAMETER if the Callable is null or invalid.
   --  A signal can only be connected once to the same Callable. If the signal is already connected, this method
   --  returns ERR_INVALID_PARAMETER and prints an error, unless the signal is connected with
   --  Object.CONNECT_REFERENCE_COUNTED. To prevent this, use Is_Connected first to check for existing
   --  connections.
   --
   --    for button in $Buttons.get_children():
   --        button.pressed.connect(_on_pressed.bind(button))
   --
   --    func _on_pressed(button):
   --        print(button.name, " was pressed")
   --
   --  Note: If the Callable's object is freed, the connection will be lost.
   function Connect
     (Self           : in out Godot.Signal;
      Callable_Value : Godot.Callable;
      Flags          : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Disconnects this signal from the specified Callable. If the connection does not exist, prints an error.
   --  Use Is_Connected to make sure that the connection exists.
   procedure Disconnect (Self : in out Godot.Signal; Callable_Value : Godot.Callable);

   --  Returns true if the specified Callable is connected to this signal.
   function Is_Connected (Self : Godot.Signal; Callable_Value : Godot.Callable) return Boolean;

   --  Returns an Array of connections for this signal. Each connection is represented as a Dictionary that
   --  contains three entries:
   --  - signal is a reference to this signal;
   --  - callable is a reference to the connected Callable;
   --  - flags is a combination of Object.ConnectFlags.
   function Get_Connections (Self : Godot.Signal) return Godot.GArray;

   --  Returns true if any Callable is connected to this signal.
   function Has_Connections (Self : Godot.Signal) return Boolean;

   --  Emits this signal. All Callables connected to this signal will be triggered. This method supports a
   --  variable number of arguments, so parameters can be passed as a comma separated list.
   procedure Emit (Self : Godot.Signal; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   function "=" (Left : Godot.Signal; Right : Godot.Signal) return Boolean;

   ----------------
   -- Dictionary --
   ----------------

   --  Creates a typed dictionary from the Base dictionary. A typed dictionary can only contain keys and values
   --  of the given types, or that inherit from the given classes, as described by this constructor's parameters.
   function To_Dictionary
     (Base             : Godot.Dictionary;
      Key_Type         : Long_Long_Integer;
      Key_Class_Name   : Godot.StringName;
      Key_Script       : Godot.Variant;
      Value_Type       : Long_Long_Integer;
      Value_Class_Name : Godot.StringName;
      Value_Script     : Godot.Variant) return Godot.Dictionary;

   --  Returns the number of entries in the dictionary. Empty dictionaries ({ }) always return 0. See also
   --  Is_Empty.
   function Size (Self : Godot.Dictionary) return Long_Long_Integer;

   --  Returns true if the dictionary is empty (its size is 0). See also Size.
   function Is_Empty (Self : Godot.Dictionary) return Boolean;

   --  Clears the dictionary, removing all entries from it.
   procedure Clear (Self : in out Godot.Dictionary);

   --  Assigns elements of another Dictionary into the dictionary. Resizes the dictionary to match Dictionary.
   --  Performs type conversions if the dictionary is typed.
   procedure Assign (Self : in out Godot.Dictionary; Dictionary_Value : Godot.Dictionary);

   --  Sorts the dictionary in ascending order, by key. The final order is dependent on the "less than" (<)
   --  comparison between keys.
   --
   --    var numbers = { "c": 2, "a": 0, "b": 1 }
   --    numbers.sort()
   --    print(numbers) # Prints { "a": 0, "b": 1, "c": 2 }
   --
   --  This method ensures that the dictionary's entries are ordered consistently when Keys or Values are called,
   --  or when the dictionary needs to be converted to a string through @GlobalScope.Str or JSON.Stringify.
   procedure Sort (Self : in out Godot.Dictionary);

   --  Adds entries from Dictionary to this dictionary. By default, duplicate keys are not copied over, unless
   --  Overwrite is true.
   --
   --    var dict = { "item": "sword", "quantity": 2 }
   --    var other_dict = { "quantity": 15, "color": "silver" }
   --
   --    # Overwriting of existing keys is disabled by default.
   --    dict.merge(other_dict)
   --    print(dict)  # { "item": "sword", "quantity": 2, "color": "silver" }
   --
   --    # With overwriting of existing keys enabled.
   --    dict.merge(other_dict, true)
   --    print(dict)  # { "item": "sword", "quantity": 15, "color": "silver" }
   --
   --  Note: Merge is not recursive. Nested dictionaries are considered as keys that can be overwritten or not
   --  depending on the value of Overwrite, but they will never be merged together.
   procedure Merge
     (Self             : in out Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Overwrite        : Boolean := False);

   --  Returns a copy of this dictionary merged with the other Dictionary. By default, duplicate keys are not
   --  copied over, unless Overwrite is true. See also Merge.
   --  This method is useful for quickly making dictionaries with default values:
   --
   --    var base = { "fruit": "apple", "vegetable": "potato" }
   --    var extra = { "fruit": "orange", "dressing": "vinegar" }
   --    # Prints { "fruit": "orange", "vegetable": "potato", "dressing": "vinegar" }
   --    print(extra.merged(base))
   --    # Prints { "fruit": "apple", "vegetable": "potato", "dressing": "vinegar" }
   --    print(extra.merged(base, true))
   function Merged
     (Self             : Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Overwrite        : Boolean := False) return Godot.Dictionary;

   --  Returns true if the dictionary contains an entry with the given Key.
   --
   --    var my_dict = {
   --        "Godot" : 4,
   --        210 : null,
   --    }
   --
   --    print(my_dict.has("Godot")) # Prints true
   --    print(my_dict.has(210))     # Prints true
   --    print(my_dict.has(4))       # Prints false
   --
   --  In GDScript, this is equivalent to the in operator:
   --
   --    if "Godot" in { "Godot": 4 }:
   --        print("The key is here!") # Will be printed.
   --
   --  Note: This method returns true as long as the Key exists, even if its corresponding value is null.
   function Has (Self : Godot.Dictionary; Key : Godot.Variant) return Boolean;

   --  Returns true if the dictionary contains all keys in the given Keys array.
   --
   --    var data = { "width": 10, "height": 20 }
   --    data.has_all(["height", "width"]) # Returns true
   function Has_All (Self : Godot.Dictionary; Keys : Godot.GArray) return Boolean;

   --  Finds and returns the first key whose associated value is equal to Value, or null if it is not found.
   --  Note: null is also a valid key. If inside the dictionary, Find_Key may give misleading results.
   function Find_Key (Self : Godot.Dictionary; Value : Godot.Variant) return Godot.Variant;

   --  Removes the dictionary entry by key, if it exists. Returns true if the given Key existed in the
   --  dictionary, otherwise false.
   --  Note: Do not erase entries while iterating over the dictionary. You can iterate over the Keys array
   --  instead.
   function Erase (Self : in out Godot.Dictionary; Key : Godot.Variant) return Boolean;

   --  Returns a hashed 32-bit integer value representing the dictionary contents.
   --
   --    var dict1 = { "A": 10, "B": 2 }
   --    var dict2 = { "A": 10, "B": 2 }
   --
   --    print(dict1.hash() == dict2.hash()) # Prints true
   --
   --  Note: Dictionaries with the same entries but in a different order will not have the same hash.
   --  Note: Dictionaries with equal hash values are not guaranteed to be the same, because of hash collisions.
   --  On the contrary, dictionaries with different hash values are guaranteed to be different.
   function Hash (Self : Godot.Dictionary) return Long_Long_Integer;

   --  Returns the list of keys in the dictionary.
   function Keys (Self : Godot.Dictionary) return Godot.GArray;

   --  Returns the list of values in this dictionary.
   function Values (Self : Godot.Dictionary) return Godot.GArray;

   --  Returns a new copy of the dictionary.
   --  By default, a shallow copy is returned: all nested Array, Dictionary, and Resource keys and values are
   --  shared with the original dictionary. Modifying any of those in one dictionary will also affect them in the
   --  other.
   --  If Deep is true, a deep copy is returned: all nested arrays and dictionaries are also duplicated
   --  (recursively). Any Resource is still shared with the original dictionary, though.
   function Duplicate (Self : Godot.Dictionary; Deep : Boolean := False) return Godot.Dictionary;

   --  Duplicates this dictionary, deeply, like Duplicate when passing true, with extra control over how
   --  subresources are handled.
   --  Deep_Subresources_Mode must be one of the values from Resource.DeepDuplicateMode. By default, only
   --  internal resources will be duplicated (recursively).
   function Duplicate_Deep
     (Self                   : Godot.Dictionary;
      Deep_Subresources_Mode : Long_Long_Integer := 1) return Godot.Dictionary;

   --  Returns the corresponding value for the given Key in the dictionary. If the Key does not exist, returns
   --  Default, or null if the parameter is omitted.
   --  Note: If the Default argument is computationally expensive or has unwanted side effects, consider using
   --  the Has method instead:
   --
   --    # Always calls `expensive_function()`.
   --    dict.get("key", expensive_function())
   --    # Calls `expensive_function()` only if the key does not exist.
   --    dict.get("key") if dict.has("key") else expensive_function()
   function Get
     (Self    : Godot.Dictionary;
      Key     : Godot.Variant;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   --  Gets a value and ensures the key is set. If the Key exists in the dictionary, this behaves like Get.
   --  Otherwise, the Default value is inserted into the dictionary and returned.
   function Get_Or_Add
     (Self    : in out Godot.Dictionary;
      Key     : Godot.Variant;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   --  Sets the value of the element at the given Key to the given Value. Returns true if the value is set
   --  successfully. Fails and returns false if the dictionary is read-only, or if Key and Value don't match the
   --  dictionary's types. This is the same as using the [] operator (dict[key] = value).
   function Set
     (Self  : in out Godot.Dictionary;
      Key   : Godot.Variant;
      Value : Godot.Variant) return Boolean;

   --  Returns true if the dictionary is typed. Typed dictionaries can only store keys/values of their associated
   --  type and provide type safety for the [] operator. Methods of typed dictionary still return Variant.
   function Is_Typed (Self : Godot.Dictionary) return Boolean;

   --  Returns true if the dictionary's keys are typed.
   function Is_Typed_Key (Self : Godot.Dictionary) return Boolean;

   --  Returns true if the dictionary's values are typed.
   function Is_Typed_Value (Self : Godot.Dictionary) return Boolean;

   --  Returns true if the dictionary is typed the same as Dictionary.
   function Is_Same_Typed (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean;

   --  Returns true if the dictionary's keys are typed the same as Dictionary's keys.
   function Is_Same_Typed_Key (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean;

   --  Returns true if the dictionary's values are typed the same as Dictionary's values.
   function Is_Same_Typed_Value (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean;

   --  Returns the built-in Variant type of the typed dictionary's keys as a Variant.Type constant. If the keys
   --  are not typed, returns TYPE_NIL. See also Is_Typed_Key.
   function Get_Typed_Key_Builtin (Self : Godot.Dictionary) return Long_Long_Integer;

   --  Returns the built-in Variant type of the typed dictionary's values as a Variant.Type constant. If the
   --  values are not typed, returns TYPE_NIL. See also Is_Typed_Value.
   function Get_Typed_Value_Builtin (Self : Godot.Dictionary) return Long_Long_Integer;

   --  Returns the built-in class name of the typed dictionary's keys, if the built-in Variant type is
   --  TYPE_OBJECT. Otherwise, returns an empty StringName. See also Is_Typed_Key and Object.Get_Class.
   function Get_Typed_Key_Class_Name (Self : Godot.Dictionary) return Godot.StringName;

   --  Returns the built-in class name of the typed dictionary's values, if the built-in Variant type is
   --  TYPE_OBJECT. Otherwise, returns an empty StringName. See also Is_Typed_Value and Object.Get_Class.
   function Get_Typed_Value_Class_Name (Self : Godot.Dictionary) return Godot.StringName;

   --  Returns the Script instance associated with this typed dictionary's keys, or null if it does not exist.
   --  See also Is_Typed_Key.
   function Get_Typed_Key_Script (Self : Godot.Dictionary) return Godot.Variant;

   --  Returns the Script instance associated with this typed dictionary's values, or null if it does not exist.
   --  See also Is_Typed_Value.
   function Get_Typed_Value_Script (Self : Godot.Dictionary) return Godot.Variant;

   --  Makes the dictionary read-only, i.e. disables modification of the dictionary's contents. Does not apply to
   --  nested content, e.g. content of nested dictionaries.
   procedure Make_Read_Only (Self : in out Godot.Dictionary);

   --  Returns true if the dictionary is read-only. See Make_Read_Only. Dictionaries are automatically read-only
   --  if declared with const keyword.
   function Is_Read_Only (Self : Godot.Dictionary) return Boolean;

   --  Returns true if the two dictionaries contain the same keys and values, inner Dictionary and Array keys and
   --  values are compared recursively.
   function Recursive_Equal
     (Self             : Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Recursion_Count  : Long_Long_Integer) return Boolean;

   function "=" (Left : Godot.Dictionary; Right : Godot.Dictionary) return Boolean;

   ------------
   -- GArray --
   ------------

   --  Creates a typed array from the Base array. A typed array can only contain elements of the given type, or
   --  that inherit from the given class, as described by this constructor's parameters:
   --  - Type_Value is the built-in Variant type, as one the Variant.Type constants.
   --  - Class_Name is the built-in class name (see Object.Get_Class).
   --  - Script is the associated script. It must be a Script instance or null.
   --  If Type_Value is not TYPE_OBJECT, Class_Name must be an empty StringName and Script must be null.
   --
   --    class_name Sword
   --    extends Node
   --
   --    class Stats:
   --        pass
   --
   --    func _ready():
   --        var a = Array([], TYPE_INT, "", null)               # Array[int]
   --        var b = Array([], TYPE_OBJECT, "Node", null)        # Array[Node]
   --        var c = Array([], TYPE_OBJECT, "Node", Sword)       # Array[Sword]
   --        var d = Array([], TYPE_OBJECT, "RefCounted", Stats) # Array[Stats]
   --
   --  The Base array's elements are converted when necessary. If this is not possible or Base is already typed,
   --  this constructor fails and returns an empty Array.
   --  In GDScript, this constructor is usually not necessary, as it is possible to create a typed array through
   --  static typing:
   --
   --    var numbers: Array[float] = []
   --    var children: Array[Node] = [$Node, $Sprite2D, $RigidBody3D]
   --
   --    var integers: Array[int] = [0.2, 4.5, -2.0]
   --    print(integers) # Prints [0, 4, -2]
   function To_GArray
     (Base       : Godot.GArray;
      Type_Value : Long_Long_Integer;
      Class_Name : Godot.StringName;
      Script     : Godot.Variant) return Godot.GArray;

   --  Constructs an array from a PackedByteArray.
   function To_GArray (From : Godot.PackedByteArray) return Godot.GArray;

   --  Constructs an array from a PackedInt32Array.
   function To_GArray (From : Godot.PackedInt32Array) return Godot.GArray;

   --  Constructs an array from a PackedInt64Array.
   function To_GArray (From : Godot.PackedInt64Array) return Godot.GArray;

   --  Constructs an array from a PackedFloat32Array.
   function To_GArray (From : Godot.PackedFloat32Array) return Godot.GArray;

   --  Constructs an array from a PackedFloat64Array.
   function To_GArray (From : Godot.PackedFloat64Array) return Godot.GArray;

   --  Constructs an array from a PackedStringArray.
   function To_GArray (From : Godot.PackedStringArray) return Godot.GArray;

   --  Constructs an array from a PackedVector2Array.
   function To_GArray (From : Godot.PackedVector2Array) return Godot.GArray;

   --  Constructs an array from a PackedVector3Array.
   function To_GArray (From : Godot.PackedVector3Array) return Godot.GArray;

   --  Constructs an array from a PackedColorArray.
   function To_GArray (From : Godot.PackedColorArray) return Godot.GArray;

   --  Constructs an array from a PackedVector4Array.
   function To_GArray (From : Godot.PackedVector4Array) return Godot.GArray;

   --  Returns the number of elements in the array. Empty arrays ([]) always return 0. See also Is_Empty.
   function Size (Self : Godot.GArray) return Long_Long_Integer;

   --  Returns true if the array is empty ([]). See also Size.
   function Is_Empty (Self : Godot.GArray) return Boolean;

   --  Removes all elements from the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.GArray);

   --  Returns a hashed 32-bit integer value representing the array and its contents.
   --  Note: Arrays with equal hash values are not guaranteed to be the same, as a result of hash collisions. On
   --  the contrary, arrays with different hash values are guaranteed to be different.
   function Hash (Self : Godot.GArray) return Long_Long_Integer;

   --  Assigns elements of another Array_Value into the array. Resizes the array to match Array_Value. Performs
   --  type conversions if the array is typed.
   procedure Assign (Self : in out Godot.GArray; Array_Value : Godot.GArray);

   --  Returns the element at the given Index in the array. If Index is out-of-bounds or negative, this method
   --  fails and returns null.
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.GArray; Index : Long_Long_Integer) return Godot.Variant;

   --  Sets the value of the element at the given Index to the given Value. This will not change the size of the
   --  array, it only changes the value at an index already in the array. This is the same as using the []
   --  operator (array[index] = value).
   procedure Set
     (Self  : in out Godot.GArray;
      Index : Long_Long_Integer;
      Value : Godot.Variant);

   --  Appends an element at the end of the array. See also Push_Front.
   procedure Push_Back (Self : in out Godot.GArray; Value : Godot.Variant);

   --  Adds an element at the beginning of the array. See also Push_Back.
   --  Note: This method shifts every other element's index forward, which may have a noticeable performance
   --  cost, especially on larger arrays.
   procedure Push_Front (Self : in out Godot.GArray; Value : Godot.Variant);

   --  Appends Value at the end of the array (alias of Push_Back).
   procedure Append (Self : in out Godot.GArray; Value : Godot.Variant);

   --  Appends another Array_Value at the end of this array.
   --
   --    var numbers = [1, 2, 3]
   --    var extra = [4, 5, 6]
   --    numbers.append_array(extra)
   --    print(numbers) # Prints [1, 2, 3, 4, 5, 6]
   procedure Append_Array (Self : in out Godot.GArray; Array_Value : Godot.GArray);

   --  Sets the array's number of elements to Size. If Size is smaller than the array's current size, the
   --  elements at the end are removed. If Size is greater, new default elements (usually null) are added,
   --  depending on the array's type.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_LOCKED if the
   --  array is read-only, ERR_INVALID_PARAMETER if the size is negative, or ERR_OUT_OF_MEMORY if allocations
   --  fail. Use Size to find the actual size of the array after resize.
   --  Note: Calling this method once and assigning the new values is faster than calling Append for every new
   --  element.
   function Resize (Self : in out Godot.GArray; Size : Long_Long_Integer) return Long_Long_Integer;

   --  Inserts a new element (Value) at a given index (Position) in the array. Position should be between 0 and
   --  the array's Size. If negative, Position is considered relative to the end of the array.
   --  Returns OK on success, or one of the other Error constants if this method fails.
   --  Note: Every element's index after Position needs to be shifted forward, which may have a noticeable
   --  performance cost, especially on larger arrays.
   function Insert
     (Self     : in out Godot.GArray;
      Position : Long_Long_Integer;
      Value    : Godot.Variant) return Long_Long_Integer;

   --  Removes the element from the array at the given index (Position). If the index is out of bounds, this
   --  method fails. If the index is negative, Position is considered relative to the end of the array.
   --  If you need to return the removed element, use Pop_At. To remove an element by value, use Erase instead.
   --  Note: This method shifts every element's index after Position back, which may have a noticeable
   --  performance cost, especially on larger arrays.
   procedure Remove_At (Self : in out Godot.GArray; Position : Long_Long_Integer);

   --  Assigns the given Value to all elements in the array.
   --  This method can often be combined with Resize to create an array with a given size and initialized
   --  elements:
   --
   --    var array = []
   --    array.resize(5)
   --    array.fill(2)
   --    print(array) # Prints [2, 2, 2, 2, 2]
   --
   --  Note: If Value is a Variant passed by reference (Object-derived, Array, Dictionary, etc.), the array will
   --  be filled with references to the same Value, which are not duplicates.
   procedure Fill (Self : in out Godot.GArray; Value : Godot.Variant);

   --  Finds and removes the first occurrence of Value from the array. If Value does not exist in the array,
   --  nothing happens. To remove an element by index, use Remove_At instead.
   --  Note: This method shifts every element's index after the removed Value back, which may have a noticeable
   --  performance cost, especially on larger arrays.
   --  Note: Erasing elements while iterating over arrays is not supported and will result in unpredictable
   --  behavior.
   procedure Erase (Self : in out Godot.GArray; Value : Godot.Variant);

   --  Returns the first element of the array. If the array is empty, fails and returns null. See also Back.
   --  Note: Unlike with the [] operator (array[0]), an error is generated without stopping project execution.
   function Front (Self : Godot.GArray) return Godot.Variant;

   --  Returns the last element of the array. If the array is empty, fails and returns null. See also Front.
   --  Note: Unlike with the [] operator (array[-1]), an error is generated without stopping project execution.
   function Back (Self : Godot.GArray) return Godot.Variant;

   --  Returns a random element from the array. Generates an error and returns null if the array is empty.
   --
   --    # May print 1, 2, 3.25, or "Hi".
   --    print([1, 2, 3.25, "Hi"].pick_random())
   --
   --  Note: Like many similar functions in the engine (such as @GlobalScope.Randi or Shuffle), this method uses
   --  a common, global random seed. To get a predictable outcome from this method, see @GlobalScope.Seed.
   function Pick_Random (Self : Godot.GArray) return Godot.Variant;

   --  Returns the index of the first occurrence of What in this array, or -1 if there are none. The search's
   --  start can be specified with From, continuing to the end of the array.
   --  Note: If you just want to know whether the array contains What, use Has (Contains in C#). In GDScript, you
   --  may also use the in operator.
   --  Note: For performance reasons, the search is affected by What's Variant.Type. For example, 7 (int) and 7.0
   --  (float) are not considered equal for this method.
   function Find
     (Self : Godot.GArray;
      What : Godot.Variant;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the index of the first element in the array that causes Callable to return true, or -1 if there
   --  are none. The search's start can be specified with From, continuing to the end of the array.
   --  Callable takes an element of the array and returns a bool.
   --  Note: If you just want to know whether the array contains anything that satisfies Callable, use Any.
   --
   --    func is_even(number):
   --        return number % 2 == 0
   --
   --    func _ready():
   --        print([1, 3, 4, 7].find_custom(is_even.bind())) # Prints 2
   --
   --    # Another example using `bind()` to pass an additional parameter:
   --    func is_specific_number(number, expected):
   --        return number == expected
   --
   --    func _ready():
   --        print([1, 3, 4, 7].find_custom(is_specific_number.bind(4))) # Prints 2
   function Find_Custom
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      From           : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Returns the index of the last occurrence of What in this array, or -1 if there are none. The search's
   --  start can be specified with From, continuing to the beginning of the array. This method is the reverse of
   --  Find.
   function Rfind
     (Self : Godot.GArray;
      What : Godot.Variant;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the index of the last element of the array that causes Callable to return true, or -1 if there are
   --  none. The search's start can be specified with From, continuing to the beginning of the array. This method
   --  is the reverse of Find_Custom.
   function Rfind_Custom
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      From           : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   --  To count how many elements in an array satisfy a condition, see Reduce.
   function Count (Self : Godot.GArray; Value : Godot.Variant) return Long_Long_Integer;

   --  Returns true if the array contains the given Value.
   --
   --    print(["inside", 7].has("inside"))  # Prints true
   --    print(["inside", 7].has("outside")) # Prints false
   --    print(["inside", 7].has(7))         # Prints true
   --    print(["inside", 7].has("7"))       # Prints false
   --
   --  In GDScript, this is equivalent to the in operator:
   --
   --    if 4 in [2, 4, 6, 8]:
   --        print("4 is here!") # Will be printed.
   --
   --  Note: For performance reasons, the search is affected by the Value's Variant.Type. For example, 7 (int)
   --  and 7.0 (float) are not considered equal for this method.
   function Has (Self : Godot.GArray; Value : Godot.Variant) return Boolean;

   --  Removes and returns the last element of the array. Returns null if the array is empty, without generating
   --  an error. See also Pop_Front.
   function Pop_Back (Self : in out Godot.GArray) return Godot.Variant;

   --  Removes and returns the first element of the array. Returns null if the array is empty, without generating
   --  an error. See also Pop_Back.
   --  Note: This method shifts every other element's index back, which may have a noticeable performance cost,
   --  especially on larger arrays.
   function Pop_Front (Self : in out Godot.GArray) return Godot.Variant;

   --  Removes and returns the element of the array at index Position. If negative, Position is considered
   --  relative to the end of the array. Returns null if the array is empty. If Position is out of bounds, an
   --  error message is also generated.
   --  Note: This method shifts every element's index after Position back, which may have a noticeable
   --  performance cost, especially on larger arrays.
   function Pop_At (Self : in out Godot.GArray; Position : Long_Long_Integer) return Godot.Variant;

   --  Sorts the array in ascending order. The final order is dependent on the "less than" (<) comparison between
   --  elements.
   --
   --    var numbers = [10, 5, 2.5, 8]
   --    numbers.sort()
   --    print(numbers) # Prints [2.5, 5, 8, 10]
   --
   --  Note: The sorting algorithm used is not stable
   --  (https://en.wikipedia.org/wiki/Sorting_algorithm#Stability). This means that equivalent elements (such as
   --  2 and 2.0) may have their order changed when calling Sort.
   procedure Sort (Self : in out Godot.GArray);

   --  Sorts the array using a custom Callable.
   --  Func is called as many times as necessary, receiving two array elements as arguments. The function should
   --  return true if the first element should be moved before the second one, otherwise it should return false.
   --
   --    func sort_ascending(a, b):
   --        if a[1] < b[1]:
   --            return true
   --        return false
   --
   --    func _ready():
   --        var my_items = [["Tomato", 5], ["Apple", 9], ["Rice", 4]]
   --        my_items.sort_custom(sort_ascending)
   --        print(my_items) # Prints [["Rice", 4], ["Tomato", 5], ["Apple", 9]]
   --
   --        # Sort descending, using a lambda function.
   --        my_items.sort_custom(func(a, b): return a[1] > b[1])
   --        print(my_items) # Prints [["Apple", 9], ["Tomato", 5], ["Rice", 4]]
   --
   --  It may also be necessary to use this method to sort strings by natural order, with
   --  String.Naturalnocasecmp_To, as in the following example:
   --
   --    var files = ["newfile1", "newfile2", "newfile10", "newfile11"]
   --    files.sort_custom(func(a, b): return a.naturalnocasecmp_to(b) < 0)
   --    print(files) # Prints ["newfile1", "newfile2", "newfile10", "newfile11"]
   --
   --  Note: In C#, this method is not supported.
   --  Note: The sorting algorithm used is not stable
   --  (https://en.wikipedia.org/wiki/Sorting_algorithm#Stability). This means that values considered equal may
   --  have their order changed when calling this method.
   --  Note: You should not randomize the return value of Func, as the heapsort algorithm expects a consistent
   --  result. Randomizing the return value will result in unexpected behavior.
   procedure Sort_Custom (Self : in out Godot.GArray; Func : Godot.Callable);

   --  Shuffles all elements of the array in a random order.
   --  Note: Like many similar functions in the engine (such as @GlobalScope.Randi or Pick_Random), this method
   --  uses a common, global random seed. To get a predictable outcome from this method, see @GlobalScope.Seed.
   procedure Shuffle (Self : in out Godot.GArray);

   --  Returns the index of Value in the sorted array. If it cannot be found, returns where Value should be
   --  inserted to keep the array sorted. The algorithm used is binary search
   --  (https://en.wikipedia.org/wiki/Binary_search_algorithm).
   --  If Before is true (as by default), the returned index comes before all existing elements equal to Value in
   --  the array.
   --
   --    var numbers = [2, 4, 8, 10]
   --    var idx = numbers.bsearch(7)
   --
   --    numbers.insert(idx, 7)
   --    print(numbers) # Prints [2, 4, 7, 8, 10]
   --
   --    var fruits = ["Apple", "Lemon", "Lemon", "Orange"]
   --    print(fruits.bsearch("Lemon", true))  # Prints 1, points at the first "Lemon".
   --    print(fruits.bsearch("Lemon", false)) # Prints 3, points at "Orange".
   --
   --  Note: Calling Bsearch on an unsorted array will result in unexpected behavior. Use Sort before calling
   --  this method.
   function Bsearch
     (Self   : Godot.GArray;
      Value  : Godot.Variant;
      Before : Boolean := True) return Long_Long_Integer;

   --  Returns the index of Value in the sorted array. If it cannot be found, returns where Value should be
   --  inserted to keep the array sorted (using Func for the comparisons). The algorithm used is binary search
   --  (https://en.wikipedia.org/wiki/Binary_search_algorithm).
   --  Similar to Sort_Custom, Func is called as many times as necessary, receiving one array element and Value
   --  as arguments. The function should return true if the array element should be behind Value, otherwise it
   --  should return false.
   --  If Before is true (as by default), the returned index comes before all existing elements equal to Value in
   --  the array.
   --
   --    func sort_by_amount(a, b):
   --        if a[1] < b[1]:
   --            return true
   --        return false
   --
   --    func _ready():
   --        var my_items = [["Tomato", 2], ["Kiwi", 5], ["Rice", 9]]
   --
   --        var apple = ["Apple", 5]
   --        # "Apple" is inserted before "Kiwi".
   --        my_items.insert(my_items.bsearch_custom(apple, sort_by_amount, true), apple)
   --
   --        var banana = ["Banana", 5]
   --        # "Banana" is inserted after "Kiwi".
   --        my_items.insert(my_items.bsearch_custom(banana, sort_by_amount, false), banana)
   --
   --        # Prints [["Tomato", 2], ["Apple", 5], ["Kiwi", 5], ["Banana", 5], ["Rice", 9]]
   --        print(my_items)
   --
   --  Note: Calling Bsearch_Custom on an unsorted array will result in unexpected behavior. Use Sort_Custom with
   --  Func before calling this method.
   function Bsearch_Custom
     (Self   : Godot.GArray;
      Value  : Godot.Variant;
      Func   : Godot.Callable;
      Before : Boolean := True) return Long_Long_Integer;

   --  Reverses the order of all elements in the array.
   procedure Reverse_Value (Self : in out Godot.GArray);

   --  Returns a new copy of the array.
   --  By default, a shallow copy is returned: all nested Array, Dictionary, and Resource elements are shared
   --  with the original array. Modifying any of those in one array will also affect them in the other.
   --  If Deep is true, a deep copy is returned: all nested arrays and dictionaries are also duplicated
   --  (recursively). Any Resource is still shared with the original array, though.
   function Duplicate (Self : Godot.GArray; Deep : Boolean := False) return Godot.GArray;

   --  Duplicates this array, deeply, like Duplicate when passing true, with extra control over how subresources
   --  are handled.
   --  Deep_Subresources_Mode must be one of the values from Resource.DeepDuplicateMode. By default, only
   --  internal resources will be duplicated (recursively).
   function Duplicate_Deep (Self : Godot.GArray; Deep_Subresources_Mode : Long_Long_Integer := 1) return Godot.GArray;

   --  Returns a new Array containing this array's elements, from index Begin_Value (inclusive) to End_Value
   --  (exclusive), every Step elements.
   --  If either Begin_Value or End_Value are negative, their value is relative to the end of the array.
   --  If Step is negative, this method iterates through the array in reverse, returning a slice ordered
   --  backwards. For this to work, Begin_Value must be greater than End_Value.
   --  If Deep is true, all nested Array and Dictionary elements in the slice are duplicated from the original,
   --  recursively. See also Duplicate.
   --
   --    var letters = ["A", "B", "C", "D", "E", "F"]
   --
   --    print(letters.slice(0, 2))  # Prints ["A", "B"]
   --    print(letters.slice(2, -2)) # Prints ["C", "D"]
   --    print(letters.slice(-2, 6)) # Prints ["E", "F"]
   --
   --    print(letters.slice(0, 6, 2))  # Prints ["A", "C", "E"]
   --    print(letters.slice(4, 1, -1)) # Prints ["E", "D", "C"]
   function Slice
     (Self        : Godot.GArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647;
      Step        : Long_Long_Integer := 1;
      Deep        : Boolean := False) return Godot.GArray;

   --  Calls the given Callable on each element in the array and returns a new, filtered Array.
   --  The Callable receives one of the array elements as an argument, and should return true to add the element
   --  to the filtered array, or false to exclude it.
   --
   --    func is_even(number):
   --        return number % 2 == 0
   --
   --    func _ready():
   --        print([1, 4, 5, 8].filter(is_even)) # Prints [4, 8]
   --
   --        # Same as above, but using a lambda function.
   --        print([1, 4, 5, 8].filter(func(number): return number % 2 == 0))
   --
   --  See also Any, All_Value, Map and Reduce.
   function Filter (Self : Godot.GArray; Callable_Value : Godot.Callable) return Godot.GArray;

   --  Calls the given Callable for each element in the array and returns a new array filled with values returned
   --  by the Callable.
   --  The Callable should take one Variant parameter (the current array element) and can return any Variant.
   --
   --    func double(number):
   --        return number * 2
   --
   --    func _ready():
   --        print([1, 2, 3].map(double)) # Prints [2, 4, 6]
   --
   --        # Same as above, but using a lambda function.
   --        print([1, 2, 3].map(func(element): return element * 2))
   --
   --  See also Filter, Reduce, Any and All_Value.
   function Map (Self : Godot.GArray; Callable_Value : Godot.Callable) return Godot.GArray;

   --  Calls the given Callable for each element in array, accumulates the result in Accum, then returns it.
   --  The Callable takes two arguments: the current value of Accum and the current array element. If Accum is
   --  null (as by default), the iteration will start from the second element, with the first one used as initial
   --  value of Accum.
   --
   --    func sum(accum, number):
   --        return accum + number
   --
   --    func _ready():
   --        print([1, 2, 3].reduce(sum, 0))  # Prints 6
   --        print([1, 2, 3].reduce(sum, 10)) # Prints 16
   --
   --        # Same as above, but using a lambda function.
   --        print([1, 2, 3].reduce(func(accum, number): return accum + number, 10))
   --
   --  If Max is not desirable, this method may also be used to implement a custom comparator:
   --
   --    func _ready():
   --        var arr = [Vector2i(5, 0), Vector2i(3, 4), Vector2i(1, 2)]
   --
   --        var longest_vec = arr.reduce(func(max, vec): return vec if is_length_greater(vec, max) else max)
   --        print(longest_vec) # Prints (3, 4)
   --
   --    func is_length_greater(a, b):
   --        return a.length() > b.length()
   --
   --  This method can also be used to count how many elements in an array satisfy a certain condition, similar
   --  to Count:
   --
   --    func is_even(number):
   --        return number % 2 == 0
   --
   --    func _ready():
   --        var arr = [1, 2, 3, 4, 5]
   --        # If the current element is even, increment count, otherwise leave count the same.
   --        var even_count = arr.reduce(func(count, next): return count + 1 if is_even(next) else count, 0)
   --        print(even_count) # Prints 2
   --
   --  See also Map, Filter, Any, and All_Value.
   function Reduce
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      Accum          : Godot.Variant := Godot.NIL) return Godot.Variant;

   --  Calls the given Callable on each element in the array and returns true if the Callable returns true for
   --  one or more elements in the array. If the Callable returns false for all elements in the array, this
   --  method returns false.
   --  The Callable should take one Variant parameter (the current array element) and return a bool.
   --
   --    func greater_than_5(number):
   --        return number > 5
   --
   --    func _ready():
   --        print([6, 10, 6].any(greater_than_5)) # Prints true (3 elements evaluate to true).
   --        print([4, 10, 4].any(greater_than_5)) # Prints true (1 elements evaluate to true).
   --        print([4, 4, 4].any(greater_than_5))  # Prints false (0 elements evaluate to true).
   --        print([].any(greater_than_5))         # Prints false (0 elements evaluate to true).
   --
   --        # Same as the first line above, but using a lambda function.
   --        print([6, 10, 6].any(func(number): return number > 5)) # Prints true
   --
   --  See also All_Value, Filter, Map and Reduce.
   --  Note: Unlike relying on the size of an array returned by Filter, this method will return as early as
   --  possible to improve performance (especially with large arrays).
   --  Note: For an empty array, this method always returns false.
   function Any (Self : Godot.GArray; Callable_Value : Godot.Callable) return Boolean;

   --  Calls the given Callable on each element in the array and returns true if the Callable returns true for
   --  all elements in the array. If the Callable returns false for one array element or more, this method
   --  returns false.
   --  The Callable should take one Variant parameter (the current array element) and return a bool.
   --
   --    func greater_than_5(number):
   --        return number > 5
   --
   --    func _ready():
   --        print([6, 10, 6].all(greater_than_5)) # Prints true (3/3 elements evaluate to true).
   --        print([4, 10, 4].all(greater_than_5)) # Prints false (1/3 elements evaluate to true).
   --        print([4, 4, 4].all(greater_than_5))  # Prints false (0/3 elements evaluate to true).
   --        print([].all(greater_than_5))         # Prints true (0/0 elements evaluate to true).
   --
   --        # Same as the first line above, but using a lambda function.
   --        print([6, 10, 6].all(func(element): return element > 5)) # Prints true
   --
   --  See also Any, Filter, Map and Reduce.
   --  Note: Unlike relying on the size of an array returned by Filter, this method will return as early as
   --  possible to improve performance (especially with large arrays).
   --  Note: For an empty array, this method always (https://en.wikipedia.org/wiki/Vacuous_truth) returns true.
   function All_Value (Self : Godot.GArray; Callable_Value : Godot.Callable) return Boolean;

   --  Returns the maximum value contained in the array, if all elements can be compared. Otherwise, returns
   --  null. See also Min.
   --  To find the maximum value using a custom comparator, you can use Reduce.
   function Max (Self : Godot.GArray) return Godot.Variant;

   --  Returns the minimum value contained in the array, if all elements can be compared. Otherwise, returns
   --  null. See also Max.
   function Min (Self : Godot.GArray) return Godot.Variant;

   --  Returns true if the array is typed. Typed arrays can only contain elements of a specific type, as defined
   --  by the typed array constructor. The methods of a typed array are still expected to return a generic
   --  Variant.
   --  In GDScript, it is possible to define a typed array with static typing:
   --
   --    var numbers: Array[float] = [0.2, 4.2, -2.0]
   --    print(numbers.is_typed()) # Prints true
   function Is_Typed (Self : Godot.GArray) return Boolean;

   --  Returns true if this array is typed the same as the given Array_Value. See also Is_Typed.
   function Is_Same_Typed (Self : Godot.GArray; Array_Value : Godot.GArray) return Boolean;

   --  Returns the built-in Variant type of the typed array as a Variant.Type constant. If the array is not
   --  typed, returns TYPE_NIL. See also Is_Typed.
   function Get_Typed_Builtin (Self : Godot.GArray) return Long_Long_Integer;

   --  Returns the built-in class name of the typed array, if the built-in Variant type TYPE_OBJECT. Otherwise,
   --  returns an empty StringName. See also Is_Typed and Object.Get_Class.
   function Get_Typed_Class_Name (Self : Godot.GArray) return Godot.StringName;

   --  Returns the Script instance associated with this typed array, or null if it does not exist. See also
   --  Is_Typed.
   function Get_Typed_Script (Self : Godot.GArray) return Godot.Variant;

   --  Makes the array read-only. The array's elements cannot be overridden with different values, and their
   --  order cannot change. Does not apply to nested elements, such as dictionaries.
   --  In GDScript, arrays are automatically read-only if declared with the const keyword.
   procedure Make_Read_Only (Self : in out Godot.GArray);

   --  Returns true if the array is read-only. See Make_Read_Only.
   --  In GDScript, arrays are automatically read-only if declared with the const keyword.
   function Is_Read_Only (Self : Godot.GArray) return Boolean;

   function "=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function "<" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function "<=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function ">" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function ">=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function "+" (Left : Godot.GArray; Right : Godot.GArray) return Godot.GArray;

   ---------------------
   -- PackedByteArray --
   ---------------------

   --  Constructs a new PackedByteArray from a generic Array.
   --  Boolean false and true are converted to 0 and 1 respectively.
   --  Integers from the generic Array outside the byte range will overflow and roll over.
   --  Floating-point numbers from the generic Array are converted to integers by truncating the decimal part. If
   --  the resulting integer is outside the byte range, it will overflow and roll over.
   --  Strings from the generic Array are converted to integers using String.To_Int, with 0 as a fallback value
   --  if no integer can be parsed from the string. If the resulting integer is outside the byte range, it will
   --  overflow and roll over.
   --  Other values from the generic Array that cannot be converted into an integer are initialized to 0.
   --
   --    print(PackedByteArray([true, false])) # Prints [1, 0]
   --    print(PackedByteArray([-1, 0, 255, 256, 300])) # Prints [255, 0, 255, 0, 44]
   --    print(PackedByteArray([-1.0, 0.0, 1.0, 1.9, 2.0, 500.0])) # Prints [255, 0, 1, 1, 2, 244]
   --    print(PackedByteArray(["", "10", "123.456", "-1 but valid", "invalid"])) # Prints [0, 10, 123, 255, 0]
   --    print(PackedByteArray([Object.new(), Callable(), Signal()])) # Prints [0, 0, 0]
   function To_PackedByteArray (From : Godot.GArray) return Godot.PackedByteArray;

   --  Returns the byte at the given Index in the array. If Index is out-of-bounds or negative, this method fails
   --  and returns 0.
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedByteArray; Index : Long_Long_Integer) return Long_Long_Integer;

   --  Changes the byte at the given index.
   procedure Set
     (Self  : in out Godot.PackedByteArray;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedByteArray) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedByteArray) return Boolean;

   --  Appends an element at the end of the array.
   function Push_Back (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer);

   --  Appends a PackedByteArray at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedByteArray; Array_Value : Godot.PackedByteArray);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedByteArray; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedByteArray;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedByteArray; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedByteArray; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedByteArray);

   --  Returns true if the array contains Value.
   function Has (Self : Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedByteArray);

   --  Returns the slice of the PackedByteArray, from Begin_Value (inclusive) to End_Value (exclusive), as a new
   --  PackedByteArray.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedByteArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   procedure Sort (Self : in out Godot.PackedByteArray);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   function Bsearch
     (Self   : Godot.PackedByteArray;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedByteArray) return Godot.PackedByteArray;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   function Find
     (Self  : Godot.PackedByteArray;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   function Rfind
     (Self  : Godot.PackedByteArray;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   function Count (Self : Godot.PackedByteArray; Value : Long_Long_Integer) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   function Erase (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   --  Converts ASCII/Latin-1 encoded array to String. Fast alternative to Get_String_From_Utf_8 if the content
   --  is ASCII/Latin-1 only. Unlike the UTF-8 function this function maps every byte to a character in the
   --  array. Multibyte sequences will not be interpreted correctly. For parsing user input always use
   --  Get_String_From_Utf_8. This is the inverse of String.To_Ascii_Buffer.
   function Get_String_From_Ascii (Self : Godot.PackedByteArray) return Godot.GString;

   --  Converts UTF-8 encoded array to String. Slower than Get_String_From_Ascii but supports UTF-8 encoded data.
   --  Use this function if you are unsure about the source of the data. For user input this function should
   --  always be preferred. Returns empty string if source array is not valid UTF-8 string. This is the inverse
   --  of String.To_Utf_8_Buffer.
   function Get_String_From_Utf_8 (Self : Godot.PackedByteArray) return Godot.GString;

   --  Converts UTF-16 encoded array to String. If the BOM is missing, little-endianness is assumed. Returns
   --  empty string if source array is not valid UTF-16 string. This is the inverse of String.To_Utf_16_Buffer.
   function Get_String_From_Utf_16 (Self : Godot.PackedByteArray) return Godot.GString;

   --  Converts UTF-32 encoded array to String. Returns empty string if source array is not valid UTF-32 string.
   --  This is the inverse of String.To_Utf_32_Buffer.
   function Get_String_From_Utf_32 (Self : Godot.PackedByteArray) return Godot.GString;

   --  Converts wide character (wchar_t, UTF-16 on Windows, UTF-32 on other platforms) encoded array to String.
   --  Returns empty string if source array is not valid wide string. This is the inverse of
   --  String.To_Wchar_Buffer.
   function Get_String_From_Wchar (Self : Godot.PackedByteArray) return Godot.GString;

   --  Converts system multibyte code page encoded array to String. If conversion fails, empty string is
   --  returned. This is the inverse of String.To_Multibyte_Char_Buffer.
   --  The values permitted for Encoding are system dependent. If Encoding is empty string, system default
   --  encoding is used.
   --  - For Windows, see Code Page Identifiers
   --  (https://learn.microsoft.com/en-us/windows/win32/Intl/code-page-identifiers) .NET names.
   --  - For macOS and Linux/BSD, see libiconv library documentation and iconv --list for a list of supported
   --  encodings.
   function Get_String_From_Multibyte_Char
     (Self     : Godot.PackedByteArray;
      Encoding : Godot.GString := +"") return Godot.GString;

   --  Returns a hexadecimal representation of this array as a String.
   --
   --    var array = PackedByteArray([11, 46, 255])
   --    print(array.hex_encode()) # Prints "0b2eff"
   function Hex_Encode (Self : Godot.PackedByteArray) return Godot.GString;

   --  Returns a new PackedByteArray with the data compressed. Set the compression mode using one of
   --  FileAccess.CompressionMode's constants.
   function Compress
     (Self             : Godot.PackedByteArray;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray;

   --  Returns a new PackedByteArray with the data decompressed. Set Buffer_Size to the size of the uncompressed
   --  data. Set the compression mode using one of FileAccess.CompressionMode's constants.
   --  Note: Decompression is not guaranteed to work with data not compressed by Godot, for example if data
   --  compressed with the deflate compression mode lacks a checksum or header.
   function Decompress
     (Self             : Godot.PackedByteArray;
      Buffer_Size      : Long_Long_Integer;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray;

   --  Returns a new PackedByteArray with the data decompressed. Set the compression mode using one of
   --  FileAccess.CompressionMode's constants. This method only accepts brotli, gzip, and deflate compression
   --  modes.
   --  This method is potentially slower than Decompress, as it may have to re-allocate its output buffer
   --  multiple times while decompressing, whereas Decompress knows the size of its output buffer from the
   --  beginning.
   --  GZIP has a maximal compression ratio of 1032:1, meaning it's very possible for a small compressed payload
   --  to decompress to a potentially very large output. To guard against this, you may provide a maximum size
   --  this function is allowed to allocate in bytes via Max_Output_Size. Passing -1 will allow for unbounded
   --  output. If any positive value is passed, and the decompression exceeds that amount in bytes, then an error
   --  will be returned.
   --  Note: Decompression is not guaranteed to work with data not compressed by Godot, for example if data
   --  compressed with the deflate compression mode lacks a checksum or header.
   function Decompress_Dynamic
     (Self             : Godot.PackedByteArray;
      Max_Output_Size  : Long_Long_Integer;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray;

   --  Decodes a 8-bit unsigned integer number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_U_8 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 8-bit signed integer number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_S_8 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 16-bit unsigned integer number from the bytes starting at Byte_Offset. Fails if the byte count
   --  is insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_U_16 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 16-bit signed integer number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_S_16 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 32-bit unsigned integer number from the bytes starting at Byte_Offset. Fails if the byte count
   --  is insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_U_32 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 32-bit signed integer number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_S_32 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 64-bit unsigned integer number from the bytes starting at Byte_Offset. Fails if the byte count
   --  is insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_U_64 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 64-bit signed integer number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0 if a valid number can't be decoded.
   function Decode_S_64 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   --  Decodes a 16-bit floating-point number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0.0 if a valid number can't be decoded.
   function Decode_Half (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float;

   --  Decodes a 32-bit floating-point number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0.0 if a valid number can't be decoded.
   function Decode_Float (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float;

   --  Decodes a 64-bit floating-point number from the bytes starting at Byte_Offset. Fails if the byte count is
   --  insufficient. Returns 0.0 if a valid number can't be decoded.
   function Decode_Double (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float;

   --  Returns true if a valid Variant value can be decoded at the Byte_Offset. Returns false otherwise or when
   --  the value is Object-derived and Allow_Objects is false.
   function Has_Encoded_Var
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Boolean;

   --  Decodes a Variant from the bytes starting at Byte_Offset. Returns null if a valid variant can't be decoded
   --  or the value is Object-derived and Allow_Objects is false.
   function Decode_Var
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Godot.Variant;

   --  Decodes a size of a Variant from the bytes starting at Byte_Offset. Requires at least 4 bytes of data
   --  starting at the offset, otherwise fails.
   function Decode_Var_Size
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Long_Long_Integer;

   --  Returns a copy of the data converted to a PackedInt32Array, where each block of 4 bytes has been converted
   --  to a signed 32-bit integer (C++ int32_t).
   --  The size of the input array must be a multiple of 4 (size of 32-bit integer). The size of the new array
   --  will be byte_array.size() / 4.
   --  If the original data can't be converted to signed 32-bit integers, the resulting data is undefined.
   function To_Int_32_Array (Self : Godot.PackedByteArray) return Godot.PackedInt32Array;

   --  Returns a copy of the data converted to a PackedInt64Array, where each block of 8 bytes has been converted
   --  to a signed 64-bit integer (C++ int64_t, Godot int).
   --  The size of the input array must be a multiple of 8 (size of 64-bit integer). The size of the new array
   --  will be byte_array.size() / 8.
   --  If the original data can't be converted to signed 64-bit integers, the resulting data is undefined.
   function To_Int_64_Array (Self : Godot.PackedByteArray) return Godot.PackedInt64Array;

   --  Returns a copy of the data converted to a PackedFloat32Array, where each block of 4 bytes has been
   --  converted to a 32-bit float (C++ [code skip-lint]float[/code]).
   --  The size of the input array must be a multiple of 4 (size of 32-bit float). The size of the new array will
   --  be byte_array.size() / 4.
   --  If the original data can't be converted to 32-bit floats, the resulting data is undefined.
   function To_Float_32_Array (Self : Godot.PackedByteArray) return Godot.PackedFloat32Array;

   --  Returns a copy of the data converted to a PackedFloat64Array, where each block of 8 bytes has been
   --  converted to a 64-bit float (C++ double, Godot float).
   --  The size of the input array must be a multiple of 8 (size of 64-bit double). The size of the new array
   --  will be byte_array.size() / 8.
   --  If the original data can't be converted to 64-bit floats, the resulting data is undefined.
   function To_Float_64_Array (Self : Godot.PackedByteArray) return Godot.PackedFloat64Array;

   --  Returns a copy of the data converted to a PackedVector2Array, where each block of 8 bytes or 16 bytes
   --  (32-bit or 64-bit) has been converted to a Vector2 variant.
   --  Note: The size of the input array must be a multiple of 8 or 16 (depending on the build settings, see
   --  Vector2 for more details). The size of the new array will be byte_array.size() / (8 or 16). If the
   --  original data can't be converted to Vector2 variants, the resulting data is undefined.
   function To_Vector_2_Array (Self : Godot.PackedByteArray) return Godot.PackedVector2Array;

   --  Returns a copy of the data converted to a PackedVector3Array, where each block of 12 or 24 bytes (32-bit
   --  or 64-bit) has been converted to a Vector3 variant.
   --  Note: The size of the input array must be a multiple of 12 or 24 (depending on the build settings, see
   --  Vector3 for more details). The size of the new array will be byte_array.size() / (12 or 24). If the
   --  original data can't be converted to Vector3 variants, the resulting data is undefined.
   function To_Vector_3_Array (Self : Godot.PackedByteArray) return Godot.PackedVector3Array;

   --  Returns a copy of the data converted to a PackedVector4Array, where each block of 16 or 32 bytes (32-bit
   --  or 64-bit) has been converted to a Vector4 variant.
   --  Note: The size of the input array must be a multiple of 16 or 32 (depending on the build settings, see
   --  Vector4 for more details). The size of the new array will be byte_array.size() / (16 or 32). If the
   --  original data can't be converted to Vector4 variants, the resulting data is undefined.
   function To_Vector_4_Array (Self : Godot.PackedByteArray) return Godot.PackedVector4Array;

   --  Returns a copy of the data converted to a PackedColorArray, where each block of 16 bytes has been
   --  converted to a Color variant.
   --  Note: The size of the input array must be a multiple of 16 (size of four 32-bit float variables). The size
   --  of the new array will be byte_array.size() / 16. If the original data can't be converted to Color
   --  variants, the resulting data is undefined.
   function To_Color_Array (Self : Godot.PackedByteArray) return Godot.PackedColorArray;

   --  Swaps the byte order of Count 16-bit segments of the array starting at Offset. Swap is done in-place. If
   --  Count is less than zero, all segments to the end of array are processed, if processed data size is not a
   --  multiple of 2, the byte after the last processed 16-bit segment is not modified.
   procedure Bswap_16
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1);

   --  Swaps the byte order of Count 32-bit segments of the array starting at Offset. Swap is done in-place. If
   --  Count is less than zero, all segments to the end of array are processed, if processed data size is not a
   --  multiple of 4, bytes after the last processed 32-bit segment are not modified.
   procedure Bswap_32
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1);

   --  Swaps the byte order of Count 64-bit segments of the array starting at Offset. Swap is done in-place. If
   --  Count is less than zero, all segments to the end of array are processed, if processed data size is not a
   --  multiple of 8, bytes after the last processed 64-bit segment are not modified.
   procedure Bswap_64
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1);

   --  Encodes a 8-bit unsigned integer number (byte) at the index of Byte_Offset bytes. The array must have at
   --  least 1 byte of space, starting at the offset.
   procedure Encode_U_8
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 8-bit signed integer number (signed byte) at the index of Byte_Offset bytes. The array must have
   --  at least 1 byte of space, starting at the offset.
   procedure Encode_S_8
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 16-bit unsigned integer number as bytes at the index of Byte_Offset bytes. The array must have
   --  at least 2 bytes of space, starting at the offset.
   procedure Encode_U_16
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 16-bit signed integer number as bytes at the index of Byte_Offset bytes. The array must have at
   --  least 2 bytes of space, starting at the offset.
   procedure Encode_S_16
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 32-bit unsigned integer number as bytes at the index of Byte_Offset bytes. The array must have
   --  at least 4 bytes of space, starting at the offset.
   procedure Encode_U_32
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 32-bit signed integer number as bytes at the index of Byte_Offset bytes. The array must have at
   --  least 4 bytes of space, starting at the offset.
   procedure Encode_S_32
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 64-bit unsigned integer number as bytes at the index of Byte_Offset bytes. The array must have
   --  at least 8 bytes of space, starting at the offset.
   procedure Encode_U_64
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 64-bit signed integer number as bytes at the index of Byte_Offset bytes. The array must have at
   --  least 8 bytes of space, starting at the offset.
   procedure Encode_S_64
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   --  Encodes a 16-bit floating-point number as bytes at the index of Byte_Offset bytes. The array must have at
   --  least 2 bytes of space, starting at the offset.
   procedure Encode_Half
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float);

   --  Encodes a 32-bit floating-point number as bytes at the index of Byte_Offset bytes. The array must have at
   --  least 4 bytes of space, starting at the offset.
   procedure Encode_Float
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float);

   --  Encodes a 64-bit floating-point number as bytes at the index of Byte_Offset bytes. The array must have at
   --  least 8 bytes of allocated space, starting at the offset.
   procedure Encode_Double
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float);

   --  Encodes a Variant at the index of Byte_Offset bytes. A sufficient space must be allocated, depending on
   --  the encoded variant's size. If Allow_Objects is false, Object-derived values are not permitted and will
   --  instead be serialized as ID-only. Returns the length of the encoded data in bytes.
   function Encode_Var
     (Self          : in out Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Value         : Godot.Variant;
      Allow_Objects : Boolean := False) return Long_Long_Integer;

   function "=" (Left : Godot.PackedByteArray; Right : Godot.PackedByteArray) return Boolean;

   function "+" (Left : Godot.PackedByteArray; Right : Godot.PackedByteArray) return Godot.PackedByteArray;

   ----------------------
   -- PackedInt32Array --
   ----------------------

   --  Constructs a new PackedInt32Array. Optionally, you can pass in a generic Array that will be converted.
   function To_PackedInt32Array (From : Godot.GArray) return Godot.PackedInt32Array;

   --  Returns the 32-bit integer at the given Index in the array. If Index is out-of-bounds or negative, this
   --  method fails and returns 0.
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedInt32Array; Index : Long_Long_Integer) return Long_Long_Integer;

   --  Changes the integer at the given index.
   procedure Set
     (Self  : in out Godot.PackedInt32Array;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedInt32Array) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedInt32Array) return Boolean;

   --  Appends a value to the array.
   function Push_Back (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer);

   --  Appends a PackedInt32Array at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedInt32Array; Array_Value : Godot.PackedInt32Array);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedInt32Array; Index : Long_Long_Integer);

   --  Inserts a new integer at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedInt32Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedInt32Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedInt32Array; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedInt32Array);

   --  Returns true if the array contains Value.
   function Has (Self : Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedInt32Array);

   --  Returns the slice of the PackedInt32Array, from Begin_Value (inclusive) to End_Value (exclusive), as a new
   --  PackedInt32Array.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedInt32Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedInt32Array;

   --  Returns a copy of the data converted to a PackedByteArray, where each element has been encoded as 4 bytes.
   --  The size of the new array will be int32_array.size() * 4.
   function To_Byte_Array (Self : Godot.PackedInt32Array) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   procedure Sort (Self : in out Godot.PackedInt32Array);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   function Bsearch
     (Self   : Godot.PackedInt32Array;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedInt32Array) return Godot.PackedInt32Array;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   function Find
     (Self  : Godot.PackedInt32Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   function Rfind
     (Self  : Godot.PackedInt32Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   function Count (Self : Godot.PackedInt32Array; Value : Long_Long_Integer) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   function Erase (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   function "=" (Left : Godot.PackedInt32Array; Right : Godot.PackedInt32Array) return Boolean;

   function "+" (Left : Godot.PackedInt32Array; Right : Godot.PackedInt32Array) return Godot.PackedInt32Array;

   ----------------------
   -- PackedInt64Array --
   ----------------------

   --  Constructs a new PackedInt64Array. Optionally, you can pass in a generic Array that will be converted.
   function To_PackedInt64Array (From : Godot.GArray) return Godot.PackedInt64Array;

   --  Returns the 64-bit integer at the given Index in the array. If Index is out-of-bounds or negative, this
   --  method fails and returns 0.
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedInt64Array; Index : Long_Long_Integer) return Long_Long_Integer;

   --  Changes the integer at the given index.
   procedure Set
     (Self  : in out Godot.PackedInt64Array;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedInt64Array) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedInt64Array) return Boolean;

   --  Appends a value to the array.
   function Push_Back (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer);

   --  Appends a PackedInt64Array at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedInt64Array; Array_Value : Godot.PackedInt64Array);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedInt64Array; Index : Long_Long_Integer);

   --  Inserts a new integer at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedInt64Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedInt64Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedInt64Array; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedInt64Array);

   --  Returns true if the array contains Value.
   function Has (Self : Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedInt64Array);

   --  Returns the slice of the PackedInt64Array, from Begin_Value (inclusive) to End_Value (exclusive), as a new
   --  PackedInt64Array.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedInt64Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedInt64Array;

   --  Returns a copy of the data converted to a PackedByteArray, where each element has been encoded as 8 bytes.
   --  The size of the new array will be int64_array.size() * 8.
   function To_Byte_Array (Self : Godot.PackedInt64Array) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   procedure Sort (Self : in out Godot.PackedInt64Array);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   function Bsearch
     (Self   : Godot.PackedInt64Array;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedInt64Array) return Godot.PackedInt64Array;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   function Find
     (Self  : Godot.PackedInt64Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   function Rfind
     (Self  : Godot.PackedInt64Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   function Count (Self : Godot.PackedInt64Array; Value : Long_Long_Integer) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   function Erase (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   function "=" (Left : Godot.PackedInt64Array; Right : Godot.PackedInt64Array) return Boolean;

   function "+" (Left : Godot.PackedInt64Array; Right : Godot.PackedInt64Array) return Godot.PackedInt64Array;

   ------------------------
   -- PackedFloat32Array --
   ------------------------

   --  Constructs a new PackedFloat32Array. Optionally, you can pass in a generic Array that will be converted.
   function To_PackedFloat32Array (From : Godot.GArray) return Godot.PackedFloat32Array;

   --  Returns the 32-bit float at the given Index in the array. If Index is out-of-bounds or negative, this
   --  method fails and returns 0.0.
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedFloat32Array; Index : Long_Long_Integer) return Long_Float;

   --  Changes the float at the given index.
   procedure Set
     (Self  : in out Godot.PackedFloat32Array;
      Index : Long_Long_Integer;
      Value : Long_Float);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedFloat32Array) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedFloat32Array) return Boolean;

   --  Appends an element at the end of the array.
   function Push_Back (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedFloat32Array; Value : Long_Float);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedFloat32Array; Value : Long_Float);

   --  Appends a PackedFloat32Array at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedFloat32Array; Array_Value : Godot.PackedFloat32Array);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedFloat32Array; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedFloat32Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Float) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedFloat32Array; Value : Long_Float);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedFloat32Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedFloat32Array; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedFloat32Array);

   --  Returns true if the array contains Value.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Has (Self : Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedFloat32Array);

   --  Returns the slice of the PackedFloat32Array, from Begin_Value (inclusive) to End_Value (exclusive), as a
   --  new PackedFloat32Array.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedFloat32Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedFloat32Array;

   --  Returns a copy of the data converted to a PackedByteArray, where each element has been encoded as 4 bytes.
   --  The size of the new array will be float32_array.size() * 4.
   function To_Byte_Array (Self : Godot.PackedFloat32Array) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   procedure Sort (Self : in out Godot.PackedFloat32Array);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Bsearch
     (Self   : Godot.PackedFloat32Array;
      Value  : Long_Float;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedFloat32Array) return Godot.PackedFloat32Array;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Find
     (Self  : Godot.PackedFloat32Array;
      Value : Long_Float;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Rfind
     (Self  : Godot.PackedFloat32Array;
      Value : Long_Float;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Count (Self : Godot.PackedFloat32Array; Value : Long_Float) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Erase (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   function "=" (Left : Godot.PackedFloat32Array; Right : Godot.PackedFloat32Array) return Boolean;

   function "+" (Left : Godot.PackedFloat32Array; Right : Godot.PackedFloat32Array) return Godot.PackedFloat32Array;

   ------------------------
   -- PackedFloat64Array --
   ------------------------

   --  Constructs a new PackedFloat64Array. Optionally, you can pass in a generic Array that will be converted.
   function To_PackedFloat64Array (From : Godot.GArray) return Godot.PackedFloat64Array;

   --  Returns the 64-bit float at the given Index in the array. If Index is out-of-bounds or negative, this
   --  method fails and returns 0.0.
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedFloat64Array; Index : Long_Long_Integer) return Long_Float;

   --  Changes the float at the given index.
   procedure Set
     (Self  : in out Godot.PackedFloat64Array;
      Index : Long_Long_Integer;
      Value : Long_Float);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedFloat64Array) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedFloat64Array) return Boolean;

   --  Appends an element at the end of the array.
   function Push_Back (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedFloat64Array; Value : Long_Float);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedFloat64Array; Value : Long_Float);

   --  Appends a PackedFloat64Array at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedFloat64Array; Array_Value : Godot.PackedFloat64Array);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedFloat64Array; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedFloat64Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Float) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedFloat64Array; Value : Long_Float);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedFloat64Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedFloat64Array; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedFloat64Array);

   --  Returns true if the array contains Value.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Has (Self : Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedFloat64Array);

   --  Returns the slice of the PackedFloat64Array, from Begin_Value (inclusive) to End_Value (exclusive), as a
   --  new PackedFloat64Array.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedFloat64Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedFloat64Array;

   --  Returns a copy of the data converted to a PackedByteArray, where each element has been encoded as 8 bytes.
   --  The size of the new array will be float64_array.size() * 8.
   function To_Byte_Array (Self : Godot.PackedFloat64Array) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   procedure Sort (Self : in out Godot.PackedFloat64Array);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Bsearch
     (Self   : Godot.PackedFloat64Array;
      Value  : Long_Float;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedFloat64Array) return Godot.PackedFloat64Array;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Find
     (Self  : Godot.PackedFloat64Array;
      Value : Long_Float;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Rfind
     (Self  : Godot.PackedFloat64Array;
      Value : Long_Float;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Count (Self : Godot.PackedFloat64Array; Value : Long_Float) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   --  Note: @GDScript.NAN doesn't behave the same as other numbers. Therefore, the results from this method may
   --  not be accurate if NaNs are included.
   function Erase (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   function "=" (Left : Godot.PackedFloat64Array; Right : Godot.PackedFloat64Array) return Boolean;

   function "+" (Left : Godot.PackedFloat64Array; Right : Godot.PackedFloat64Array) return Godot.PackedFloat64Array;

   -----------------------
   -- PackedStringArray --
   -----------------------

   --  Constructs a new PackedStringArray. Optionally, you can pass in a generic Array that will be converted.
   function To_PackedStringArray (From : Godot.GArray) return Godot.PackedStringArray;

   --  Returns the String at the given Index in the array. If Index is out-of-bounds or negative, this method
   --  fails and returns an empty string.
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedStringArray; Index : Long_Long_Integer) return Godot.GString;

   --  Changes the String at the given index.
   procedure Set
     (Self  : in out Godot.PackedStringArray;
      Index : Long_Long_Integer;
      Value : Godot.GString);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedStringArray) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedStringArray) return Boolean;

   --  Appends a string element at end of the array.
   function Push_Back (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedStringArray; Value : Godot.GString);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedStringArray; Value : Godot.GString);

   --  Appends a PackedStringArray at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedStringArray; Array_Value : Godot.PackedStringArray);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedStringArray; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedStringArray;
      At_Index : Long_Long_Integer;
      Value    : Godot.GString) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedStringArray; Value : Godot.GString);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedStringArray; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedStringArray; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedStringArray);

   --  Returns true if the array contains Value.
   function Has (Self : Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedStringArray);

   --  Returns the slice of the PackedStringArray, from Begin_Value (inclusive) to End_Value (exclusive), as a
   --  new PackedStringArray.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedStringArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedStringArray;

   --  Returns a PackedByteArray with each string encoded as UTF-8. Strings are null terminated.
   function To_Byte_Array (Self : Godot.PackedStringArray) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   procedure Sort (Self : in out Godot.PackedStringArray);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   function Bsearch
     (Self   : Godot.PackedStringArray;
      Value  : Godot.GString;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedStringArray) return Godot.PackedStringArray;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   function Find
     (Self  : Godot.PackedStringArray;
      Value : Godot.GString;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   function Rfind
     (Self  : Godot.PackedStringArray;
      Value : Godot.GString;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   function Count (Self : Godot.PackedStringArray; Value : Godot.GString) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   function Erase (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   function "=" (Left : Godot.PackedStringArray; Right : Godot.PackedStringArray) return Boolean;

   function "+" (Left : Godot.PackedStringArray; Right : Godot.PackedStringArray) return Godot.PackedStringArray;

   ------------------------
   -- PackedVector2Array --
   ------------------------

   --  Constructs a new PackedVector2Array. Optionally, you can pass in a generic Array that will be converted.
   --  Note: When initializing a PackedVector2Array with elements, it must be initialized with an Array of
   --  Vector2 values:
   --
   --    var array = PackedVector2Array([Vector2(12, 34), Vector2(56, 78)])
   function To_PackedVector2Array (From : Godot.GArray) return Godot.PackedVector2Array;

   --  Returns the Vector2 at the given Index in the array. If Index is out-of-bounds or negative, this method
   --  fails and returns Vector2(0, 0).
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedVector2Array; Index : Long_Long_Integer) return Godot.Vector2;

   --  Changes the Vector2 at the given index.
   procedure Set
     (Self  : in out Godot.PackedVector2Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector2);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedVector2Array) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedVector2Array) return Boolean;

   --  Inserts a Vector2 at the end.
   function Push_Back (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2);

   --  Appends a PackedVector2Array at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedVector2Array; Array_Value : Godot.PackedVector2Array);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedVector2Array; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedVector2Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector2) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedVector2Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedVector2Array; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedVector2Array);

   --  Returns true if the array contains Value.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Has (Self : Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedVector2Array);

   --  Returns the slice of the PackedVector2Array, from Begin_Value (inclusive) to End_Value (exclusive), as a
   --  new PackedVector2Array.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedVector2Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector2Array;

   --  Returns a PackedByteArray with each vector encoded as bytes.
   function To_Byte_Array (Self : Godot.PackedVector2Array) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   procedure Sort (Self : in out Godot.PackedVector2Array);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Bsearch
     (Self   : Godot.PackedVector2Array;
      Value  : Godot.Vector2;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Find
     (Self  : Godot.PackedVector2Array;
      Value : Godot.Vector2;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Rfind
     (Self  : Godot.PackedVector2Array;
      Value : Godot.Vector2;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Count (Self : Godot.PackedVector2Array; Value : Godot.Vector2) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Erase (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   function "*" (Left : Godot.PackedVector2Array; Right : Godot.Transform2D) return Godot.PackedVector2Array;

   function "=" (Left : Godot.PackedVector2Array; Right : Godot.PackedVector2Array) return Boolean;

   function "+" (Left : Godot.PackedVector2Array; Right : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   ------------------------
   -- PackedVector3Array --
   ------------------------

   --  Constructs a new PackedVector3Array. Optionally, you can pass in a generic Array that will be converted.
   --  Note: When initializing a PackedVector3Array with elements, it must be initialized with an Array of
   --  Vector3 values:
   --
   --    var array = PackedVector3Array([Vector3(12, 34, 56), Vector3(78, 90, 12)])
   function To_PackedVector3Array (From : Godot.GArray) return Godot.PackedVector3Array;

   --  Returns the Vector3 at the given Index in the array. If Index is out-of-bounds or negative, this method
   --  fails and returns Vector3(0, 0, 0).
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedVector3Array; Index : Long_Long_Integer) return Godot.Vector3;

   --  Changes the Vector3 at the given index.
   procedure Set
     (Self  : in out Godot.PackedVector3Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector3);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedVector3Array) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedVector3Array) return Boolean;

   --  Inserts a Vector3 at the end.
   function Push_Back (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3);

   --  Appends a PackedVector3Array at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedVector3Array; Array_Value : Godot.PackedVector3Array);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedVector3Array; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedVector3Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector3) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedVector3Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedVector3Array; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedVector3Array);

   --  Returns true if the array contains Value.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Has (Self : Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedVector3Array);

   --  Returns the slice of the PackedVector3Array, from Begin_Value (inclusive) to End_Value (exclusive), as a
   --  new PackedVector3Array.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedVector3Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector3Array;

   --  Returns a PackedByteArray with each vector encoded as bytes.
   function To_Byte_Array (Self : Godot.PackedVector3Array) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   procedure Sort (Self : in out Godot.PackedVector3Array);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Bsearch
     (Self   : Godot.PackedVector3Array;
      Value  : Godot.Vector3;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedVector3Array) return Godot.PackedVector3Array;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Find
     (Self  : Godot.PackedVector3Array;
      Value : Godot.Vector3;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Rfind
     (Self  : Godot.PackedVector3Array;
      Value : Godot.Vector3;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Count (Self : Godot.PackedVector3Array; Value : Godot.Vector3) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Erase (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   function "*" (Left : Godot.PackedVector3Array; Right : Godot.Transform3D) return Godot.PackedVector3Array;

   function "=" (Left : Godot.PackedVector3Array; Right : Godot.PackedVector3Array) return Boolean;

   function "+" (Left : Godot.PackedVector3Array; Right : Godot.PackedVector3Array) return Godot.PackedVector3Array;

   ----------------------
   -- PackedColorArray --
   ----------------------

   --  Constructs a new PackedColorArray. Optionally, you can pass in a generic Array that will be converted.
   --  Note: When initializing a PackedColorArray with elements, it must be initialized with an Array of Color
   --  values:
   --
   --    var array = PackedColorArray([Color(0.1, 0.2, 0.3), Color(0.4, 0.5, 0.6)])
   function To_PackedColorArray (From : Godot.GArray) return Godot.PackedColorArray;

   --  Returns the Color at the given Index in the array. If Index is out-of-bounds or negative, this method
   --  fails and returns Color(0, 0, 0, 1).
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedColorArray; Index : Long_Long_Integer) return Godot.Color;

   --  Changes the Color at the given index.
   procedure Set
     (Self  : in out Godot.PackedColorArray;
      Index : Long_Long_Integer;
      Value : Godot.Color);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedColorArray) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedColorArray) return Boolean;

   --  Appends a value to the array.
   function Push_Back (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedColorArray; Value : Godot.Color);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedColorArray; Value : Godot.Color);

   --  Appends a PackedColorArray at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedColorArray; Array_Value : Godot.PackedColorArray);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedColorArray; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedColorArray;
      At_Index : Long_Long_Integer;
      Value    : Godot.Color) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedColorArray; Value : Godot.Color);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedColorArray; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedColorArray; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedColorArray);

   --  Returns true if the array contains Value.
   function Has (Self : Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedColorArray);

   --  Returns the slice of the PackedColorArray, from Begin_Value (inclusive) to End_Value (exclusive), as a new
   --  PackedColorArray.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedColorArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedColorArray;

   --  Returns a PackedByteArray with each color encoded as bytes.
   function To_Byte_Array (Self : Godot.PackedColorArray) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   procedure Sort (Self : in out Godot.PackedColorArray);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   function Bsearch
     (Self   : Godot.PackedColorArray;
      Value  : Godot.Color;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedColorArray) return Godot.PackedColorArray;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   function Find
     (Self  : Godot.PackedColorArray;
      Value : Godot.Color;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   function Rfind
     (Self  : Godot.PackedColorArray;
      Value : Godot.Color;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   function Count (Self : Godot.PackedColorArray; Value : Godot.Color) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   function Erase (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   function "=" (Left : Godot.PackedColorArray; Right : Godot.PackedColorArray) return Boolean;

   function "+" (Left : Godot.PackedColorArray; Right : Godot.PackedColorArray) return Godot.PackedColorArray;

   ------------------------
   -- PackedVector4Array --
   ------------------------

   --  Constructs a new PackedVector4Array. Optionally, you can pass in a generic Array that will be converted.
   --  Note: When initializing a PackedVector4Array with elements, it must be initialized with an Array of
   --  Vector4 values:
   --
   --    var array = PackedVector4Array([Vector4(12, 34, 56, 78), Vector4(90, 12, 34, 56)])
   function To_PackedVector4Array (From : Godot.GArray) return Godot.PackedVector4Array;

   --  Returns the Vector4 at the given Index in the array. If Index is out-of-bounds or negative, this method
   --  fails and returns Vector4(0, 0, 0, 0).
   --  This method is similar (but not identical) to the [] operator. Most notably, when this method fails, it
   --  doesn't pause project execution if run from the editor.
   function Get (Self : Godot.PackedVector4Array; Index : Long_Long_Integer) return Godot.Vector4;

   --  Changes the Vector4 at the given index.
   procedure Set
     (Self  : in out Godot.PackedVector4Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector4);

   --  Returns the number of elements in the array.
   function Size (Self : Godot.PackedVector4Array) return Long_Long_Integer;

   --  Returns true if the array is empty.
   function Is_Empty (Self : Godot.PackedVector4Array) return Boolean;

   --  Inserts a Vector4 at the end.
   function Push_Back (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4);

   --  Appends an element at the end of the array (alias of Push_Back).
   function Append (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4);

   --  Appends a PackedVector4Array at the end of this array.
   procedure Append_Array (Self : in out Godot.PackedVector4Array; Array_Value : Godot.PackedVector4Array);

   --  Removes an element from the array by index. If Index is out-of-bounds or negative, this method fails.
   procedure Remove_At (Self : in out Godot.PackedVector4Array; Index : Long_Long_Integer);

   --  Inserts a new element at a given position in the array. The position must be valid, or at the end of the
   --  array (idx == size()).
   function Insert
     (Self     : in out Godot.PackedVector4Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector4) return Long_Long_Integer;

   --  Assigns the given value to all elements in the array. This can typically be used together with Resize to
   --  create an array with a given size and initialized elements.
   procedure Fill (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4);

   --  Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array
   --  is shrunk, truncates the array to the new size. Calling Resize once and assigning the new values is faster
   --  than adding new elements one by one.
   --  Returns OK on success, or one of the following Error constants if this method fails: ERR_INVALID_PARAMETER
   --  if the size is negative, or ERR_OUT_OF_MEMORY if allocations fail. Use Size to find the actual size of the
   --  array after resize.
   function Resize (Self : in out Godot.PackedVector4Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedVector4Array; New_Size : Long_Long_Integer);

   --  Clears the array. This is equivalent to using Resize with a size of 0.
   procedure Clear (Self : in out Godot.PackedVector4Array);

   --  Returns true if the array contains Value.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Has (Self : Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   --  Reverses the order of the elements in the array.
   procedure Reverse_Value (Self : in out Godot.PackedVector4Array);

   --  Returns the slice of the PackedVector4Array, from Begin_Value (inclusive) to End_Value (exclusive), as a
   --  new PackedVector4Array.
   --  The absolute value of Begin_Value and End_Value will be clamped to the array size, so the default value
   --  for End_Value makes it slice to the size of the array by default (i.e. arr.slice(1) is a shorthand for
   --  arr.slice(1, arr.size())).
   --  If either Begin_Value or End_Value are negative, they will be relative to the end of the array (i.e.
   --  arr.slice(0, -2) is a shorthand for arr.slice(0, arr.size() - 2)).
   function Slice
     (Self        : Godot.PackedVector4Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector4Array;

   --  Returns a PackedByteArray with each vector encoded as bytes.
   function To_Byte_Array (Self : Godot.PackedVector4Array) return Godot.PackedByteArray;

   --  Sorts the elements of the array in ascending order.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   procedure Sort (Self : in out Godot.PackedVector4Array);

   --  Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is
   --  not yet present in the array) using binary search. Optionally, a Before specifier can be passed. If false,
   --  the returned index comes after all existing entries of the value in the array.
   --  Note: Calling Bsearch on an unsorted array results in unexpected behavior.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Bsearch
     (Self   : Godot.PackedVector4Array;
      Value  : Godot.Vector4;
      Before : Boolean := True) return Long_Long_Integer;

   --  Creates a copy of the array, and returns it.
   function Duplicate (Self : Godot.PackedVector4Array) return Godot.PackedVector4Array;

   --  Searches the array for a value and returns its index or -1 if not found. Optionally, the initial search
   --  index can be passed.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Find
     (Self  : Godot.PackedVector4Array;
      Value : Godot.Vector4;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   --  Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the
   --  start index is considered relative to the end of the array.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Rfind
     (Self  : Godot.PackedVector4Array;
      Value : Godot.Vector4;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   --  Returns the number of times an element is in the array.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Count (Self : Godot.PackedVector4Array; Value : Godot.Vector4) return Long_Long_Integer;

   --  Removes the first occurrence of a value from the array and returns true. If the value does not exist in
   --  the array, nothing happens and false is returned. To remove an element by index, use Remove_At instead.
   --  Note: Vectors with @GDScript.NAN elements don't behave the same as other vectors. Therefore, the results
   --  from this method may not be accurate if NaNs are included.
   function Erase (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   function "=" (Left : Godot.PackedVector4Array; Right : Godot.PackedVector4Array) return Boolean;

   function "+" (Left : Godot.PackedVector4Array; Right : Godot.PackedVector4Array) return Godot.PackedVector4Array;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2i) return Godot.Vector2i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3i) return Godot.Vector3i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4i) return Godot.Vector4i;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Quaternion) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Long_Integer; Right : Godot.Color) return Godot.Color;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Vector2) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Vector2i) return Godot.Vector2;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Vector3) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Vector3i) return Godot.Vector3;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Vector4) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Vector4i) return Godot.Vector4;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Quaternion) return Godot.Quaternion;

   --  Computed in Ada: needs no engine.
   function "*" (Left : Long_Float; Right : Godot.Color) return Godot.Color;


private

   type Wrapper is abstract new Ada.Finalization.Controlled with record
      Handle  : System.Address := System.Null_Address;
      --  The wrapper owns one reference of a RefCounted object.
      Counted : Boolean := False;
   end record;

   overriding procedure Adjust (Self : in out Wrapper);
   overriding procedure Finalize (Self : in out Wrapper);

   function Handle (Item : Wrapper'Class) return System.Address is (Item.Handle);

   function Is_Null (Item : Wrapper'Class) return Boolean is (System."=" (Item.Handle, System.Null_Address));

   --  Storage for a value the engine manages, 8-byte aligned.
   type Native_Storage is array (Positive range <>) of Interfaces.Unsigned_64
     with Convention => C;

   --  The engine storage of each built-in value, finalized through its holder.
   package Holders is
      type GString_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out GString_Holder);
      overriding procedure Adjust (Self : in out GString_Holder);
      overriding procedure Finalize (Self : in out GString_Holder);

      type StringName_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out StringName_Holder);
      overriding procedure Adjust (Self : in out StringName_Holder);
      overriding procedure Finalize (Self : in out StringName_Holder);

      type NodePath_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out NodePath_Holder);
      overriding procedure Adjust (Self : in out NodePath_Holder);
      overriding procedure Finalize (Self : in out NodePath_Holder);

      type Callable_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Callable_Holder);
      overriding procedure Adjust (Self : in out Callable_Holder);
      overriding procedure Finalize (Self : in out Callable_Holder);

      type Signal_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Signal_Holder);
      overriding procedure Adjust (Self : in out Signal_Holder);
      overriding procedure Finalize (Self : in out Signal_Holder);

      type Dictionary_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Dictionary_Holder);
      overriding procedure Adjust (Self : in out Dictionary_Holder);
      overriding procedure Finalize (Self : in out Dictionary_Holder);

      type GArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out GArray_Holder);
      overriding procedure Adjust (Self : in out GArray_Holder);
      overriding procedure Finalize (Self : in out GArray_Holder);

      type PackedByteArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedByteArray_Holder);
      overriding procedure Adjust (Self : in out PackedByteArray_Holder);
      overriding procedure Finalize (Self : in out PackedByteArray_Holder);

      type PackedInt32Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedInt32Array_Holder);
      overriding procedure Adjust (Self : in out PackedInt32Array_Holder);
      overriding procedure Finalize (Self : in out PackedInt32Array_Holder);

      type PackedInt64Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedInt64Array_Holder);
      overriding procedure Adjust (Self : in out PackedInt64Array_Holder);
      overriding procedure Finalize (Self : in out PackedInt64Array_Holder);

      type PackedFloat32Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedFloat32Array_Holder);
      overriding procedure Adjust (Self : in out PackedFloat32Array_Holder);
      overriding procedure Finalize (Self : in out PackedFloat32Array_Holder);

      type PackedFloat64Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedFloat64Array_Holder);
      overriding procedure Adjust (Self : in out PackedFloat64Array_Holder);
      overriding procedure Finalize (Self : in out PackedFloat64Array_Holder);

      type PackedStringArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedStringArray_Holder);
      overriding procedure Adjust (Self : in out PackedStringArray_Holder);
      overriding procedure Finalize (Self : in out PackedStringArray_Holder);

      type PackedVector2Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedVector2Array_Holder);
      overriding procedure Adjust (Self : in out PackedVector2Array_Holder);
      overriding procedure Finalize (Self : in out PackedVector2Array_Holder);

      type PackedVector3Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedVector3Array_Holder);
      overriding procedure Adjust (Self : in out PackedVector3Array_Holder);
      overriding procedure Finalize (Self : in out PackedVector3Array_Holder);

      type PackedColorArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedColorArray_Holder);
      overriding procedure Adjust (Self : in out PackedColorArray_Holder);
      overriding procedure Finalize (Self : in out PackedColorArray_Holder);

      type PackedVector4Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedVector4Array_Holder);
      overriding procedure Adjust (Self : in out PackedVector4Array_Holder);
      overriding procedure Finalize (Self : in out PackedVector4Array_Holder);

      type Variant_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 3) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Variant_Holder);
      overriding procedure Adjust (Self : in out Variant_Holder);
      overriding procedure Finalize (Self : in out Variant_Holder);
   end Holders;

   pragma Compile_Time_Error (Vector2'Size /= 64, "Vector2 does not match the engine's layout");
   pragma Compile_Time_Error (Vector2i'Size /= 64, "Vector2i does not match the engine's layout");
   pragma Compile_Time_Error (Rect2'Size /= 128, "Rect2 does not match the engine's layout");
   pragma Compile_Time_Error (Rect2i'Size /= 128, "Rect2i does not match the engine's layout");
   pragma Compile_Time_Error (Vector3'Size /= 96, "Vector3 does not match the engine's layout");
   pragma Compile_Time_Error (Vector3i'Size /= 96, "Vector3i does not match the engine's layout");
   pragma Compile_Time_Error (Transform2D'Size /= 192, "Transform2D does not match the engine's layout");
   pragma Compile_Time_Error (Vector4'Size /= 128, "Vector4 does not match the engine's layout");
   pragma Compile_Time_Error (Vector4i'Size /= 128, "Vector4i does not match the engine's layout");
   pragma Compile_Time_Error (Plane'Size /= 128, "Plane does not match the engine's layout");
   pragma Compile_Time_Error (Quaternion'Size /= 128, "Quaternion does not match the engine's layout");
   pragma Compile_Time_Error (AABB'Size /= 192, "AABB does not match the engine's layout");
   pragma Compile_Time_Error (Basis'Size /= 288, "Basis does not match the engine's layout");
   pragma Compile_Time_Error (Transform3D'Size /= 384, "Transform3D does not match the engine's layout");
   pragma Compile_Time_Error (Projection'Size /= 512, "Projection does not match the engine's layout");
   pragma Compile_Time_Error (Color'Size /= 128, "Color does not match the engine's layout");
   type RID is record
      Id : Interfaces.Unsigned_64 := 0;
   end record
     with Convention => C;

   pragma Compile_Time_Error (RID'Size /= 64, "RID does not match the engine's layout");
   type GString is record
      Value : Holders.GString_Holder;
   end record;

   --  A copy of the GString at Source; Store replaces the GString at Target by a copy of Value.
   function GString_At (Source : System.Address) return GString;
   procedure Store (Target : System.Address; Value : GString);

   type StringName is record
      Value : Holders.StringName_Holder;
   end record;

   --  A copy of the StringName at Source; Store replaces the StringName at Target by a copy of Value.
   function StringName_At (Source : System.Address) return StringName;
   procedure Store (Target : System.Address; Value : StringName);

   type NodePath is record
      Value : Holders.NodePath_Holder;
   end record;

   --  A copy of the NodePath at Source; Store replaces the NodePath at Target by a copy of Value.
   function NodePath_At (Source : System.Address) return NodePath;
   procedure Store (Target : System.Address; Value : NodePath);

   type Callable is record
      Value : Holders.Callable_Holder;
   end record;

   --  A copy of the Callable at Source; Store replaces the Callable at Target by a copy of Value.
   function Callable_At (Source : System.Address) return Callable;
   procedure Store (Target : System.Address; Value : Callable);

   type Signal is record
      Value : Holders.Signal_Holder;
   end record;

   --  A copy of the Signal at Source; Store replaces the Signal at Target by a copy of Value.
   function Signal_At (Source : System.Address) return Signal;
   procedure Store (Target : System.Address; Value : Signal);

   type Dictionary is record
      Value : Holders.Dictionary_Holder;
   end record;

   --  A copy of the Dictionary at Source; Store replaces the Dictionary at Target by a copy of Value.
   function Dictionary_At (Source : System.Address) return Dictionary;
   procedure Store (Target : System.Address; Value : Dictionary);

   type GArray is record
      Value : Holders.GArray_Holder;
   end record;

   --  A copy of the GArray at Source; Store replaces the GArray at Target by a copy of Value.
   function GArray_At (Source : System.Address) return GArray;
   procedure Store (Target : System.Address; Value : GArray);

   type PackedByteArray is record
      Value : Holders.PackedByteArray_Holder;
   end record;

   --  A copy of the PackedByteArray at Source; Store replaces the PackedByteArray at Target by a copy of Value.
   function PackedByteArray_At (Source : System.Address) return PackedByteArray;
   procedure Store (Target : System.Address; Value : PackedByteArray);

   type PackedInt32Array is record
      Value : Holders.PackedInt32Array_Holder;
   end record;

   --  A copy of the PackedInt32Array at Source; Store replaces the PackedInt32Array at Target by a copy of Value.
   function PackedInt32Array_At (Source : System.Address) return PackedInt32Array;
   procedure Store (Target : System.Address; Value : PackedInt32Array);

   type PackedInt64Array is record
      Value : Holders.PackedInt64Array_Holder;
   end record;

   --  A copy of the PackedInt64Array at Source; Store replaces the PackedInt64Array at Target by a copy of Value.
   function PackedInt64Array_At (Source : System.Address) return PackedInt64Array;
   procedure Store (Target : System.Address; Value : PackedInt64Array);

   type PackedFloat32Array is record
      Value : Holders.PackedFloat32Array_Holder;
   end record;

   --  A copy of the PackedFloat32Array at Source; Store replaces the PackedFloat32Array at Target by a copy of Value.
   function PackedFloat32Array_At (Source : System.Address) return PackedFloat32Array;
   procedure Store (Target : System.Address; Value : PackedFloat32Array);

   type PackedFloat64Array is record
      Value : Holders.PackedFloat64Array_Holder;
   end record;

   --  A copy of the PackedFloat64Array at Source; Store replaces the PackedFloat64Array at Target by a copy of Value.
   function PackedFloat64Array_At (Source : System.Address) return PackedFloat64Array;
   procedure Store (Target : System.Address; Value : PackedFloat64Array);

   type PackedStringArray is record
      Value : Holders.PackedStringArray_Holder;
   end record;

   --  A copy of the PackedStringArray at Source; Store replaces the PackedStringArray at Target by a copy of Value.
   function PackedStringArray_At (Source : System.Address) return PackedStringArray;
   procedure Store (Target : System.Address; Value : PackedStringArray);

   type PackedVector2Array is record
      Value : Holders.PackedVector2Array_Holder;
   end record;

   --  A copy of the PackedVector2Array at Source; Store replaces the PackedVector2Array at Target by a copy of Value.
   function PackedVector2Array_At (Source : System.Address) return PackedVector2Array;
   procedure Store (Target : System.Address; Value : PackedVector2Array);

   type PackedVector3Array is record
      Value : Holders.PackedVector3Array_Holder;
   end record;

   --  A copy of the PackedVector3Array at Source; Store replaces the PackedVector3Array at Target by a copy of Value.
   function PackedVector3Array_At (Source : System.Address) return PackedVector3Array;
   procedure Store (Target : System.Address; Value : PackedVector3Array);

   type PackedColorArray is record
      Value : Holders.PackedColorArray_Holder;
   end record;

   --  A copy of the PackedColorArray at Source; Store replaces the PackedColorArray at Target by a copy of Value.
   function PackedColorArray_At (Source : System.Address) return PackedColorArray;
   procedure Store (Target : System.Address; Value : PackedColorArray);

   type PackedVector4Array is record
      Value : Holders.PackedVector4Array_Holder;
   end record;

   --  A copy of the PackedVector4Array at Source; Store replaces the PackedVector4Array at Target by a copy of Value.
   function PackedVector4Array_At (Source : System.Address) return PackedVector4Array;
   procedure Store (Target : System.Address; Value : PackedVector4Array);

   type Variant is record
      Value : Holders.Variant_Holder;
   end record;

   function Variant_At (Source : System.Address) return Variant;
   procedure Store (Target : System.Address; Value : Variant);

   NO_VARIANTS : constant Variant_Array (1 .. 0) := [others => <>];
   NIL         : constant Variant := (Value => (Ada.Finalization.Controlled with Native => [others => 0]));

   type Address_List is array (Positive range <>) of System.Address;

   --  The addresses of the engine values in Items.
   function Addresses (Items : Variant_Array) return Address_List;

end Godot;
