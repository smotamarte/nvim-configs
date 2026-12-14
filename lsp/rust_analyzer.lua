return {
  settings = {
    ['rust-analyzer'] = {
      assist = {
        importGranularity = 'crate',
        importPrefix = 'by_self',
      },
      cargo = {
        loadOutDirsFromCheck = true,
      },
      procMacro = {
        enable = true,
      },
    },
  },
}
