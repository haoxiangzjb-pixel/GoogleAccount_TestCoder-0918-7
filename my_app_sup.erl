-module(my_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpecs = [
        {my_worker1, {my_worker, start_link, [worker1]}, 
         permanent, 5000, worker, [my_worker]},
        {my_worker2, {my_worker, start_link, [worker2]}, 
         permanent, 5000, worker, [my_worker]}
    ],
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.