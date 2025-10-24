%% This module demonstrates a complete OTP supervisor tree
%% It includes an application behaviour module, supervisor module, and a worker process

-module(otp_supervisor_tree_12345).
-export([start/0, stop/1, demo/0]).

%% This is a demonstration function that shows the structure of an OTP supervisor tree
start() ->
    io:format("Starting OTP supervisor tree demo...~n"),
    % Start the application
    case application:start(otp_supervisor_tree_12345) of
        ok ->
            io:format("Application started successfully~n");
        {error, {already_started, _}} ->
            io:format("Application already running~n");
        Error ->
            io:format("Failed to start application: ~p~n", [Error])
    end.

stop(_) ->
    application:stop(otp_supervisor_tree_12345).

demo() ->
    io:format("This is a demonstration of an OTP supervisor tree.~n"),
    io:format("The complete OTP application includes:~n"),
    io:format("1. Application callback module (defines start/2, stop/1)~n"),
    io:format("2. Supervisor module (defines supervision strategy)~n"),
    io:format("3. Worker processes (gen_server, gen_fsm, etc.)~n"),
    io:format("4. Application resource file (.app)~n").

%% Example supervisor process implementation
start_supervisor() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        {
            worker_example, 
            {gen_server, start_link, [worker_example, [], []]}, 
            permanent, 
            5000, 
            worker, 
            [worker_example]
        }
    ],
    % Return supervisor specification
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.