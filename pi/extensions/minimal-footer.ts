import { basename } from "node:path";
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { truncateToWidth } from "@earendil-works/pi-tui";

export default function (pi: ExtensionAPI) {
  pi.on("session_start", (_event, ctx) => {
    if (ctx.mode !== "tui") return;
    ctx.ui.setFooter((tui, theme, data) => ({
      dispose: data.onBranchChange(() => tui.requestRender()),
      invalidate() {},
      render(width) {
        const branch = data.getGitBranch();
        const percent = ctx.getContextUsage()?.percent;
        const parts = [
          theme.fg("accent", basename(ctx.cwd) || ctx.cwd),
          ...(branch ? [theme.fg("muted", branch)] : []),
          theme.fg("muted", ctx.model?.id ?? "no model"),
          ...(percent != null
            ? [theme.fg(percent >= 90 ? "error" : percent >= 70 ? "warning" : "muted", `ctx ${Math.round(percent)}%`)]
            : []),
        ];
        const lines = [parts.join(theme.fg("dim", " · "))];
        const statuses = [...data.getExtensionStatuses().values()].filter(Boolean);
        if (statuses.length) lines.push(statuses.join("  "));
        return lines.map((line) => truncateToWidth(line, width));
      },
    }));
  });
}
