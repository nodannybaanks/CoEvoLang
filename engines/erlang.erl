-module(coevolang_erlang).
-export([main/1]).

main(_Args) ->
    case io:get_line("") of
        eof -> io:format("{\"ok\":false,\"engine\":\"erlang\",\"error\":\"empty_input\"}~n");
        Line ->
            case string:find(Line, "\"op\":\"error\"") of
                nomatch -> io:format("{\"ok\":true,\"engine\":\"erlang\",\"value\":\"hello\"}~n");
                _ -> io:format("{\"ok\":false,\"engine\":\"erlang\",\"error\":\"requested_error\"}~n")
            end
    end.
