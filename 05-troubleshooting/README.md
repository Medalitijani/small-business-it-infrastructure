# Troubleshooting and validation guide

This guide provides a repeatable first-response sequence for the simulated small-business environment. It is a learning aid, not evidence that every scenario below was observed.

## Record each investigation

For every issue, capture:
1. **Symptom:** what failed and which endpoint or VLAN is affected.
2. **Scope:** one device, one VLAN, multiple VLANs, or all clients.
3. **Expected result:** the behavior the design requires.
4. **Checks performed:** exact command, Packet Tracer test, or simulator screen.
5. **Observed evidence:** output, packet, interface state, or screenshot.
6. **Conclusion:** confirmed cause, likely cause, or unresolved hypothesis.
7. **Resolution and retest:** the change made and the result after retesting.

Never mark a test as PASS unless the observed result is recorded.

## VLAN and inter-VLAN connectivity

- Confirm the endpoint is connected to the intended switch access port.
- Verify the port's access VLAN and administrative/operational state.
- Verify the switch-to-router link is configured as an 802.1Q trunk.
- Check that each router subinterface uses the matching VLAN tag and gateway address.
- Verify the endpoint's IPv4 address, subnet mask, and default gateway.
- Test same-VLAN connectivity before testing inter-VLAN routing.

Useful Cisco IOS checks in a compatible lab:

```text
show vlan brief
show interfaces trunk
show ip interface brief
show running-config
```

## DHCP

- Confirm the client is configured for automatic addressing.
- Check that the DHCP scope matches the client's VLAN subnet.
- Confirm the default-router option matches the VLAN gateway.
- Check that the DHCP server is reachable from the client VLAN; where needed, verify the relay configuration.
- Renew the lease and record the assigned address, mask, gateway, and DNS server.

Windows checks:

```powershell
ipconfig /all
ipconfig /release
ipconfig /renew
```

## Guest ACL isolation

- Verify the guest endpoint has an address in `192.168.30.0/24`.
- Confirm the ACL is applied in the intended direction and interface.
- Check that DHCP traffic is not unintentionally blocked.
- Test the documented allowed destinations and prohibited Staff/Management destinations separately.
- Inspect ACL counters or simulator behavior where available.

Do not infer correct isolation from a single failed ping; verify the path and test more than one relevant destination.

## DNS and Active Directory

- Confirm the client uses the intended DNS server.
- Test name resolution separately from IP connectivity.
- Confirm the domain controller and client use consistent DNS/domain settings.
- In the WinLab simulator, record actual UI evidence for domain membership, OU placement, security-group membership, and GPO linkage.
- Distinguish a simulated configuration from a live Windows Server deployment.

## PowerShell script execution

- Read the script and its parameters before running it.
- Use sample data and a non-production environment.
- For user-provisioning tasks, run the documented dry-run mode first.
- Record validation failures as well as successful output.
- Do not execute directory-changing commands against a real domain without authorization, a backup, and a reviewed change plan.

## Evidence status

This document defines a diagnostic workflow. Add dated test evidence to the relevant workstream README or case record when a check is actually performed. Do not treat this guide itself as proof that a fault was reproduced or resolved.
