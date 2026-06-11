---@class Signal
---@field name string
---@field listeners table

local signal = {}
signal.__index = signal

---Creates a new Signal
---@param name string|nil
---@return Signal
function signal.new(name)
    local self = setmetatable({}, signal)
    self.name = name or "signal"
    self.listeners = {}
    return self
end

---Connects a function or attachable to the signal
---@param listener fun(...)|table
function signal:Connect(listener)
    table.insert(self.listeners, listener)
end

---Disconnects a specific listener
---@param listener fun(...)|table
function signal:Disconnect(listener)
    for i, l in ipairs(self.listeners) do
        if l == listener then
            table.remove(self.listeners, i)
            return
        end
    end
end

---Emits the signal to all connected listeners
---@vararg any
function signal:Emit(...)
    for _, listener in ipairs(self.listeners) do
        if type(listener) == "function" then
            listener(...)
        elseif listener.OnSignal then
            listener:OnSignal(...)
        end
    end
end

---Clears all connected listeners
function signal:Clear()
    self.listeners = {}
end

---Removes the signal and all its listeners (for Attachable contract)
function signal:Remove()
    for i = #self.listeners, 1, -1 do
        local listener = self.listeners[i]
        if listener.Remove then
            listener:Remove()
        end
        table.remove(self.listeners, i)
    end
end

return signal