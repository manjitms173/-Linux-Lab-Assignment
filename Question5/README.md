# Question 5: Network Configuration and Troubleshooting

## Objective
Configure network settings, analyze network traffic, troubleshoot connectivity issues, and document network configurations.

## Network Analysis Performed

### 1. Network Interface Configuration
- Identified all network interfaces
- Documented IP addresses and subnet masks
- Analyzed interface statistics

### 2. Routing and Gateway Configuration
- Examined routing table
- Identified default gateway
- Documented network routes

### 3. DNS Configuration
- Reviewed DNS server configuration
- Tested DNS resolution
- Performed forward and reverse lookups

### 4. Connectivity Testing
- Ping tests to external hosts
- Traceroute analysis
- Network latency measurement

### 5. Port and Service Analysis
- Identified listening ports
- Analyzed active connections
- Documented network services

## Key Network Commands Used

### Interface Management
- ip addr show - Display IP addresses
- ifconfig - Legacy interface configuration
- ip link - Manage network interfaces

### Routing
- ip route show - Display routing table
- route -n - Numeric routing table

### Connectivity
- ping - Test network connectivity
- traceroute - Trace packet route
- nslookup/host - DNS lookup

### Connection Analysis
- netstat - Network statistics and connections
- ss - Socket statistics (modern alternative)
- arp - ARP table management

## Output Files Generated

1. Network interface configurations
2. Routing tables
3. DNS configuration
4. Connectivity test results
5. Active connections list
6. Listening ports inventory
7. Network statistics
8. Comprehensive network report

## Network Troubleshooting Methodology

1. Check physical/interface layer (ip link)
2. Verify IP configuration (ip addr)
3. Test local connectivity (ping gateway)
4. Test external connectivity (ping 8.8.8.8)
5. Verify DNS resolution (ping google.com)
6. Trace network path (traceroute)
7. Check services and ports (netstat/ss)

## Key Findings

✓ Network interfaces identified and documented
✓ Routing configuration analyzed
✓ DNS resolution tested and verified
✓ Connectivity tests completed successfully
✓ Active services and ports documented
✓ Comprehensive network report generated

## Status
✅ COMPLETED - All network analysis and diagnostics tasks executed and documented
