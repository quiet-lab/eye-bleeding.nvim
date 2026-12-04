; extends

; Special names of Python (Python 3.14 documentation: Data Model, "Special method names" and
; "Customizing class creation", the import system, the standard library protocols of copy, pickle,
; dataclasses, abc, os.PathLike and functools.wraps). Only exact names from the lists below are
; highlighted as real; there are no patterns for them.
;
; Special methods in a declaration or a call look like builtin functions (green, bold; italic on
; a call). Any other use of a special method name and the special attributes look like `self`:
; text color, bold. Layers are above the nvim-treesitter ones (priority 100).
;
; The only pattern in this file is the last one: it does not define the real names, it marks
; everything else of the form `__name__` (not in the lists above) as an error: red, struck out
; (`@variable.builtin.dunder.invalid`). Its priority (104) is above the `@constant.builtin` of
; nvim-treesitter (that query treats any `__x__` as a builtin constant) and above the layers of a
; function and a call, but below the layers of the real names (105 and 110), so a real name
; always overrides it and the lists above need no negation. Three builtins of the language that
; are not in the lists (`__import__`, `__debug__`, `__build_class__`) are excluded from the error
; by name and keep the look that nvim-treesitter gives them.

(function_definition
  name: (identifier) @function.builtin.dunder
  (#any-of? @function.builtin.dunder
    "__new__" "__init__" "__del__" "__repr__" "__str__" "__bytes__" "__format__" "__lt__" "__le__"
    "__eq__" "__ne__" "__gt__" "__ge__" "__hash__" "__bool__" "__getattr__" "__getattribute__"
    "__setattr__" "__delattr__" "__dir__" "__get__" "__set__" "__delete__" "__set_name__"
    "__init_subclass__" "__mro_entries__" "__prepare__" "__instancecheck__" "__subclasscheck__"
    "__class_getitem__" "__subclasses__" "__subclasshook__" "__call__" "__len__" "__length_hint__"
    "__getitem__" "__setitem__" "__delitem__" "__missing__" "__iter__" "__reversed__" "__contains__"
    "__next__" "__add__" "__sub__" "__mul__" "__matmul__" "__truediv__" "__floordiv__" "__mod__"
    "__divmod__" "__pow__" "__lshift__" "__rshift__" "__and__" "__xor__" "__or__" "__radd__"
    "__rsub__" "__rmul__" "__rmatmul__" "__rtruediv__" "__rfloordiv__" "__rmod__" "__rdivmod__"
    "__rpow__" "__rlshift__" "__rrshift__" "__rand__" "__rxor__" "__ror__" "__iadd__" "__isub__"
    "__imul__" "__imatmul__" "__itruediv__" "__ifloordiv__" "__imod__" "__ipow__" "__ilshift__"
    "__irshift__" "__iand__" "__ixor__" "__ior__" "__neg__" "__pos__" "__abs__" "__invert__"
    "__complex__" "__int__" "__float__" "__index__" "__round__" "__trunc__" "__floor__" "__ceil__"
    "__enter__" "__exit__" "__aenter__" "__aexit__" "__await__" "__aiter__" "__anext__" "__buffer__"
    "__release_buffer__" "__copy__" "__deepcopy__" "__reduce__" "__reduce_ex__" "__getstate__"
    "__setstate__" "__getnewargs__" "__getnewargs_ex__" "__replace__" "__sizeof__" "__fspath__"
    "__post_init__")
  (#set! priority 110))

(call
  function: (attribute
    attribute: (identifier) @function.builtin.dunder.call
    (#any-of? @function.builtin.dunder.call
    "__new__" "__init__" "__del__" "__repr__" "__str__" "__bytes__" "__format__" "__lt__" "__le__"
    "__eq__" "__ne__" "__gt__" "__ge__" "__hash__" "__bool__" "__getattr__" "__getattribute__"
    "__setattr__" "__delattr__" "__dir__" "__get__" "__set__" "__delete__" "__set_name__"
    "__init_subclass__" "__mro_entries__" "__prepare__" "__instancecheck__" "__subclasscheck__"
    "__class_getitem__" "__subclasses__" "__subclasshook__" "__call__" "__len__" "__length_hint__"
    "__getitem__" "__setitem__" "__delitem__" "__missing__" "__iter__" "__reversed__" "__contains__"
    "__next__" "__add__" "__sub__" "__mul__" "__matmul__" "__truediv__" "__floordiv__" "__mod__"
    "__divmod__" "__pow__" "__lshift__" "__rshift__" "__and__" "__xor__" "__or__" "__radd__"
    "__rsub__" "__rmul__" "__rmatmul__" "__rtruediv__" "__rfloordiv__" "__rmod__" "__rdivmod__"
    "__rpow__" "__rlshift__" "__rrshift__" "__rand__" "__rxor__" "__ror__" "__iadd__" "__isub__"
    "__imul__" "__imatmul__" "__itruediv__" "__ifloordiv__" "__imod__" "__ipow__" "__ilshift__"
    "__irshift__" "__iand__" "__ixor__" "__ior__" "__neg__" "__pos__" "__abs__" "__invert__"
    "__complex__" "__int__" "__float__" "__index__" "__round__" "__trunc__" "__floor__" "__ceil__"
    "__enter__" "__exit__" "__aenter__" "__aexit__" "__await__" "__aiter__" "__anext__" "__buffer__"
    "__release_buffer__" "__copy__" "__deepcopy__" "__reduce__" "__reduce_ex__" "__getstate__"
    "__setstate__" "__getnewargs__" "__getnewargs_ex__" "__replace__" "__sizeof__" "__fspath__"
    "__post_init__"))
  (#set! priority 110))

((identifier) @variable.builtin.dunder
  (#any-of? @variable.builtin.dunder
    "__new__" "__init__" "__del__" "__repr__" "__str__" "__bytes__" "__format__" "__lt__" "__le__"
    "__eq__" "__ne__" "__gt__" "__ge__" "__hash__" "__bool__" "__getattr__" "__getattribute__"
    "__setattr__" "__delattr__" "__dir__" "__get__" "__set__" "__delete__" "__set_name__"
    "__init_subclass__" "__mro_entries__" "__prepare__" "__instancecheck__" "__subclasscheck__"
    "__class_getitem__" "__subclasses__" "__subclasshook__" "__call__" "__len__" "__length_hint__"
    "__getitem__" "__setitem__" "__delitem__" "__missing__" "__iter__" "__reversed__" "__contains__"
    "__next__" "__add__" "__sub__" "__mul__" "__matmul__" "__truediv__" "__floordiv__" "__mod__"
    "__divmod__" "__pow__" "__lshift__" "__rshift__" "__and__" "__xor__" "__or__" "__radd__"
    "__rsub__" "__rmul__" "__rmatmul__" "__rtruediv__" "__rfloordiv__" "__rmod__" "__rdivmod__"
    "__rpow__" "__rlshift__" "__rrshift__" "__rand__" "__rxor__" "__ror__" "__iadd__" "__isub__"
    "__imul__" "__imatmul__" "__itruediv__" "__ifloordiv__" "__imod__" "__ipow__" "__ilshift__"
    "__irshift__" "__iand__" "__ixor__" "__ior__" "__neg__" "__pos__" "__abs__" "__invert__"
    "__complex__" "__int__" "__float__" "__index__" "__round__" "__trunc__" "__floor__" "__ceil__"
    "__enter__" "__exit__" "__aenter__" "__aexit__" "__await__" "__aiter__" "__anext__" "__buffer__"
    "__release_buffer__" "__copy__" "__deepcopy__" "__reduce__" "__reduce_ex__" "__getstate__"
    "__setstate__" "__getnewargs__" "__getnewargs_ex__" "__replace__" "__sizeof__" "__fspath__"
    "__post_init__"
    "__name__" "__qualname__" "__module__" "__doc__" "__dict__" "__class__" "__bases__" "__base__"
    "__mro__" "__slots__" "__weakref__" "__annotations__" "__annotate__" "__type_params__"
    "__static_attributes__" "__firstlineno__" "__match_args__" "__classcell__" "__objclass__"
    "__all__" "__file__" "__spec__" "__path__" "__cached__" "__loader__" "__package__"
    "__builtins__" "__globals__" "__closure__" "__code__" "__defaults__" "__kwdefaults__" "__func__"
    "__self__" "__wrapped__" "__traceback__" "__cause__" "__context__" "__suppress_context__"
    "__notes__")
  (#set! priority 105))

((identifier) @variable.builtin.dunder.invalid
  (#lua-match? @variable.builtin.dunder.invalid "^__[a-zA-Z0-9_]+__$")
  (#not-any-of? @variable.builtin.dunder.invalid "__import__" "__debug__" "__build_class__")
  (#set! priority 104))

; Builtin functions of Python 3.14 (documentation, "Built-in Functions") that the nvim-treesitter
; list of `@function.builtin` calls lacks. All the other names of that section, including the
; classes called like functions (`int`, `str`, `list`, `dict`, `type`, `super`, ...), are in the
; plugin list already and look like `len(x)` in a call; in a type position they stay `@type.builtin`.
((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "aiter" "anext"))

; Builtin classes in a class pattern (`case int():`, `case {"k": str(n)}:`) are written like a call,
; so they look like a call of a builtin function: the same two captures as `len(x)`. The exact
; list of the builtin classes of Python 3.14 (documentation, "Built-in Functions"); a class of
; the project (`case Point(x=0):`) and a dotted name (`builtins.int()`) are not touched.
(class_pattern
  .
  (dotted_name
    .
    (identifier) @function.call @function.builtin
    .)
  (#any-of? @function.builtin
    "bool" "bytearray" "bytes" "classmethod" "complex" "dict" "enumerate" "filter" "float"
    "frozenset" "int" "list" "map" "memoryview" "object" "property" "range" "reversed" "set"
    "slice" "staticmethod" "str" "super" "tuple" "type" "zip"))

; Braces of f-string interpolations (`{` `}` of `{x}` and of nested format fields) look like plain
; code, not like the string around them: text color, bold, no italic. A separate capture keeps the
; other `@punctuation.special` of Python (line continuation `\`) unchanged.
(interpolation
  "{" @punctuation.special.interpolation
  "}" @punctuation.special.interpolation)

(format_expression
  "{" @punctuation.special.interpolation
  "}" @punctuation.special.interpolation)
