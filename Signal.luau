type Node<T...> = {
    Callback: (T...) -> (),
    Next: Node<T...>?,
    Prev: Node<T...>?,
}

type SignalInternal<T...> = Signal<T...> & {
    _head: Node<T...>?,
    _tail: Node<T...>?,
}

export type Connection = {
    Disconnect: (self: Connection) -> (),
}

export type Signal<T...> = {
    Connect: (self: Signal<T...>, callback: (T...) -> ()) -> Connection,
    Fire: (self: Signal<T...>, T...) -> (),
    Destroy: (self: Signal<T...>) -> (),
}

local Signal = {}
Signal.__index = Signal

function Signal.new<T...>(): Signal<T...>
    local self = setmetatable({
        _head = nil,
        _tail = nil,
    }, Signal)

    return self :: Signal<T...>
end

function Signal:Connect(callback)
    local signal = self :: SignalInternal<any>

    local node = {
        Callback = callback,
        Next = nil,
        Prev = signal._tail,
    }

    if signal._tail then
        signal._tail.Next = node
    else
        signal._head = node
    end

    signal._tail = node

    local connection = {}
    function connection:Disconnect()
        if not node then
            return
        end

        if node.Prev then
            node.Prev.Next = node.Next
        else
            signal._head = node.Next
        end

        if node.Next then
            node.Next.Prev = node.Prev
        else
            signal._tail = node.Prev
        end

        node.Next = nil
        node.Prev = nil

        node = nil
    end

    return connection
end

function Signal:Fire(...)
    local currentNode = (self :: SignalInternal<any>)._head

    while currentNode do
        local nextNode = currentNode.Next
        task.spawn(currentNode.Callback, ...)
        currentNode = nextNode
    end
end

function Signal:Destroy()
    local selfInternal = self :: SignalInternal<any>

    selfInternal._head = nil
    selfInternal._tail = nil
end

return Signal
