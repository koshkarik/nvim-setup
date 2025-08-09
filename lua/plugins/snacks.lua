return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true,
           actions = {
            copy_relative_to_buffer = {
              action = function(_, item)
                if not item then return end
                
                -- Получаем путь текущего буфера
                local buf_path = vim.api.nvim_buf_get_name(0)
                if buf_path == "" then
                  Snacks.notify.warn("Текущий буфер не имеет пути")
                  return
                end
                
                -- Вычисляем относительный путь
                local buf_dir = vim.fn.fnamemodify(buf_path, ":h")
                local absolute_file = vim.fn.fnamemodify(item.file, ":p")
                local relative_path = vim.fn.fnamemodify(absolute_file, ":~:." .. buf_dir)
                
                -- Копируем в буфер обмена
                vim.fn.setreg("+", relative_path)
                Snacks.notify.info("Скопировано: " .. relative_path)
              end,
            },
          },
          win = {
            list = {
              keys = {
                ["<C-y>"] = function(picker, item)
                                  Snacks.notify.info("Run it")
                                  if not item or not item.file then return end
                                  local buf_path = vim.api.nvim_buf_get_name(0)
                                  if buf_path == "" then
                                    Snacks.notify.warn("Текущий буфер не имеет пути")
                                    return
                                  end
                                  local buf_dir = vim.fn.fnamemodify(buf_path, ":h")
                                  local absolute_file = vim.fn.fnamemodify(item.file, ":p")
                                  -- Функция вычисления относительного пути
                                  local function get_relative_path(absolute, base)
                                    absolute = vim.fn.fnamemodify(absolute, ":p")
                                    base = vim.fn.fnamemodify(base, ":p")
                                    absolute = absolute:gsub("/+$", "")
                                    base = base:gsub("/+$", "")
                                    if absolute:sub(1, #base) ~= base then
                                      return vim.fn.fnamemodify(absolute, ":~")
                                    end
                                    local relative = absolute:sub(#base + 2)
                                    return relative
                                  end
                                  local relative_path = get_relative_path(absolute_file, buf_dir)
                                  vim.fn.setreg("+", relative_path)
                                  Snacks.notify.info("Скопировано: " .. relative_path)
                                end,
              },
            },
          },         ignored = true,
        },
        grep = {
          args = { '--case-sensitive' }
        }
      },
      matcher = {
        ignorecase = false,
        smartcase = false
      }
    },
  },
}
