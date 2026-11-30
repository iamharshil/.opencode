import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

export default function (pi: ExtensionAPI) {
  for (const name of ["q", "exit"]) {
    pi.registerCommand(name, {
      description: "Exit Pi cleanly",
      handler: async (_args, ctx) => {
        ctx.shutdown();
      },
    });
  }
}
