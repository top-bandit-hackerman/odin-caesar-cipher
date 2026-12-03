def caesar_cipher(plaintext, shift_factor)
  plaintext = plaintext.split('')
  ciphertext = ''

  for char in plaintext do

    unless (char.ord.between?(65, 90) || char.ord.between?(97, 122))
      ciphertext += char
      next
    end
    
    char_is_lowercase = (char == char.downcase)
    char = char.downcase
    
    char_ascii_code = char.ord

    if (char_ascii_code + shift_factor) > 122
      overflow = (122 - (char_ascii_code + shift_factor)).abs
      char_shifted_code = 96 + overflow
    elsif (char_ascii_code + shift_factor) < 97
      overflow = (97 - (char_ascii_code + shift_factor)).abs
      char_shifted_code = 123 - overflow
    else
      char_shifted_code = char_ascii_code + shift_factor
    end

     shifted_char = char_shifted_code.chr

     unless (char_is_lowercase)
       shifted_char = shifted_char.upcase
     end

     ciphertext += shifted_char
  end

  puts ciphertext
end