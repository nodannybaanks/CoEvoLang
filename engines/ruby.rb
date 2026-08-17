require "json"

engine = "ruby"
begin
  request = JSON.parse(STDIN.gets || "")
  value = request["value"]
  result = case request["op"]
           when "echo" then value
           when "reverse" then value.is_a?(String) ? value.reverse : raise("string_required")
           when "error" then raise("requested_error")
           else raise("unsupported_operation")
           end
  puts JSON.generate({ok: true, engine: engine, value: result})
rescue => error
  puts JSON.generate({ok: false, engine: engine, error: error.message})
end
