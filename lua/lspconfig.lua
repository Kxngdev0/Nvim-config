local lsp_servers = {
    go = {
        name = "gopls",
        cmd = {"gopls"},
        settings ={
            gopls ={
                analyses ={
                    unusedparams = true,
                    shadow = true,
                },
                staticcheck = true,
            },
        },

    },

    lua = {
        name = "lua_ls",
        cmd = { "lua-language-server" },
        settings = {
            Lua = {
                diagnostics = {
                    globals = {"vim"},
                },
                workspace = {
                    checkThirdParty = false,
                },
                telemetry = {
                    enable = false,
                },
            },
        },
    },
}

for ft, config in pairs(lsp_servers) do
    vim.api.nvim_create_autocmd("FileType",{
        pattern = ft,
        callback = function()
            if not config.cmd or #config.cmd == 0 or vim.fn.executable(config.cmd[1]) == 0 then
                return
            end
            local root = vim.fs.find({".git","package.json","init.lua","go.mod","pyproject.toml","Cargo.toml"},{upward = true, path = vim.api.nvim_buf_get_name(0)})
            local root_dir = root[1] and vim.fs.dirname(root[1]) or vim.fn.getcwd()

            vim.lsp.start({
                name = config.name,
                cmd = config.cmd,
                root_dir = root_dir
            })
        end,
    })
end

vim.api.nvim_create_autocmd("LspAttach",{
    callback = function(args)
        vim.bo[args.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
        vim.bo[args.buf].completefunc = "v:lua.vim.lsp.omnifunc"
        local opts = {buffer = args.buf}
        vim.keymap.set("n","gd",vim.lsp.buf.definition,opts)
        vim.keymap.set("n","K",vim.lsp.buf.hover,opts)
        vim.keymap.set("n","gr",vim.lsp.buf.references,opts)
        vim.keymap.set("i","<C-Space>","<C-x><C-o>",opts)

        vim.keymap.set("n","<leader>q",vim.diagnostic.setloclist, opts)
        local client = args.data and args.data.client_id and vim.lsp.get_client_by_id(args.data.client_id)
            if client and client.id and vim.lsp.completion then
                vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
            end
        
    end,   
})


