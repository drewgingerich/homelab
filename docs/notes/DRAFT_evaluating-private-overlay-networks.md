I don't want to expose my server to the public internet.

I want to be able to reach my server from anywhere.

I want friends and family to be able to access my self-hosted applications from anywhere.

I want friends and family to be able to access my friends' self-hosted applications from anywhere.

I want control over access to my server.

I want my friends to control access to their servers.

I want user configuration to be simple.

I want a peer-to-peer connection when accessing my server,
rather than having traffic relayed.



I want a technology that allows me and self-hosters to maintain their own private overlay network,
allowing them to reach their devices from anywhere without exposing them to the public internet.

I want to be able to share access with friends and family,
and I want them to be able to connect to others' private networks at the same time.

I want user configuration to be simple,
so that non-technical people are able to set up and manage their access to the private networks.

Requirements:

- Clients for Linux, macOS, Windows, Android, and iOS
- Clients can connect to multiple networks
- Self-managed clients
- Peer-to-peer connections
- NAT hole-punching
- Minimal client configuration
- Servers for Linux
- No server access outside of private network

I currently use Tailscale, which works great for myself.
Users can only belong to one network, though, and can't connect to multiple networks at once.

Tailscale supports sharing nodes between Tailnets. 

https://github.com/juanfont/headscale/issues/2738
https://github.com/juanfont/headscale/issues/1370 

https://github.com/pirate/wireguard-docs
https://www.jordanwhited.com/posts/wireguard-endpoint-discovery-nat-traversal/ 

## Yggdrasil

https://habr.com/en/articles/556586/

## Iroh

I like the sentiment of the `iroh` Rust library:

> IP addresses break, dial keys instead. 

https://github.com/n0-computer/iroh
