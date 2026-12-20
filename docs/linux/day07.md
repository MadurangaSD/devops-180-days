
# Day 07 – Linux Networking Practice and Troubleshooting

## Overview

On Day 07 of my 180-day DevOps and DevSecOps learning journey, I performed practical Linux networking tests and investigated common network connectivity issues.

I practiced inspecting network interfaces, analyzing routing tables, testing gateway and external connectivity, resolving DNS records, checking HTTPS connectivity, testing TCP ports, and inspecting TLS certificates.

I also completed a practical Linux DNS configuration lab using KodeKloud.

**Learning Environment:**
- Operating System: Ubuntu 24.04 LTS
- Environment: WSL2
- Shell: Bash
- Networking Tools: ip, ping, getent, curl, nc, openssl

---

## 1. Inspecting Network Interfaces

### Display Network Interfaces

```bash
ip -br addr
```

**Practical Observation**

My WSL2 environment displayed two network interfaces.

**Loopback Interface (`lo`):**

```text
lo UNKNOWN 127.0.0.1/8 ::1/128
```

- `lo` is the loopback interface.
- `127.0.0.1` is the IPv4 loopback address.
- `::1` is the IPv6 loopback address.

**Ethernet Interface (`eth0`):**

```text
eth0 UP 172.28.144.55/20 fe80::215:5dff:fe9b:da0a/64
```

- `eth0` is the primary network interface.
- `UP` indicates that the interface is operational.
- `172.28.144.55/20` is its IPv4 address and network prefix.
- The `fe80::` address is an IPv6 link-local address.

---

## 2. Inspecting the Routing Table

### Display Routing Information

```bash
ip route
```

**Observed Output:**

```text
default via 172.28.144.1 dev eth0 proto kernel onlink
172.28.144.0/20 dev eth0 proto kernel scope link src 172.28.144.55
```

### Understanding the Output

- `default` represents the default route.
- `via 172.28.144.1` identifies the default gateway.
- `dev eth0` indicates the network interface used.
- `172.28.144.0/20` represents the directly connected network.
- `src 172.28.144.55` identifies the source IP address.

A routing table helps Linux determine where network packets should be sent.

---

## 3. Testing Default Gateway Connectivity

### Ping the Default Gateway

```bash
ping -c 4 172.28.144.1
```

**Observed Result:**

```text
4 packets transmitted, 0 received, 100% packet loss
```

The gateway did not respond to the ICMP Echo Requests.

However, this result alone does not prove that the gateway is unavailable. ICMP traffic may be blocked or ignored by the network environment.

This is an important troubleshooting lesson: a failed ping does not always mean that network connectivity is unavailable.

---

## 4. Testing External IPv4 Connectivity

### Ping an External IP Address

```bash
ping -c 4 1.1.1.1
```

**Observed Result:**

```text
4 packets transmitted, 4 received, 0% packet loss
```

All four packets received replies.

This confirmed that external IPv4 connectivity was working during the test.

### Important Observation

Although the default gateway did not respond to ping, the system successfully communicated with an external IP address.

This demonstrates why multiple troubleshooting tests are necessary.

---

## 5. Testing DNS Resolution

DNS (Domain Name System) translates domain names into IP addresses.

### Resolve a Domain Using the System Name Service

```bash
getent ahostsv4 google.com
```

**Observed IPv4 Addresses:**

```text
142.250.143.100
142.250.143.101
142.250.143.139
142.250.143.138
142.250.143.113
142.250.143.102
```

The command successfully returned IPv4 address information for Google.

### Understanding the Output

- `getent` retrieves information through the system's configured name-service mechanisms.
- `ahostsv4` requests IPv4 address information.
- `google.com` is the domain being resolved.

The `STREAM`, `DGRAM`, and `RAW` labels represent socket types, not separate DNS records.

---

## 6. Testing HTTPS Connectivity

### Inspect HTTP Response Headers

```bash
curl -I --max-time 10 https://google.com
```

**Observed Result:**

```text
HTTP/2 301
location: https://www.google.com/
```

The server returned an HTTP 301 redirect response.

### Understanding HTTP 301

HTTP 301 means Moved Permanently.

The server redirected the request from:

```text
https://google.com/
```

to:

```text
https://www.google.com/
```

This confirmed that the HTTPS request successfully reached the server and received an HTTP response.

---

## 7. Testing TCP Port Connectivity

### Test TCP Port 443

```bash
nc -vz -w 5 google.com 443
```

**Observed Result:**

```text
Connection to google.com (142.250.143.100) 443 port [tcp/https] succeeded!
```

The TCP connection to port 443 was successful.

### Understanding the Options

- `nc` – Netcat networking utility.
- `-v` – Displays detailed connection information.
- `-z` – Checks the port without sending application data.
- `-w 5` – Sets a five-second timeout.
- `443` – Standard HTTPS TCP port.

This test helps determine whether a remote TCP service is reachable.

---

## 8. Measuring DNS, TCP, TLS and HTTP Timing

### Measure HTTPS Request Timing

```bash
curl -o /dev/null -s -w "DNS Lookup: %{time_namelookup}s\nTCP Connect: %{time_connect}s\nTLS Handshake: %{time_appconnect}s\nTotal Time: %{time_total}s\n" https://quickfix-lk-frontend.onrender.com
```

This command measures different stages of an HTTPS request.

### Understanding the Timing Metrics

| Metric | Meaning |
|---|---|
| DNS Lookup | Time taken to resolve the hostname |
| TCP Connect | Time taken to establish the TCP connection |
| TLS Handshake | Time taken to complete TLS negotiation |
| Total Time | Total time taken for the request |

