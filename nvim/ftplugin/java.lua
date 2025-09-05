local jdtls = require("jdtls")

-- Updated root markers to include more common Java project files
local root_markers = {'gradlew', 'mvnw', '.git', 'pom.xml', 'packageInfo'}
local root_dir = require("jdtls.setup").find_root(root_markers)
local home = os.getenv("HOME")
local eclipse_workspace = home .. "/.local/share/eclipse/" .. vim.fn.fnamemodify(root_dir, ":p:h:t")

-- Use Mason's lombok path
local lombok_path = home .. "/.local/share/nvim/mason/packages/jdtls/lombok.jar"

local config = {
  cmd = {
    "jdtls",
    "--jvm-arg=-javaagent:" .. lombok_path,
    "-configuration", home .. "/.local/share/nvim/mason/packages/jdtls/config",
    "-data", eclipse_workspace,
  },
  root_dir = root_dir,
  init_options = {
    bundles = {},
  },
  settings = {
    java = {
      sources = {
        organizeImports = {
          starThreshold = 9999,
          staticStarThreshold = 9999,
        },
      },
      format = {
        enabled = true,
      },
      signatureHelp = { enabled = true },
      contentProvider = { preferred = 'fernflower' },
      -- Add these to enable more features
      completion = {
        favoriteStaticMembers = {
          "org.junit.Assert.*",
          "org.junit.Assume.*",
          "org.junit.jupiter.api.Assertions.*",
          "org.junit.jupiter.api.Assumptions.*",
          "org.junit.jupiter.api.DynamicContainer.*",
          "org.junit.jupiter.api.DynamicTest.*",
        },
      },
      configuration = {
        runtimes = {
          {
            name = "JavaSE-17",
            path = "/path/to/your/java-17-openjdk", -- Adjust this path
          },
        },
      },
    },
  },
  on_attach = function(client, bufnr)
    -- LazyVim's default on_attach
    require("lazyvim.util").on_attach(function(client, bufnr)
      -- your additional on_attach functions here if needed
    end)
    
    -- Enable jdtls specific features
    jdtls.setup.add_commands()
    
    -- Add any keymaps specific to java files here
    local opts = { buffer = bufnr }
    vim.keymap.set("n", "<leader>co", jdtls.organize_imports, opts)
    vim.keymap.set("n", "<leader>ct", jdtls.test_class, opts)
    vim.keymap.set("n", "<leader>cm", jdtls.test_nearest_method, opts)
  end,
}

-- Start jdtls
jdtls.start_or_attach(config)

