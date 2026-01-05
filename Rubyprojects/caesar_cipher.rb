# --- PART 1: The Recipe (Definition) ---
def caesar_cipher(string, shift)
  # Split string into characters and check each one
  cipher_array = string.chars.map do |char|
    if char.match?(/[a-zA-Z]/)
      # Check if uppercase (starts at 65) or lowercase (starts at 97)
      base = char.ord < 91 ? 65 : 97
      
      # The Shift Math: (Current - Base + Shift) % 26 + Base
      new_char_code = ((char.ord - base + shift) % 26) + base
      new_char_code.chr
    else
      # If not a letter (like ! or space), keep it the same
      char
    end
  end
  # Join them back into a string
  cipher_array.join
end

# --- PART 2: The Action (Call) ---
# This must be at the BOTTOM
puts caesar_cipher("What a string!", 1)

