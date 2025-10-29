%% OTP Application Supervisor Tree
%% This module demonstrates a complete OTP supervision tree

-module(otp_supervisor_tree_12345).
-behaviour(supervisor).

-export([start_link/0, init/1]).

%% Helper function to start the supervisor
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor initialization
init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        % Example worker process
        #{id => example_worker,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]},
        
        % Another example worker
        #{id => example_gen_server,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]}
    ],
    
    % Supervisor strategy configuration
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 100},
    
    {ok, {SupFlags, ChildSpecs}}.

%% The supervision tree structure:
%% 
%% Application Root (simple_app_app)
%% └── Supervisor (simple_app_sup)
%%     ├── Worker Process (simple_worker)
%%     └── Additional Worker Process (simple_worker)
%%
%% This follows OTP best practices with:
%% - A one_for_one restart strategy
%% - Maximum restart intensity of 10 per 100 seconds
%% - Each worker has a unique ID and proper shutdown timeout