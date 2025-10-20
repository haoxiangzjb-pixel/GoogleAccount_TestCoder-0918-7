-module(tdliiyip_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

%% API functions
start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%% Supervisor callbacks
init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},

    ChildSpecs = [
        % 添加你的子进程规格
        % 示例：
        #{id => example_worker,
          start => {example_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_worker]}
    ],
    
    {ok, {SupFlags, ChildSpecs}}.