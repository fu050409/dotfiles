export let eggs = #{
    // Deploy only explicitly listed, distributable skills. See docs/agent-skills.md.
    "agent-skills": #{
        targets: #{
            himalaya: "~/.agents/skills/himalaya",
            "project-context": "~/.agents/skills/project-context",
            "engineering-defaults": "~/.agents/skills/engineering-defaults",
        },
        enabled: true,
        strategy: "put",
    },
    alacritty: #{
        targets: "~/.config/alacritty",
        templates: ["alacritty.toml"],
        enabled: true,
        strategy: "merge",
    },
    helix: #{
        targets: "~/.config/helix",
        templates: ["config.toml"],
        enabled: true,
        strategy: "merge",
    },
    yazi: #{
        targets: "~/.config/yazi",
        templates: ["theme.toml", "yazi.toml"],
        enabled: true,
        strategy: "merge",
    },
    herdr: #{
        targets: "~/.config/herdr",
        templates: ["config.toml"],
        enabled: true,
        strategy: "merge",
    },
    rio: #{
        targets: if SYSTEM.platform == "Windows" {
            "~/AppData/Local/rio"
        } else {
            "~/.config/rio"
        },
        templates: ["config.toml"],
        enabled: true,
        strategy: "merge",
    },
    niri: #{
        targets: "~/.config/niri",
        enabled: SYSTEM.platform == "Linux",
        strategy: "merge",
    },
    winc: #{
        targets: #{
            "config.json": if SYSTEM.platform == "Mac OS" {
                "~/Library/Application Support/winc/config.json"
            } else if SYSTEM.platform == "Windows" {
                "~/AppData/Roaming/winc/config.json"
            } else {
                "~/.config/winc/config.json"
            },
        },
        enabled: true,
        strategy: "put",
    },
}
