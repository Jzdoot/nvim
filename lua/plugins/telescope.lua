return {
	{
		'nvim-telescope/telescope.nvim',
		version = '*',
		dependencies = {
			'nvim-lua/plenary.nvim',
			{
				'nvim-telescope/telescope-fzf-native.nvim',
				build =
				'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install'
			} --,
			-- {
			-- 	'nvim-telescope/telescope-fzf-native.nvim',
			-- 	build = 'make',
			-- 	config = function()
			-- 		require("telescope").load_extension("fzf")
			-- 	end
			-- }
		},
		config = function()
			require("telescope").setup {
				defaults = {
					mappings = {
						i = {
							["<c-n>"] = "move_selection_previous",
							["<c-p>"] = "move_selection_next",
						}
					},
					pickers = {

					},
					extensions = {
						-- fzf = {}
					}
				}
			}

			local tele = require("telescope.builtin")
			vim.keymap.set("n", "<space>.", tele.find_files)
			vim.keymap.set("n", "<space>gg", require("jzdoot.custom.multigrep").live_multigrep)
			vim.keymap.set("n", "<space>i", tele.lsp_implementations)
			vim.keymap.set("n", "<space>gh", tele.help_tags)
			vim.keymap.set("n", "<space>en", function()
				tele.find_files {
					cwd = vim.fn.stdpath("config")
				}
			end)
			vim.keymap.set("n", "<space>o", tele.quickfix)
		end
	},
}
