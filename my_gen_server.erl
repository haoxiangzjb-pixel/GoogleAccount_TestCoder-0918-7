-module(my_gen_server).
-behaviour(gen_server).

%% API
-export([start_link/0, init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-record(state, {data = #{}}).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init([]) ->
    {ok, #state{}}.

handle_call({get, Key}, _From, State) ->
    Reply = maps:get(Key, State#state.data, undefined),
    {reply, Reply, State};

handle_call({set, Key, Value}, _From, State) ->
    NewState = State#state{data = maps:put(Key, Value, State#state.data)},
    {reply, ok, NewState};

handle_call(_Request, _From, State) ->
    Reply = unknown_request,
    {reply, Reply, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%%====================================================================
%% Internal functions
%%====================================================================