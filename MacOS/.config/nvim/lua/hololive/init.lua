local fs = require("hololive.fs")
local Image = require("hololive.image")

local hologram = {}

-- Buffers mapped to IDs of images in the buffer's previous frame.
local previous_ids = {}

function hologram.setup(opts)
  local augroup = vim.api.nvim_create_augroup("Hologram", { clear = false })

  -- state.update_cell_size()

  vim.g.hologram_extmark_ns = vim.api.nvim_create_namespace("hologram_extmark")

  vim.api.nvim_set_decoration_provider(vim.g.hologram_extmark_ns, {
    on_win = function(_, win, buf, top, bot)
      vim.schedule(function()
        hologram.buf_render_images(buf, top, bot)
      end)
    end,
  })

  vim.api.nvim_create_autocmd({ "BufWinLeave" }, {
    callback = function(au)
      hologram.buf_delete_images(au.buf, 0, -1)
    end,
  })

  vim.api.nvim_create_autocmd({ "BufWinEnter" }, {
    callback = function(au)
      vim.api.nvim_buf_attach(au.buf, false, {
        on_lines = function(_, buf, tick, first, last)
          hologram.buf_delete_images(buf, first, last)
          hologram.buf_generate_images(buf, first, last)
        end,
        on_detach = function(_, buf)
          hologram.buf_delete_images(buf, 0, -1)
        end,
      })

      hologram.buf_generate_images(au.buf, 0, -1)
    end,
  })
end

function hologram.buf_render_images(buf, top, bot)
  local extmarks = vim.api.nvim_buf_get_extmarks(
    buf,
    vim.g.hologram_extmark_ns,
    { math.max(top - 1, 0), 0 },
    { bot - 2, -1 },
    {}
  )

  -- Image IDs for current frame.
  local ids = {}

  for _, extmark in ipairs(extmarks) do
    local id, row, col = unpack(extmark)

    Image.instances[id]:display(row + 1, 0, buf, {})

    ids[#ids + 1] = id
  end

  if previous_ids[buf] ~= nil then
    for _, id in ipairs(previous_ids[buf]) do
      if not vim.tbl_contains(ids, id) then
        Image.instances[id]:delete(buf, {})
      end
    end
  end

  previous_ids[buf] = ids
end

function hologram.buf_generate_images(buf, top, bot)
  local lines = vim.api.nvim_buf_get_lines(buf, top, bot, false)

  for n, line in ipairs(lines) do
    local source = hologram.find_source(line)

    if source ~= nil then
      local img = Image:new(source, {})
      img:display(top + n, 0, buf, {})
    end
  end
end

function hologram.buf_delete_images(buf, top, bot)
  local extmarks = vim.api.nvim_buf_get_extmarks(buf, vim.g.hologram_extmark_ns, { top, 0 }, { bot, -1 }, {})

  for _, extmark in ipairs(extmarks) do
    local id, _, _ = unpack(extmark)
    Image.instances[id]:delete(buf, { free = true })
  end
end

function hologram.find_source(line)
  if line:find("png") then
    local inline_link = line:match("!%[.-%]%(.-%)")

    if inline_link then
      local source = inline_link:match("%((.+)%)")

      local path = hologram._to_absolute_path(source)

      if fs.check_sig_PNG(path) then
        return path
      else
        return nil
      end
    end
  end
end

function hologram._to_absolute_path(path)
  if hologram._is_root_path(path) then
    return path
  else
    -- absolute_path: folder_path + relative_path
    local folder_path = vim.fn.expand("%:p:h")
    local absolute_path = folder_path .. "/" .. path
    return absolute_path
  end
end

function hologram._is_root_path(path)
  local first_path_char = string.sub(path, 0, 1)
  if first_path_char == "/" then
    return true
  else
    return false
  end
end

return hologram
