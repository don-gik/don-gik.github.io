require 'rouge'

module Rouge
  module Lexers
    class CustomAsm < RegexLexer
      title "ASM"
      desc "x86-64 Assembly (NASM syntax)"
      tag 'asm'
      aliases 'nasm', 'x86asm'

      state :root do
        rule %r/\s+/, Text
        rule %r/;.*$/, Comment::Single # Comments

        # Section + section name (section -> orange, .text -> blue)
        # 초록색을 원하시면 Name::Function 대신 Name::Tag 로 바꾸세요.
        rule %r/\b(section|segment)(\s+)([a-zA-Z0-9_.$]+)/i do
          groups Keyword::Declaration, Text, Name::Function
        end

        # Global/Extern + symbol name (global -> orange, _start -> blue)
        rule %r/\b(global|extern)(\s+)([a-zA-Z_.$][a-zA-Z0-9_.$]*)/i do
          groups Keyword::Declaration, Text, Name::Function
        end

        # Data definitions & other directives (orange)
        rule %r/\b(?:bits|default|rel|db|dw|dd|dq|resb|resw|resd|resq|equ|times)\b/i, Keyword::Declaration

        # Size specifiers
        rule %r/\b(?:byte|word|dword|qword|tword|oword|yword|zword|ptr)\b/i, Keyword::Type

        # Registers (default white)
        rule %r/\b(?:r[a-d]x|r[bs]p|r[sd]i|r(?:8|9|1[0-5])[dwb]?|e[a-d]x|e[bs]p|e[sd]i|[a-d]x|[bs]p|[sd]i|[a-d][hl]|rip|eip|cs|ds|es|fs|gs|ss|xmm\d+|ymm\d+|zmm\d+)\b/i, Name

        # Instructions (purple)
        rule %r/\b(?:mov|movzx|movsx|lea|push|pop|add|sub|imul|idiv|mul|div|inc|dec|neg|and|or|xor|not|shl|shr|sal|sar|cmp|test|jmp|je|jne|jz|jnz|jg|jge|jl|jle|ja|jae|jb|jbe|call|ret|syscall|sysenter|nop|int|hlt|cld|std|rep|movsb|stosb|lodsb|scasb|cmpsb)\b/i, Keyword

        # Labels (blue)
        rule %r/[a-zA-Z_.$][a-zA-Z0-9_.$]*:/, Name::Function

        # Numbers (green)
        rule %r/\b0x[0-9a-fA-F]+\b|\b[0-9a-fA-F]+h\b/, Num::Hex
        rule %r/\b0b[01]+\b|\b[01]+b\b/, Num::Bin
        rule %r/\b\d+\b/, Num::Integer

        # Strings
        rule %r/"[^"]*"/, Str::Double
        rule %r/'[^']*'/, Str::Single

        # Operators & Punctuation
        rule %r/[\[\]\+\-\*:,]/, Operator

        # Identifiers
        rule %r/[a-zA-Z_.$][a-zA-Z0-9_.$]*/, Name
      end
    end
  end
end
