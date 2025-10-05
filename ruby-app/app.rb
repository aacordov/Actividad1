require 'socket'

server = TCPServer.new('0.0.0.0', 4567)
puts "Servidor Ruby escuchando en el puerto 4567..."

loop do
  client = server.accept
  client.puts "HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\n\r\nHola desde Ruby! by Allan Cordova"
  client.close
end