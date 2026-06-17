return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "intelephense", "emmet_language_server" },
                automatic_installation = true,
            })
        end,
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            local lspconfig = require("lspconfig")
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

                lspconfig.intelephense.setup({
                    capabilities = capabilities,
                    settings = {
                        intelephense = {
                            stubs = {
                                "apache", "bcmath", "bz2", "calendar", "com_dotnet", "core", "ctype",
                                "curl", "date", "dba", "dom", "enchant", "exif", "fileinfo", "filter",
                                "fpm", "ftp", "gd", "hash", "iconv", "imap", "intl", "json", "ldap",
                                "libxml", "mbstring", "mcrypt", "meta", "mysqli", "oci8", "odbc",
                                "openssl", "pcntl", "pcre", "pdo", "pgsql", "phar", "posix", "pspell",
                                "readline", "recode", "reflection", "session", "shmop", "simplexml",
                                "snmp", "soap", "sockets", "sodium", "spl", "sqlite3", "standard",
                                "superglobals", "sysvmsg", "sysvsem", "sysvshm", "tidy", "tokenizer",
                                "xml", "xmlreader", "xmlrpc", "xmlwriter", "xsl", "zip", "zlib",
                            },
                            files = {
                                maxSize = 5000000,
                            },
                        },
                    },
                })
            lspconfig.emmet_language_server.setup({
                capabilities = capabilities,
                filetypes = { "html", "twig", "css", "javascript", "typescript", "javascriptreact", "typescriptreact", "svelte" },
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(e)
                    local opts = { buffer = e.buf }
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
                    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
                    vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
                    vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
                end,
            })
        end,
    },
}
