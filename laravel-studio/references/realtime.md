# Realtime (Reverb, Echo, broadcasting)

Check the current docs for the installed version before configuring; setup steps and package names change.

## Options

- **Reverb**: first party WebSocket server, self hosted, Pusher protocol compatible.
- **Pusher / Ably**: hosted, no servers to run.
- Client: **Laravel Echo** with the Pusher protocol client.

## Pattern

```php
// Event
final class OrderShipped implements ShouldBroadcast
{
    public function __construct(public Order $order) {}
    public function broadcastOn(): array
    {
        return [new PrivateChannel("orders.{$this->order->user_id}")];
    }
    public function broadcastWith(): array
    {
        return ['id' => $this->order->id, 'status' => $this->order->status->value];
    }
}

// routes/channels.php
Broadcast::channel('orders.{userId}', fn (User $user, int $userId) => $user->id === $userId);
```

```js
Echo.private(`orders.${userId}`).listen('OrderShipped', (e) => { /* update UI */ });
```

## Rules

- Broadcast via the queue (`ShouldBroadcast`), after commit (`ShouldDispatchAfterCommit`).
- **Authorize every private/presence channel** in `routes/channels.php`. Public channels carry no private data.
- Keep payloads small and non sensitive; send IDs and let the client refetch if needed. Use `broadcastWith()` to control fields.
- Don't rely on delivery: clients reconnect and miss events, so refetch state on reconnect.
- Production Reverb: run under Supervisor, set max connections and open file limits, put behind nginx/TLS (`wss`), scale with Redis pub/sub across servers.
- Livewire can listen to Echo events directly (`#[On('echo:...')]`); check current syntax.
- Test with `Event::fake()` and channel authorization tests.
