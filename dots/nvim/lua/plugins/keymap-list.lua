return {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
        preset = 'helix',
        specs = {
            { 'ys', group = 'surround add' },
            { 'yS', group = 'surround add (new lines)' },
            { 'ds', group = 'surround delete' },
            { 'cs', group = 'surround change' },
            { 'cS', group = 'surround change (new lines)' },

            -- visual mode
            { 'S', group = 'surround selection', mode = 'x' },
            { 'gS', group = 'surround selection (new lines)', mode = 'x' },

            -- insert mode
            { '<C-g>', group = 'surround cursor', mode = 'i' },
        },
    },
}
