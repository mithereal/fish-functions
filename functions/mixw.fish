function mixw --description 'Compile Elixir and view separated, color-coded warnings in bat'
    mix compile --force --all-warnings &| sed 's/\x1b\[[0-9;]*m//g' | awk '/^warning:/ {print "\n" "────────────────────────────────────────────────────────────────────────────────\n"} {print}' | bat --language=elixir --style=grid,numbers
end
