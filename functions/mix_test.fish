function mix_test
MIX_ENV=test mix ecto.migrate
MIX_ENV=test mix test
end
