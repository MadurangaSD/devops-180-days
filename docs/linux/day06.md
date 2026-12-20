# Day 06 – Linux Networking Fundamentals

## Overview

On Day 06 of my 180-day DevOps and DevSecOps learning journey, I explored Linux networking fundamentals and practiced network troubleshooting.

I learned how Linux network interfaces work, how routing tables determine network paths, how DNS resolves domain names, and how to test network connectivity using common Linux networking tools.

I also performed practical connectivity tests against my live QuickFixs-lk application to understand DNS resolution, TCP connections, TLS handshakes, and HTTP responses.

**Learning Environment:**
- Operating System: Ubuntu 24.04 LTS
- Environment: WSL2
- Shell: Bash
- Networking Tools: ip, ping, getent, curl, nc

---

## 1. Understanding Network Interfaces

A network interface is a connection point that allows a Linux system to communicate with other devices and networks.

Linux provides the `ip` command to inspect and manage network interfaces and IP addressing.

### Display Network Interfaces and IP Addresses

```bash
ip addr
```

This command displays:

- Network interface names.
- Interface states.
- MAC addresses.
- IPv4 addresses.
- IPv6 addresses.
- Network prefix information.

### Practical Observation

In my WSL2 Ubuntu environment, I identified two network interfaces.

**1. Loopback Interface (`lo`)**

The loopback interface allows a system to communicate with itself.

Observed addresses:

```text
127.0.0.1/8
::1/128
```

- `127.0.0.1` is the IPv4 loopback address.
- `::1` is the IPv6 loopback address.

**2. Ethernet Interface (`eth0`)**

The `eth0` interface is the primary network interface in my WSL environment.

Observed IPv4 address:

```text
172.28.144.55/20
```

This is a private IPv4 address assigned to the WSL network interface.

### Display Interfaces in Brief Format

```bash
ip -br addr
```

This command displays network interfaces and their addresses in a compact format.

Observed output:

```text
lo    UNKNOWN    127.0.0.1/8 ::1/128
eth0  UP         172.28.144.55/20
```

### Important Interface States

| State | Meaning |
|---|---|
| UP | Interface is administratively enabled |
| DOWN | Interface is administratively disabled |
| UNKNOWN | Interface state cannot be determined in the usual way |

**Note:** The `lo` interface showing `UNKNOWN` in my WSL environment is not necessarily an error.

---

## 2. Understanding IP Addresses and CIDR

An IP address identifies a network interface within an IP network.

Linux supports both IPv4 and IPv6 addressing.

### IPv4 Address

Example from my WSL environment:

```text
172.28.144.55
```

IPv4 addresses use 32 bits and are commonly written in dotted-decimal notation.

### IPv6 Address

Example observed on the `eth0` interface:

```text
fe80::215:5dff:fe9b:da0a/64
```

IPv6 addresses use 128 bits and provide a much larger address space than IPv4.

### Understanding CIDR Notation

My WSL IPv4 address was displayed as:

```text
172.28.144.55/20
```

The `/20` represents the network prefix length.

It means the first 20 bits identify the network portion of the address.

CIDR notation helps define network boundaries and determine whether destination addresses belong to the same network.

---

## 3. Understanding Routing Tables

A routing table contains information about how network traffic should reach its destination.

Linux uses routing information to determine the appropriate network interface and next hop.

### Display the Routing Table

```bash
ip route
```

Observed output:

```text
default via 172.28.144.1 dev eth0 proto kernel onlink
172.28.144.0/20 dev eth0 proto kernel scope link src 172.28.144.55
```

### Understanding the Output

| Entry | Meaning |
|---|---|
| default | Default route for destinations without a more specific route |
| via 172.28.144.1 | Default gateway address |
| dev eth0 | Network interface used |
| 172.28.144.0/20 | Directly connected network |
| src 172.28.144.55 | Preferred source IP address |

### What is a Default Gateway?

A default gateway is the next-hop device used when a destination does not match a more specific routing entry.

In my WSL environment, the observed default gateway was:

```text
172.28.144.1
```

The routing table helps the operating system decide where to send outgoing network packets.

---

## 4. Testing Network Connectivity with ping

The `ping` command uses ICMP Echo Request and Echo Reply messages to test network reachability.

It can help identify connectivity problems, although a device may block or ignore ICMP requests.

### Test the Default Gateway

```bash
ping -c 4 172.28.144.1
```

Observed result:

```text
4 packets transmitted, 0 received, 100% packet loss
```

The gateway did not return ICMP Echo Replies during this test.

**Important:** This does not prove that the gateway is offline. ICMP traffic may be blocked or ignored by the network environment.

### Test External IPv4 Connectivity

```bash
ping -c 4 1.1.1.1
```

Observed result:

```text
4 packets transmitted, 4 received, 0% packet loss
```

This confirmed that the external IPv4 destination responded successfully to all four ICMP requests during this test.

