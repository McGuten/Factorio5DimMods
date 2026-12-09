data:extend(
    {
        {
            type = "technology",
            name = "5d-worker-robots-battery-1",
            icons = {
                {
                    icon = "__base__/graphics/technology/worker-robots-speed.png",
                    icon_size = 256
                },
                {
                    icon = "__core__/graphics/icons/technology/constants/constant-battery.png",
                    icon_size = 128,
                    shift = {100, 100}
                }
            },
            icon_size = 256,
            effects = {
                {
                    type = "worker-robot-battery",
                    modifier = 0.2
                }
            },
            prerequisites = {"robotics"},
            unit = {
                count = 50,
                ingredients = {
                    {"automation-science-pack", 1},
                    {"logistic-science-pack", 1},
                    {"chemical-science-pack", 1}
                },
                time = 30
            },
            upgrade = true,
            order = "c-k-f-a"
        },
        {
            type = "technology",
            name = "5d-worker-robots-battery-2",
            icons = {
                {
                    icon = "__base__/graphics/technology/worker-robots-speed.png",
                    icon_size = 256
                },
                {
                    icon = "__core__/graphics/icons/technology/constants/constant-battery.png",
                    icon_size = 128,
                    shift = {100, 100}
                }
            },
            icon_size = 256,
            effects = {
                {
                    type = "worker-robot-battery",
                    modifier = 0.2
                }
            },
            prerequisites = {"5d-worker-robots-battery-1"},
            unit = {
                count = 100,
                ingredients = {
                    {"automation-science-pack", 1},
                    {"logistic-science-pack", 1},
                    {"chemical-science-pack", 1}
                },
                time = 30
            },
            upgrade = true,
            order = "c-k-f-b"
        },
        {
            type = "technology",
            name = "5d-worker-robots-battery-3",
            icons = {
                {
                    icon = "__base__/graphics/technology/worker-robots-speed.png",
                    icon_size = 256
                },
                {
                    icon = "__core__/graphics/icons/technology/constants/constant-battery.png",
                    icon_size = 128,
                    shift = {100, 100}
                }
            },
            icon_size = 256,
            effects = {
                {
                    type = "worker-robot-battery",
                    modifier = 0.25
                }
            },
            prerequisites = {"5d-worker-robots-battery-2"},
            unit = {
                count = 150,
                ingredients = {
                    {"automation-science-pack", 1},
                    {"logistic-science-pack", 1},
                    {"chemical-science-pack", 1},
                    {"utility-science-pack", 1}
                },
                time = 60
            },
            upgrade = true,
            order = "c-k-f-c"
        },
        {
            type = "technology",
            name = "5d-worker-robots-battery-4",
            icons = {
                {
                    icon = "__base__/graphics/technology/worker-robots-speed.png",
                    icon_size = 256
                },
                {
                    icon = "__core__/graphics/icons/technology/constants/constant-battery.png",
                    icon_size = 128,
                    shift = {100, 100}
                }
            },
            icon_size = 256,
            effects = {
                {
                    type = "worker-robot-battery",
                    modifier = 0.30
                }
            },
            prerequisites = {"5d-worker-robots-battery-3"},
            unit = {
                count = 250,
                ingredients = {
                    {"automation-science-pack", 1},
                    {"logistic-science-pack", 1},
                    {"chemical-science-pack", 1},
                    {"utility-science-pack", 1}
                },
                time = 60
            },
            upgrade = true,
            order = "c-k-f-d"
        },
        {
            type = "technology",
            name = "5d-worker-robots-battery-5",
            icons = {
                {
                    icon = "__base__/graphics/technology/worker-robots-speed.png",
                    icon_size = 256
                },
                {
                    icon = "__core__/graphics/icons/technology/constants/constant-battery.png",
                    icon_size = 128,
                    shift = {100, 100}
                }
            },
            icon_size = 256,
            effects = {
                {
                    type = "worker-robot-battery",
                    modifier = 0.35
                }
            },
            prerequisites = {"5d-worker-robots-battery-4"},
            unit = {
                count = 500,
                ingredients = {
                    {"automation-science-pack", 1},
                    {"logistic-science-pack", 1},
                    {"chemical-science-pack", 1},
                    {"production-science-pack", 1},
                    {"utility-science-pack", 1}
                },
                time = 60
            },
            upgrade = true,
            order = "c-k-f-e"
        },
        {
            type = "technology",
            name = "5d-worker-robots-battery-6",
            icons = {
                {
                    icon = "__base__/graphics/technology/worker-robots-speed.png",
                    icon_size = 256
                },
                {
                    icon = "__core__/graphics/icons/technology/constants/constant-battery.png",
                    icon_size = 128,
                    shift = {100, 100}
                }
            },
            icon_size = 256,
            effects = {
                {
                    type = "worker-robot-battery",
                    modifier = 0.40
                }
            },
            prerequisites = {"5d-worker-robots-battery-5", "space-science-pack"},
            unit = {
                count_formula = "2^(L-6)*1000",
                ingredients = {
                    {"automation-science-pack", 1},
                    {"logistic-science-pack", 1},
                    {"chemical-science-pack", 1},
                    {"production-science-pack", 1},
                    {"utility-science-pack", 1},
                    {"space-science-pack", 1}
                },
                time = 60
            },
            max_level = "infinite",
            upgrade = true,
            order = "c-k-f-a"
        }
    }
)
