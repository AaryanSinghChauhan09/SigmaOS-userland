# Command Metadata

Read this before adding or changing commands in `bin/`.

Commands in `bin/` can declare CLI metadata in comments near the top of the
file. `bin/sigmaos` scans the first 80 lines, and tests expect command metadata
to remain valid.

Supported metadata keys:

- `# sigmaos:group=...` - override the command group inferred from the filename
- `# sigmaos:name=...` - override the command name inferred from the filename
- `# sigmaos:summary=...` - short help text
- `# sigmaos:args=...` - usage arguments
- `# sigmaos:subcommand=<args> — <summary>` - one line per subcommand, for a command that takes subcommands (`sigmaos bar use <id>`, `sigmaos bar reset`, ...); listings and help show each on its own row with its own summary, and `args` is derived from them
- `# sigmaos:examples=...` - examples separated with ` | `
- `# sigmaos:alias=...` / `# sigmaos:aliases=...` - alternate routes
- `# sigmaos:hidden=true` - hide from default command listings
- `# sigmaos:requires-sudo=true` - mark commands that require sudo

Only use `sigmaos:examples` where there are args that need explaining.

Prefer explicit metadata for user-facing commands. Keep routes consistent with
the filename unless there is a deliberate alias or compatibility route.

Example:

```bash
# sigmaos:summary=Take a screenshot
# sigmaos:args=[smart|region|windows|fullscreen] [slurp|copy]
# sigmaos:examples=sigmaos screenshot | sigmaos capture screenshot region
```