### Understanding Packet Loss

Packet loss represents the percentage of transmitted packets that did not receive a response.

- 0% packet loss means all transmitted packets received replies.
- 100% packet loss means no transmitted packets received replies.

Ping results should be interpreted together with other network tests.

---

## 5. Understanding DNS Resolution

DNS (Domain Name System) translates domain names into IP addresses.

For example, DNS allows systems to resolve a domain such as `google.com` into IP addresses.

### Resolve a Domain Name

```bash
getent hosts google.com
```

Observed result included IPv6 addresses:

```text
2404:6800:4000:1017::64 google.com
2404:6800:4000:1017::71 google.com
```

This demonstrated that the system successfully resolved the domain to IPv6 addresses.

### Resolve IPv4 Addresses Only

```bash
getent ahostsv4 google.com
```

Observed IPv4 results included:

```text
192.178.193.102
192.178.193.113
192.178.193.101
```

The command can display multiple socket-related entries for the same IP address.

### Important DNS Concepts

| Term | Meaning |
|---|---|
| DNS | Domain Name System |
| Domain Name | Human-readable name such as google.com |
| IPv4 | 32-bit IP addressing |
| IPv6 | 128-bit IP addressing |
| DNS Resolution | Translating a domain name into IP address information |

### DNS vs DHCP vs SSH

| Technology | Purpose |
|---|---|
| DNS | Resolves domain names into IP addresses |
| DHCP | Automatically provides network configuration such as IP addresses |
| SSH | Provides secure remote access to systems |

DNS resolution does not automatically guarantee that the destination is reachable.

---

## 6. Understanding HTTP and HTTPS

HTTP is an application-layer protocol used for communication between clients and web servers.

HTTPS is HTTP communication protected using TLS encryption.

The `curl` command can be used to test web server responses.

### Test an HTTPS Website

```bash
curl -I --max-time 10 https://google.com
```

Observed response:

```text
HTTP/2 301
location: https://www.google.com/
server: gws
```

### Understanding HTTP 301

HTTP status code `301` means the requested resource has been permanently redirected to another URL.

In this test, Google redirected the request to:

```text
https://www.google.com/
```

### Test My Live QuickFixs-lk Application

I used my deployed application to perform a real-world HTTPS connectivity test.

Website:

https://quickfix-lk-frontend.onrender.com

Command:

```bash
curl -IL --max-time 30 https://quickfix-lk-frontend.onrender.com
```

Observed response:

```text
HTTP/2 200
server: cloudflare
x-powered-by: Next.js
x-render-origin-server: Render
```

### Understanding HTTP 200

HTTP status code `200` means the server successfully processed the request and returned a successful response.

The response headers also provided information about the application infrastructure:

- `server: cloudflare` – Cloudflare was present in the response path.
- `x-powered-by: Next.js` – The response identified Next.js.
- `x-render-origin-server: Render` – The response identified Render as the origin platform.

**Important:** An HTTP 200 response confirms a successful HTTP response. It does not prove that every application feature, such as authentication, bookings, or database operations, is functioning correctly.

---

## 7. Understanding TCP Port Connectivity

TCP is a transport-layer protocol that provides reliable, connection-oriented communication.

Network services listen on specific TCP or UDP ports.

For example:

| Port | Common Purpose |
|---|---|
| 22 | SSH |
| 80 | HTTP |
| 443 | HTTPS |

### Test TCP Port 443

I used `nc` (Netcat) to test TCP connectivity to my deployed QuickFixs-lk website.

Command:

```bash
nc -vz -w 5 quickfix-lk-frontend.onrender.com 443
```

Observed result:

```text
Connection to quickfix-lk-frontend.onrender.com (216.24.57.16) 443 port [tcp/https] succeeded!
```

### Understanding the Result

- `nc` – Netcat networking utility.
- `-v` – Enables verbose output.
- `-z` – Checks port connectivity without sending application data.
- `-w 5` – Sets a timeout of five seconds.
- `443` – HTTPS TCP port.

The test confirmed that a TCP connection to port 443 succeeded.

The domain resolved to `216.24.57.16` during this particular test.

**Note:** This observed IP address should not be assumed to be a dedicated or permanent origin server IP. Cloud hosting platforms may use shared infrastructure, proxies, and changing network addresses.

---

## 8. Measuring DNS, TCP, TLS and HTTP Timing

Understanding network performance requires examining different stages of an HTTPS request.

I used `curl` to measure connection timing against my live QuickFixs-lk application.

### Measure Request Timing

```bash
curl -o /dev/null -s -w "DNS Lookup: %{time_namelookup}s\nTCP Connect: %{time_connect}s\nTLS Handshake: %{time_appconnect}s\nFirst Byte: %{time_starttransfer}s\nTotal Time: %{time_total}s\nHTTP Status: %{http_code}\n" https://quickfix-lk-frontend.onrender.com
```

