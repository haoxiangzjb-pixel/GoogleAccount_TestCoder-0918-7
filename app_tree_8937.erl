%% OTP Application Supervision Tree
%% This file contains a complete OTP application with supervisor and worker

-module(app_tree_8937).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_worker/0, get_worker_pid/0]).

%% Supervisor
-module(app_tree_8937_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

%% Worker
-module(app_tree_8937_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, ping/1]).

%% gen_server callbacks
-export([init/1,
         handle_call/3,
         handle_cast/2,
         handle_info/2,
         terminate/2,
         code_change/3]).

%% Application callbacks implementation
start(_StartType, _StartArgs) ->
    app_tree_8937_sup:start_link().

stop(_State) ->
    ok.

start_worker() ->
    supervisor:start_child(app_tree_8937_sup, worker_spec()).

get_worker_pid() ->
    case supervisor:get_children(app_tree_8937_sup) of
        {ok, Pids} ->
            case Pids of
                [WorkerPid|_] -> WorkerPid;
                [] -> undefined
            end;
        _ -> undefined
    end.

%% Supervisor implementation
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpecs = [
        worker_spec()
    ],
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.

worker_spec() ->
    #{id => app_tree_8937_worker,
      start => {app_tree_8937_worker, start_link, []},
      restart => permanent,
      shutdown => 5000,
      type => worker,
      modules => [app_tree_8937_worker]}.

%% Worker implementation
start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

ping(Pid) ->
    gen_server:call(Pid, ping).

init([]) ->
    {ok, #{status => running}}.

handle_call(ping, _From, State) ->
    {reply, pong, State};
handle_call(_Request, _From, State) ->
    {reply, ignored, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.