{ ... }:
{
  config = {
    nixpkgs.config.allowUnfree = true;

    # Install Man-pages
    enableMan = true;

    viAlias = true;
    vimAlias = true;

    # Highlight and remove extra white spaces
    highlight.ExtraWhitespace.bg = "red";
    # Matches are per-window, so (re)apply on every window/buffer change,
    # and only for real file buffers (not dashboard, oil, terminals, pickers).
    autoCmd =
      let
        callback.__raw = ''
          function()
            if vim.w.extra_ws then
              pcall(vim.fn.matchdelete, vim.w.extra_ws)
              vim.w.extra_ws = nil
            end
            if vim.bo.buftype == "" then
              vim.w.extra_ws = vim.fn.matchadd("ExtraWhitespace", [[\s\+$]])
            end
          end
        '';
      in
      [
        {
          event = [ "BufWinEnter" "WinEnter" "FileType" ];
          inherit callback;
        }
        # The startup dashboard reuses buffer 1 and sets buftype with autocmds disabled.
        {
          event = "User";
          pattern = "SnacksDashboardOpened";
          inherit callback;
        }
      ];
  };
}
