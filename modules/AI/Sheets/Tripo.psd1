@{
    Command  = 'Show-AiTripo'
    Alias    = 'aitripo'
    Synopsis = 'Tripo Pro: Studio install/access, generate, export, daily use'
    Group    = 'CHEAT-SHEETS'
    Order    = 50
    Index    = 'Show-AiCommands'
    Title    = 'AI - TRIPO PRO'
    Prompt   = 'PS>'

    Sections = @(
        @{
            Title  = 'WHAT IT IS (AS OF 2026-12-12)'
            Rows   = @'
Tripo Studio :: AI 3D from text or images - generate, edit, retopo, rig, export.
Paul's plan :: Tripo Pro (credits + commercial / private models; check pricing page).
Install :: None required. Browser Studio (no official Windows MSI).
API / MCP :: Pro includes agent/MCP paths for generate-from-agent workflows.
Note: Not a coding agent. It is the 3D asset lane for games and cinematics.
'@
        }
        @{
            Title  = 'ACCESS'
            Rows   = @'
https://studio.tripo3d.ai :: Studio sign-in (also https://www.tripo3d.ai).
Confirm Pro :: Check plan/credits on the account before a big batch.
DCC Bridge :: Pro feature for round-trip with desktop DCC tools when enabled.
Note: Credits are shared across Studio and MCP - watch the monthly pool.
'@
        }
        @{
            Title  = 'DAILY USE (GENERATE)'
            Rows   = @'
Image upload :: Clear, well-lit subject; simple background; characters front-facing.
Best Quality :: High-detail textured output (slower).
Clean Topology :: Faster production quad/tri mesh for game engines / DCC.
Text -> 3D :: Specific prompts (scale, style, parts); avoid vague one-liners.
Multi-view :: Extra reference views when a single photo is weak.
Edit toolkit :: Segmentation, Smart Mesh, UV, HD - Pro production set.
'@
        }
        @{
            Title  = 'EXPORT INTO THE PIPELINE'
            Rows   = @'
FBX :: Unity, Unreal, Blender.
OBJ :: General-purpose mesh.
GLB :: Web, AR, Three.js.
USDZ :: Apple AR Quick Look.
STL / 3MF :: 3D printing.
Blender / Godot :: Import; scale using world bounds; put on the ground.
Note: One generation = one object, not a whole scene or the ground plane.
'@
        }
        @{
            Title  = 'BEST USE (PAUL''S PROJECTS)'
            Rows   = @'
Specials only :: Prefer scripts/blockouts first; Tripo for organic specials (DNO / F).
Commercial check :: Pro private + commercial use - confirm before Steam / paid ship.
Credit budget :: Batch when the card is clear; do not burn retries on vague prompts.
MCP from an agent :: Generate from Cursor/Claude only when the board card says Tripo.
Note: Shelf-review license/cost when a project first turns Tripo on for ship.
'@
        }
    )
}