### Observed Results

```text
DNS Lookup: 0.180061s
TCP Connect: 0.227205s
TLS Handshake: 0.379209s
First Byte: 0.737796s
Total Time: 0.889116s
HTTP Status: 200
```

### Understanding the Timing Metrics

| Metric | Meaning | Observed Value |
|---|---|---|
| time_namelookup | Time until DNS lookup completed | 0.180061s |
| time_connect | Time until TCP connection completed | 0.227205s |
| time_appconnect | Time until TLS handshake completed | 0.379209s |
| time_starttransfer | Time until the first response byte was received | 0.737796s |
| time_total | Total time for the request | 0.889116s |
| http_code | Final HTTP response status | 200 |

### Important Timing Concepts

**DNS Lookup:** Resolves the domain name into an IP address.

**TCP Connect:** Establishes a TCP connection with the destination.

**TLS Handshake:** Establishes the secure TLS connection for HTTPS.

**Time to First Byte (TTFB):** Measures the elapsed time from the beginning of the request until the first response byte is received.

**Total Time:** Measures the complete request duration.

**Important:** These timing values are cumulative elapsed times from the beginning of the request. They should not be added together.

These results represent one measurement and should not be treated as a complete performance benchmark. Multiple measurements are needed for reliable performance analysis.

---

## 9. Practical Troubleshooting Approach

During this learning session, I practiced a basic network troubleshooting workflow.

A useful troubleshooting sequence is:

1. Check whether the network interface is enabled.
2. Inspect the assigned IP address.
3. Examine the routing table.
4. Test connectivity using ping.
5. Verify DNS resolution.
6. Test TCP port connectivity.
7. Test HTTP or HTTPS responses.
8. Inspect connection timing when investigating performance.

### Commands Used

```bash
ip addr
ip -br addr
ip route
ping -c 4 1.1.1.1
getent hosts google.com
getent ahostsv4 google.com
curl -I https://google.com
nc -vz -w 5 example.com 443
```

Different tools test different layers of network communication.

A successful DNS lookup does not guarantee TCP connectivity, and a successful TCP connection does not guarantee a successful HTTP response.

---

## 10. Practical Exercises Completed

During Day 06, I completed the following practical exercises:

- Inspected Linux network interfaces using `ip addr`.
- Identified the loopback and Ethernet interfaces.
- Examined IPv4 and IPv6 addresses.
- Understood CIDR prefix notation.
- Inspected the routing table using `ip route`.
- Identified the default gateway.
- Tested gateway connectivity using ping.
- Tested external IPv4 connectivity.
- Resolved domain names using `getent`.
- Examined IPv4 and IPv6 DNS results.
- Tested HTTPS responses using curl.
- Tested my live QuickFixs-lk application.
- Verified TCP port 443 connectivity using Netcat.
- Measured DNS, TCP, TLS, and HTTP request timings.
- Practiced a basic network troubleshooting workflow.

---

## 11. Important Commands Reference

| Command | Description |
|---|---|
| `ip addr` | Displays network interfaces and IP addresses |
| `ip -br addr` | Displays interfaces in brief format |
| `ip route` | Displays the routing table |
| `ping -c 4 IP` | Sends four ICMP Echo Requests |
| `getent hosts DOMAIN` | Resolves a domain using system name-service configuration |
| `getent ahostsv4 DOMAIN` | Retrieves IPv4 address information |
| `curl -I URL` | Displays HTTP response headers |
| `curl -IL URL` | Displays headers while following redirects |
| `curl -o /dev/null -s -w ... URL` | Measures request timing |
| `nc -vz -w 5 HOST 443` | Tests TCP connectivity to port 443 |

---

## 12. Key Takeaways

Through Day 06, I developed a foundational understanding of Linux networking and basic network troubleshooting.

Key takeaways:

1. Network interfaces provide connectivity between systems and networks.
2. IP addresses identify network interfaces.
3. CIDR notation defines network prefixes.
4. Routing tables determine where network packets should be sent.
5. A default gateway provides a next hop for destinations outside known routes.
6. DNS resolves domain names into IP address information.
7. DHCP provides automatic network configuration.
8. TCP provides reliable connection-oriented communication.
9. HTTPS uses TLS to protect HTTP communication.
10. Network troubleshooting requires checking multiple layers instead of relying on a single command.

These concepts are essential foundations for managing Linux servers, Docker networking, cloud infrastructure, CI/CD systems, and Kubernetes networking.

---

## 13. Learning Environment

- **Journey:** 180 Days of DevOps & DevSecOps
- **Day:** 06
- **Topic:** Linux Networking Fundamentals
- **OS:** Ubuntu 24.04 LTS
- **Environment:** WSL2
- **Shell:** Bash
- **Tools:** ip, ping, getent, curl, nc

**Status: Day 06 Completed**

Next: Day 07 – Linux Networking Practice and Troubleshooting.
