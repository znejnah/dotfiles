-- hypr/.config/hypr/config/theme.lua
-- Theme: Minimalist (Monochrome Carbon & Muted Accents)

return {
    -- Hyprland rgba() format
    accent_primary   = "rgba(e5e5e5ee)", -- Crisp Off-White
    accent_secondary = "rgba(879cb8ee)", -- Muted Slate
    accent_gradient  = "rgba(e5e5e5ee) rgba(737373ee) 45deg",
    shadow_glow      = "rgba(00000066)", -- Deep neutral shadow
    border_inactive  = "rgba(262626aa)", -- Subtle Charcoal frame

    -- Hex formats (#RRGGBB & #RRGGBBAA for CLI tools)
    hex = {
        bg        = "#121212", -- Carbon Black
        surface   = "#171717", -- Elevated Charcoal
        primary   = "#e5e5e5", -- Crisp Off-White
        secondary = "#879cb8", -- Muted Slate
        purple    = "#a88eb8", -- Muted Lavender
        peach     = "#c7ab7a", -- Muted Sand
        text      = "#d4d4d4", -- Soft Ash
    },
    slurp = {
        background = "#12121288", -- Carbon dimmed mask
        border     = "#e5e5e5ff", -- Crisp Off-White border
        selection  = "#d4d4d41f", -- Neutral HUD selection tint
    },
}
