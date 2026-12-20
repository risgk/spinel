# `inline: true` on an ffi_func: no extern of its own, the call names the
# function as the C in scope declares it. A static inline function of an
# ffi_source fragment has no symbol for an extern to bind to; this calls it.
module InlineFfi
  ffi_source <<~C
    #include <stdint.h>
    static inline intptr_t inline_ffi_twice(intptr_t value) { return value * 2; }
    static inline double inline_ffi_half(double value) { return value / 2; }
  C
  ffi_func :inline_ffi_twice, [:long], :long, inline: true
  ffi_func :inline_ffi_half, [:double], :double, inline: true
  ffi_func :abs, [:int], :int, inline: true
end

puts InlineFfi.inline_ffi_twice(21)
puts InlineFfi.inline_ffi_half(5.0)
puts InlineFfi.abs(-7)
