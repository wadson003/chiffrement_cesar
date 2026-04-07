def caesar_cipher(string, shift)
  result= ""

string.each_char do |char|
  if char.match?(/[a-z]/)
    base = 'a'.ord
    shifted_char =((char.ord - base + shift) % 26) + base
    result +=shifted_char.chr
  elsif char.match?(/[A-Z]/)
    base = 'A'.ord
    shifted_char =((char.ord - base + shift) % 26) + base
    result += shifted_char.chr
  else
    result +=char
  end
end
result
end

puts caesar_cipher("Grammaire", 5)