These measurements help identify which stage may be contributing to network latency.

---

## 9. Troubleshooting TLS with OpenSSL

### Inspect a TLS Connection

```bash
openssl s_client -connect google.com:443 -servername google.com </dev/null
```

During the first attempt, the command failed because of a temporary DNS resolution failure.

I checked DNS resolution again:

```bash
getent ahostsv4 google.com
```

DNS resolution worked again, so I retried the OpenSSL command.

### Successful TLS Inspection

The successful connection showed:

```text
CONNECTED
Verification: OK
New, TLSv1.3
Cipher is TLS_AES_256_GCM_SHA384
Verify return code: 0 (ok)
DONE
```

The certificate chain was issued by Google Trust Services, and certificate verification succeeded.

### Understanding the Results

- `CONNECTED` indicates that the connection was established.
- `TLSv1.3` identifies the negotiated TLS protocol version.
- `Cipher` identifies the negotiated encryption cipher.
- `Verification: OK` indicates successful certificate verification.
- `Verify return code: 0 (ok)` indicates no certificate verification error.

This practical exercise demonstrated how OpenSSL can be used to inspect TLS connections and certificates.

---

## 10. Practical Network Troubleshooting Scenarios

I practiced identifying possible causes of network problems using a layered troubleshooting approach.

### Scenario 1: External IP Works but Websites Fail

If an external IP address responds to ping but domain names cannot be resolved, DNS configuration should be investigated first.

### Scenario 2: Domain Resolves but Website Times Out

If DNS resolution succeeds but a website cannot establish a connection, TCP connectivity should be checked.

Example:

```bash
nc -vz -w 5 google.com 443
```

### Scenario 3: TCP Works but Certificate Warning Appears

If TCP connectivity succeeds but a browser reports a certificate warning, TLS certificate validity and verification should be investigated.

### Scenario 4: HTTP 502 Bad Gateway

If DNS, TCP and TLS connectivity are successful but the server returns HTTP 502, the reverse proxy and upstream application should be investigated.

A 502 response generally indicates that a gateway or proxy received an invalid response from an upstream server.

---

## 11. Additional Practical Lab – DNS Configuration with KodeKloud

I completed a hands-on Linux DNS configuration lab using KodeKloud.

The lab involved inspecting DNS configuration, changing the DNS server, and modifying the system hostname resolution order.

### Inspect the DNS Configuration

```bash
cat /etc/resolv.conf
```

The initial configuration contained:

```text
nameserver 10.96.0.10
```

### Change the DNS Server

The task required changing the DNS server to Google's public DNS:

```text
nameserver 8.8.8.8
```

I used administrator privileges through the `sudo` command to manage the system configuration.

### Inspect Name Service Resolution Order

```bash
grep '^hosts:' /etc/nsswitch.conf
```

The initial configuration was:

```text
hosts:          files dns
```

The required configuration was:

```text
hosts:          dns files
```

### Understanding the Configuration

- `dns` represents DNS-based hostname resolution.
- `files` represents local hostname information stored in `/etc/hosts`.

The new order instructs the system to check DNS before the local hosts file.

**Lab Status: Completed**

---

## 12. Important Commands Reference

| Command | Purpose |
|---|---|
| `ip -br addr` | Displays network interfaces briefly |
| `ip route` | Displays the routing table |
| `ping -c 4 IP` | Tests connectivity using four ICMP requests |
| `getent ahostsv4 DOMAIN` | Retrieves IPv4 address information |
| `curl -I URL` | Displays HTTP response headers |
| `nc -vz -w 5 HOST 443` | Tests TCP connectivity to port 443 |
| `curl -o /dev/null -s -w ... URL` | Measures HTTPS request timing |
| `openssl s_client -connect HOST:443 -servername HOST` | Inspects a TLS connection |
| `cat /etc/resolv.conf` | Displays DNS resolver configuration |
| `grep '^hosts:' /etc/nsswitch.conf` | Displays hostname resolution order |

---

## 13. Key Takeaways

Through Day 07, I improved my practical understanding of Linux networking and troubleshooting.

Key takeaways:

1. Network interfaces provide connectivity between systems.
2. Routing tables determine how packets reach their destinations.
3. A failed gateway ping does not always mean that the gateway is unavailable.
4. External IP connectivity and DNS resolution are separate troubleshooting areas.
5. DNS translates domain names into IP address information.
6. TCP port testing helps identify connection problems.
7. HTTPS relies on TLS to secure communication.
8. OpenSSL can inspect TLS connections and certificate verification.
9. HTTP status codes help identify application and server-side issues.
10. Linux DNS configuration can be managed through `/etc/resolv.conf`.
11. `/etc/nsswitch.conf` controls the order of hostname resolution sources.
12. Effective troubleshooting requires testing different networking layers independently.

These practical skills are important for Linux server administration, cloud infrastructure, Docker networking, CI/CD systems, and Kubernetes environments.

---

## 14. Learning Environment

- **Journey:** 180 Days of DevOps & DevSecOps
- **Day:** 07
- **Topic:** Linux Networking Practice and Troubleshooting
- **OS:** Ubuntu 24.04 LTS
- **Environment:** WSL2
- **Shell:** Bash
- **Tools:** ip, ping, getent, curl, nc, openssl
- **Additional Lab Platform:** KodeKloud

**Status: Day 07 Practical Exercises Completed**

Next: Day 08 – Linux System Administration and Practical Labs.
