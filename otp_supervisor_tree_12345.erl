%% OTP Application with Supervisor Tree
%% This module demonstrates a complete OTP application structure with a supervisor and worker processes

-module(otp_supervisor_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_worker/0, get_worker_pid/0]).

%% Supervisor and application implementation
-module(otp_supervisor_tree_12345_sup).
-behaviour(supervisor).

%% Supervisor callbacks
-export([start_link/0]).
-export([init/1]).

%% Worker process
-module(otp_supervisor_tree_12345_worker).
-behaviour(gen_server).

%% Worker API
-export([start_link/0, ping/0, get_count/0, reset_count/0]).

%% Worker gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% Records for state
-record(worker_state, {count = 0}).

%%%===================================================================
%%% Application API
%%%===================================================================

start(_StartType, _StartArgs) ->
    otp_supervisor_tree_12345_sup:start_link().

stop(_State) ->
    ok.

start_worker() ->
    supervisor:start_child(otp_supervisor_tree_12345_sup, worker_spec()).

get_worker_pid() ->
    case whereis(otp_supervisor_tree_12345_worker) of
        undefined -> {error, not_found};
        Pid -> {ok, Pid}
    end.

%%%===================================================================
%%% Supervisor callbacks
%%%===================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    ChildSpecs = [
        worker_spec()
    ],
    
    {ok, {SupFlags, ChildSpecs}}.

worker_spec() ->
    #{id => otp_supervisor_tree_12345_worker,
      start => {otp_supervisor_tree_12345_worker, start_link, []},
      restart => permanent,
      shutdown => 5000,
      type => worker,
      modules => [otp_supervisor_tree_12345_worker]}.

%%%===================================================================
%%% Worker gen_server callbacks
%%%===================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

ping() ->
    gen_server:call(?MODULE, ping).

get_count() ->
    gen_server:call(?MODULE, get_count).

reset_count() ->
    gen_server:call(?MODULE, reset_count).

init([]) ->
    {ok, #worker_state{}}.

handle_call(ping, _From, State) ->
    NewCount = State#worker_state.count + 1,
    {reply, {pong, NewCount}, State#worker_state{count = NewCount}};
    
handle_call(get_count, _From, State) ->
    {reply, State#worker_state.count, State};
    
handle_call(reset_count, _From, State) ->
    {reply, ok, State#worker_state{count = 0}};
    
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.