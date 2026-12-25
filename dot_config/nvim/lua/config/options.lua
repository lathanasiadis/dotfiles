local options = {
    number = true,      -- line numbers
    cursorline = true,  -- highlight current line
    cmdheight = 1,
    swapfile = true,
    -- treat tabs as 4 spaces
    softtabstop = 4,
    shiftwidth = 4,
    expandtab = true,
    termguicolors = true,
    scrolloff = 8, -- always view 8 lines below/above the cursor
    ignorecase = true,
    showtabline = 2,
    numberwidth = 4,
    langmap="ΑA,ΒB,ΓG,ΔD,ΕE,ΖZ,ΗH,ΘU,ΙI,ΚK,ΛL,ΜM,ΝN,ΞJ,ΟO,ΠP,ΡR,ΣS,ΤT,ΥY,ΦF,ΧX,ΨC,ΩV,αa,βb,γg,δd,εe,ζz,ηh,θu,ιi,κk,λl,μm,νn,ξj,οo,πp,ρr,σs,τt,υy,φf,χx,ψc,ωv",
    --conceallevel=2
    --clipboard = "unnamedplus"
}

for k, v in pairs(options) do
    vim.opt[k] = v
end

