local language_query

local function code_language_labels(ctx)
    language_query = language_query
        or vim.treesitter.query.parse("markdown", "(fenced_code_block (info_string (language) @language))")

    local marks = {}
    local icons = require("mini.icons")
    for _, node in language_query:iter_captures(ctx.root, ctx.buf) do
        local row, col = node:range()
        local name = vim.treesitter.get_node_text(node, ctx.buf)
        local filetype = vim.filetype.match({ filename = "a." .. name }) or name
        local icon, icon_hl = icons.get("filetype", filetype)
        marks[#marks + 1] = {
            conceal = false,
            start_row = row,
            start_col = col,
            opts = {
                virt_text_pos = "eol",
                virt_text = {
                    { "  " .. icon .. " ", { "RenderMarkdownCode", icon_hl } },
                    { name .. " ", "RenderMarkdownCode" },
                },
            },
        }
    end
    return marks
end

return {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
        win_options = {
            conceallevel = { default = 0, rendered = 0 },
        },
        code = {
            background_inset = 0,
            conceal_delimiters = false,
            -- The built-in border and label draw over the fence text.
            border = "none",
            language = false,
        },
        custom_handlers = {
            markdown = { extends = true, parse = code_language_labels },
        },
    },
}
