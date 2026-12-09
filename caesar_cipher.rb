# frozen_string_literal: true

def caesar_cipher(plaintext, shift_factor)
  plaintext = plaintext.split('')

  ciphertext = plaintext.map do |char|
    next char unless alphabet_letter?(char)

    char_is_lowercase = lowercase?(char)
    shifted_char = shift_char(char, shift_factor)

    char_is_lowercase ? shifted_char : shifted_char.upcase
  end

  ciphertext.join('')
end

def shift_char_code(char_code, shift_factor, overflow)
  case overflow
  when 'positive'
    overflow = (122 - (char_code + shift_factor)).abs
    96 + overflow
  when 'negative'
    overflow = (97 - (char_code + shift_factor)).abs
    123 - overflow
  when 'no_overflow'
    char_code + shift_factor
  end
end

def shift_char(char, shift_factor)
  char = char.downcase

  char_code = char.ord

  shifted_char_code = if (char_code + shift_factor) > 122
                        shift_char_code(char_code, shift_factor, 'positive')
                      elsif (char_code + shift_factor) < 97
                        shift_char_code(char_code, shift_factor, 'negative')
                      else
                        shift_char_code(char_code, shift_factor, 'no_overflow')
                      end

  shifted_char_code.chr
end

def alphabet_letter?(char)
  char.ord.between?(65, 90) || char.ord.between?(97, 122)
end

def lowercase?(char)
  (char == char.downcase)
end
