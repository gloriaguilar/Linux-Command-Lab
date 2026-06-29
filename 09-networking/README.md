# 09 - Networking

## Objective

Learn how to inspect and troubleshoot network connectivity using essential Linux networking commands such as checking IP addresses, testing connectivity, inspecting routes, and analyzing DNS resolution.

---

## Prerequisites

- Linux (Ubuntu/Debian or similar)
- Terminal
- Completion of the previous modules

---

## Exercise

### Tasks

- Display the network interfaces.
- Display the IP address assigned to the system.
- Test connectivity to a remote host.
- Display the routing table.
- Perform a DNS lookup.
- Retrieve a web page using `curl`.
- Download a file using `wget`.
- Display active network connections.

---

## Commands Used

```bash
# Display network interfaces
ip addr

# Display routing table
ip route

# Test connectivity
ping google.com

# Retrieve a web page
curl https://example.com

# Download a file
wget https://example.com

# Display active network connections
ss -tuln

# Display listening ports
netstat -tuln

# DNS lookup
nslookup google.com

# Query DNS records
dig google.com
```

---

## Key Concepts

### ip

Displays and manages network interfaces and routing.

```bash
ip addr
ip route
```

---

### ping

Tests connectivity between your computer and another host.

```bash
ping google.com
```

---

### curl

Transfers data to or from a server.

```bash
curl https://example.com
```

Useful for testing APIs and downloading webpage content.

---

### wget

Downloads files from the internet.

```bash
wget https://example.com/file.zip
```

---

### ss

Displays socket statistics and active network connections.

```bash
ss -tuln
```

---

### netstat

Displays network connections, routing tables, and listening ports.

```bash
netstat -tuln
```

> On newer Linux distributions, `ss` is generally preferred over `netstat`.

---

### nslookup

Queries DNS servers to resolve domain names.

```bash
nslookup google.com
```

---

### dig

Performs detailed DNS queries.

```bash
dig google.com
```

---

## Expected Result

Example:

```bash
$ ip addr
```

```text
inet 192.168.1.100/24
```

Example:

```bash
$ ping google.com
```

```text
64 bytes from ...
```

---

## Exercise Results

### Display IP Address

```bash
$ ip addr
```

1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet 10.255.255.254/32 brd 10.255.255.254 scope global lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host proto kernel_lo
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1492 qdisc mq state UP group default qlen 1000
    link/ether 00:15:5d:ee:c4:b9 brd ff:ff:ff:ff:ff:ff
    altname enx00155deec4b9
    inet 172.30.211.213/20 brd 172.30.223.255 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::215:5dff:feee:c4b9/64 scope link proto kernel_ll
       valid_lft forever preferred_lft forever
---

### Test Connectivity

```bash
$ ping google.com
```

PING google.com (142.250.176.78) 56(84) bytes of data.
64 bytes from lcmiaa-al-in-f14.1e100.net (142.250.176.78): icmp_seq=1 ttl=118 time=50.4 ms
64 bytes from lcmiaa-al-in-f14.1e100.net (142.250.176.78): icmp_seq=2 ttl=118 time=48.5 ms
64 bytes from lcmiaa-al-in-f14.1e100.net (142.250.176.78): icmp_seq=3 ttl=118 time=48.7 ms
64 bytes from lcmiaa-al-in-f14.1e100.net (142.250.176.78): icmp_seq=4 ttl=118 time=48.8 ms
64 bytes from lcmiaa-al-in-f14.1e100.net (142.250.176.78): icmp_seq=5 ttl=118 time=48.6 ms
^X^C
--- google.com ping statistics ---
5 packets transmitted, 5 received, 0% packet loss, time 4008ms
---

### DNS Lookup

```bash
$ nslookup google.com
```

---

### Active Connections

```bash
$ ss -tuln
```

Netid            State             Recv-Q            Send-Q                         Local Address:Port                         Peer Address:Port
udp              UNCONN            0                 0                                  127.0.0.1:323                               0.0.0.0:*
udp              UNCONN            0                 0                                  127.0.0.1:323                               0.0.0.0:*
udp              UNCONN            0                 0                                 127.0.0.54:53                                0.0.0.0:*
udp              UNCONN            0                 0                              127.0.0.53%lo:53                                0.0.0.0:*
udp              UNCONN            0                 0                             10.255.255.254:53                                0.0.0.0:*
udp              UNCONN            0                 0                                      [::1]:323                                  [::]:*
udp              UNCONN            0                 0                                      [::1]:323                                  [::]:*
tcp              LISTEN            0                 4096                           127.0.0.53%lo:53                                0.0.0.0:*
tcp              LISTEN            0                 4096                              127.0.0.54:53                                0.0.0.0:*
tcp              LISTEN            0                 1000                          10.255.255.254:53                                0.0.0.0:*
---

## Skills Practiced

- Viewing IP addresses
- Testing network connectivity
- Inspecting routing tables
- DNS troubleshooting
- Downloading files
- Testing HTTP requests
- Viewing active network connections

---

## What I Learned

- How to inspect network configuration.
- How to verify internet connectivity.
- The purpose of DNS resolution.
- How to troubleshoot network issues using Linux tools.
- The difference between `curl` and `wget`.

---

## Bonus Challenge

1. Find your IP address.
2. Ping three different websites.
3. Perform a DNS lookup.
4. Download a file using `wget`.
5. Display all listening ports.

---

## Common Interview Questions

### What is the difference between `curl` and `wget`?

- `curl` is designed to transfer data and interact with web services or APIs.
- `wget` is primarily used to download files from the internet.

---

### What does `ping` test?

It verifies network connectivity and measures latency between two hosts.

---

### What is DNS?

DNS (Domain Name System) translates domain names into IP addresses.

---

### What is the difference between `ss` and `netstat`?

- `ss` is faster and more modern.
- `netstat` is older but still commonly found in many systems.

---

## References

- `ip`
- `ping`
- `curl`
- `wget`
- `ss`
- `netstat`
- `nslookup`
- `dig`