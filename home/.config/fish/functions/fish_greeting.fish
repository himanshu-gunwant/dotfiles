function fish_greeting
    # ── Himanshu ASCII banner (unchanged) ──
    echo -ne '\x1b[38;5;16m'  # Set colour to primary
    cat ~/.config/fish/himanshu.txt 2> /dev/null
    set_color normal

    # ── GIF + Fastfetch side-by-side ──
    if test -n "$KITTY_PID"; and command -v kitten &>/dev/null; and command -v fastfetch &>/dev/null
        # Pick a random GIF from the gifs folder
        set -l gif_dir "$HOME/Customisations/Kitty/gifs"
        set -l gifs $gif_dir/*.gif

        if test (count $gifs) -gt 0
            # Pick a random gif
            set -l idx (math (random) % (count $gifs) + 1)
            set -l random_gif $gifs[$idx]

            # GIF dimensions in terminal cells
            set -l gif_width 25
            set -l gif_height 12

            # Capture fastfetch output
            set -l ff_output (fastfetch --key-padding-left 5 2>/dev/null)
            set -l ff_lines (count $ff_output)

            # Total height needed
            set -l total_height $gif_height
            if test $ff_lines -gt $gif_height
                set total_height $ff_lines
            end

            # Reserve vertical space
            for i in (seq $total_height)
                echo ""
            end

            # Move cursor back up to the start of reserved block
            printf "\033[%dA" $total_height

            # Use kitten icat --place to render GIF at the current screen position.
            # The --place flag positions the image relative to the screen origin (0,0 = top-left).
            # The Himanshu banner is ~6 lines, so the GIF should start at approximately row 6.
            # We use a trick: save cursor position, query it, then place the image there.

            # Instead of fragile cursor queries, we use the fact that icat --place with
            # --unicode-placeholder renders the GIF in the reserved blank space.
            # We simply position at column 0, and let the terminal handle the row.

            # Calculate the screen row where our reserved block starts
            # After the Himanshu banner (6 lines), the cursor was at the line right after.
            # We then printed $total_height blank lines and moved back up.
            # The Himanshu text is 6 lines. Account for the p10k/starship prompt lines = 0 at greeting time.
            set -l gif_row 6

            # Display the animated GIF
            kitten icat \
                --place {$gif_width}x{$gif_height}@0x{$gif_row} \
                --scale-up \
                --z-index -1 \
                --align left \
                "$random_gif" 2>/dev/null

            # Print fastfetch output with left padding (to the right of the GIF)
            set -l pad (string repeat -n (math $gif_width + 3) " ")
            for line in $ff_output
                echo "$pad$line"
            end

            # Move cursor down if fastfetch was shorter than GIF
            if test $ff_lines -lt $gif_height
                for i in (seq (math $gif_height - $ff_lines))
                    echo ""
                end
            end
        else
            command -v fastfetch &>/dev/null && fastfetch --key-padding-left 5
        end
    else
        command -v fastfetch &>/dev/null && fastfetch --key-padding-left 5
    end
end
