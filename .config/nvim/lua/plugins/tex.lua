-- LaTeX papers: VimTeX compiles with latexmk (reading the project's latexmkrc,
-- including its out_dir) and previews in Skim with SyncTeX both ways.
--
-- Forward search goes through Skim's displayline script rather than VimTeX's
-- built-in Skim viewer, because displayline's -g flag keeps Skim in the
-- background: -r reloads the PDF, -g does not bring Skim to the foreground.
-- After every successful build Skim follows the cursor without taking focus.
--
-- Inverse search: Skim > Settings > Sync, preset "Custom", command `nvim`,
-- arguments `--headless -c "VimtexInverseSearch %line '%file'"`.
return {
  {
    "lervag/vimtex",
    init = function()
      -- Never open the quickfix list after a build; <localleader>le opens it.
      vim.g.vimtex_quickfix_mode = 0

      vim.g.vimtex_view_method = "general"
      vim.g.vimtex_view_general_viewer = "/Applications/Skim.app/Contents/SharedSupport/displayline"
      vim.g.vimtex_view_general_options = "-r -g @line @pdf @tex"
      -- The autocmd below views after every build, including the first.
      vim.g.vimtex_view_automatic = 0

      vim.api.nvim_create_autocmd("User", {
        pattern = "VimtexEventCompileSuccess",
        callback = function()
          if vim.bo.filetype == "tex" then
            vim.cmd("VimtexView")
          end
        end,
      })
    end,
  },
}
