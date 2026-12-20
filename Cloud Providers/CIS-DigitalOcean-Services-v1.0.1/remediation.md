# Remediation steps - CIS DigitalOcean Services Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1 Ensure Backups are Enabled (Manual)

Level: L2

Enable Backups during Droplet Creation
Using the Control Panel
1. Log in to the DigitalOcean Control Panel, open the Create menu and select
Droplets.
2. Fill out the fields following the normal Droplet creation process. n the section,
check Enable automated backups.
3. Here, you can select Weekly Backups or Daily Backups.
4. The backup window is a 4-hour window of time during which the Droplet
automatically initiates a new backup. In the Backup Window section, use the
drop-down menus to customize your Droplet’s backup window by choosing a
time of day and, for weekly backups, a day of the week.
Using Automation You can enable backups during Droplet creation by setting the
backups field to true when using the Droplet creation command or endpoint.
Using the DigitalOcean CLI
1. Install doctl, the official DigitalOcean CLI.
2. Create a personal access token and save it for use with doctl.
3. Use the token to grant doctl access to your DigitalOcean account.

```text
doctl auth init
```

4. Finally, run

```text
doctl compute droplet create
```

Basic usage looks like this, but you can read the usage docs for more details:

```text
doctl compute droplet create <droplet-name> --enable-backups true
```

Using the DigitalOcean API
1. Create a personal access token and save it for use with the API.
2. Send a POST request to https://api.digitalocean.com/v2/droplets.
Using cURL

```text
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"name":"example.com","region":"nyc3","size":"s-1vcpu-1gb","image":"ubuntu-20-04-x64","ssh_keys":[289794,"3b:16:e4:bf:8b:00:8b:b8:59:8c:a9:d3:f0:19:fa:45"],"backups":true,"ipv6":true,"monitoring":true,"tags":["env:prod","web"],"user_data":"#cloud-config\nruncmd:\n  - touch /test.txt\n","vpc_uuid":"760e09ef-dc84-11e8-981e-3cfdfeaae000"}' \
  "https://api.digitalocean.com/v2/droplets"
```

Using Go
Using Godo, the official DigialOcean API client for Go:

```text
import (
    "context"
    "os"
    "github.com/digitalocean/godo"
)
func main() {
    token := os.Getenv("DIGITALOCEAN_TOKEN")
    client := godo.NewFromToken(token)
    ctx := context.TODO()
    createRequest := &godo.DropletCreateRequest{
        Name:   "example.com",
        Region: "nyc3",
        Size:   "s-1vcpu-1gb",
        Image: godo.DropletCreateImage{
            Slug: "ubuntu-20-04-x64",
        },
        SSHKeys: []godo.DropletCreateSSHKey{
            godo.DropletCreateSSHKey{ID: 289794},
            godo.DropletCreateSSHKey{Fingerprint: "3b:16:e4:bf:8b:00:8b:b8:59:8c:a9:d3:f0:19:fa:45"}
        },
        Backups: true,
        IPv6: true,
        Monitoring: true,
        Tags: []string{"env:prod","web"},
        UserData: "#cloud-config\nruncmd:\n  - touch /test.txt\n",
        VPCUUID: "760e09ef-dc84-11e8-981e-3cfdfeaae000",
    }
```

Ruby
Using DropletKit, the official DigitalOcean API client for Ruby:

```text
require 'droplet_kit'
token = ENV['DIGITALOCEAN_TOKEN']
client = DropletKit::Client.new(access_token: token)
droplet = DropletKit::Droplet.new(
  name: 'example.com',
  region: 'nyc3',
  size: 's-1vcpu-1gb',
  image: 'ubuntu-20-04-x64',
  ssh_keys: [289794,"3b:16:e4:bf:8b:00:8b:b8:59:8c:a9:d3:f0:19:fa:45"],
  backups: true,
  ipv6: true,
  monitoring: true,
  tags: ["env:prod","web"],
  user_data: "#cloud-config\nruncmd:\n  - touch /test.txt\n",
  vpc_uuid: "760e09ef-dc84-11e8-981e-3cfdfeaae000",
)
client.droplets.create(droplet)
```

Python
Using PyDo, the official DigitalOcean API client for Python:

```text
import os
from pydo import Client
client = Client(token=os.environ.get("DIGITALOCEAN_TOKEN"))
req = {
  "name": "example.com",
  "region": "nyc3",
  "size": "s-1vcpu-1gb",
  "image": "ubuntu-20-04-x64",
  "ssh_keys": [
    289794,
    "3b:16:e4:bf:8b:00:8b:b8:59:8c:a9:d3:f0:19:fa:45"
  ],
  "backups": True,
  "ipv6": True,
  "monitoring": True,
  "tags": [
    "env:prod",
    "web"
  ],
  "user_data": "#cloud-config\nruncmd:\n  - touch /test.txt\n",
  "vpc_uuid": "760e09ef-dc84-11e8-981e-3cfdfeaae000"
}
resp = client.droplets.create(body=req)
```

Enable Backups on an Existing Droplet
Using the Control Panel
1. Log in to the DigitalOcean Control Panel, select Droplets and click the Droplet
you want to enable backups on. Then, click Backups in the left menu of the
Droplet page.
2. If the Droplet already has backups enabled, click the Edit Settings button. If the
Droplet does not already have backups enabled, click the Setup Automated
Backups button.
3. Here, you can select Weekly Backups or Daily Backups.
4. The backup window is a 4-hour window of time during which the Droplet
automatically initiates a new backup. In the Backup Window section, use the
drop-down menus to customize your Droplet’s backup window by choosing a
time of day and, for weekly backups, a day of the week.
5. To confirm your changes, click Enable Backups or Save Backup Settings.
Using Automation You can enable Droplet backups using the following doctl
command, or by sending a request to the Droplet action endpoint and setting the
enable_backups field to true.
Using the DigitalOcean CLI
1. Install doctl, the official DigitalOcean CLI.
2. Create a personal access token and save it for use with doctl.
3. Use the token to grant doctl access to your DigitalOcean account.

```text
doctl auth init
```

4. Finally, run doctl compute droplet-action enable-backups Basic
usage looks like this, but you can read the usage docs for more details:

```text
doctl compute droplet-action enable-backups <droplet-id> [flags]
```

The following example enables backups on a Droplet with the ID 386734086 with a
backup policy flag:

```text
doctl compute droplet-action enable-backups 386734086 --backup-policy-plan weekly --backup-policy-weekday SUN --backup-policy-hour 4
```

Using the DigitalOcean API
1. Create a personal access token and save it for use with the API.
2. Send a POST request to
https://api.digitalocean.com/v2/droplets/{droplet_id}/actions.
Using cURL

```text
# Enable Backups
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"enable_backups"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Disable Backups
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"disable_backups"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Reboot a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"reboot"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Power cycle a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"power_cycle"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Shutdown and Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"shutdown"}' \
  "https://api.digitalocean.com/v2/droplets/3067649/actions"
# Power off a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"power_off"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Power on a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"power_on"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Restore a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"restore", "image": 12389723 }' \
  "https://api.digitalocean.com/v2/droplets/3067649/actions"
# Password Reset a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"password_reset"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Resize a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"resize","size":"1gb"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Rebuild a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"rebuild","image":"ubuntu-16-04-x64"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Rename a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"rename","name":"nifty-new-name"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Change the Kernel
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"change_kernel","kernel":991}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Enable IPv6
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"enable_ipv6"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Enable Private Networking
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"enable_private_networking"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Snapshot a Droplet
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"snapshot","name":"Nifty New Snapshot"}' \
  "https://api.digitalocean.com/v2/droplets/3164450/actions"
# Acting on Tagged Droplets
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"type":"enable_backups"}' \
  "https://api.digitalocean.com/v2/droplets/actions?tag_name=awesome"
# Retrieve a Droplet Action
curl -X GET \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  "https://api.digitalocean.com/v2/droplets/3164444/actions/36804807"
```

Go
Using Godo, the official DigitalOcean API client for Go:

```text
import (
    "context"
    "os"
    "github.com/digitalocean/godo"
)
func main() {
    token := os.Getenv("DIGITALOCEAN_TOKEN")
    client := godo.NewFromToken(token)
    ctx := context.TODO()
// Enable Backups
    action, _, err := client.DropletActions.EnableBackups(ctx, 3164450)
// Disable Backups
//  action, _, err := client.DropletActions.DisableBackups(ctx, 3164450)
// Reboot a Droplet
//  action, _, err := client.DropletActions.Reboot(ctx, 3164450)
// Power Cycle a Droplet
//  action, _, err := client.DropletActions.PowerCycle(ctx, 3164450)
// Shutdown a Droplet
//  action, _, err := client.DropletActions.Shutdown(ctx, 3067649)
// Power Off a Droplet
//  action, _, err := client.DropletActions.PowerOff(ctx, 3164450)
// Power On a Droplet
//  action, _, err := client.DropletActions.PowerOn(ctx, 3164450)
// Restore a Droplet
//  action, _, err := client.DropletActions.Restore(ctx, 3164449, 12389723)
// Password Reset a Droplet
//  action, _, err := client.DropletActions.PasswordReset(ctx, 3164450)
// Resize a Droplet
//  action, _, err := client.DropletActions.Resize(ctx, 3164450, "1gb", true)
// Rebuild a Droplet
//  action, _, err := client.DropletActions.RebuildByImageSlug(ctx, 3164450, "ubuntu-16-04-x64")
// Rename a Droplet
//  action, _, err := client.DropletActions.Rename(ctx, 3164450, "nifty-new-name") // Change the Kernel
//  action, _, err := client.DropletActions.ChangeKernel(ctx, 3164450, 991)
// Enable IPv6
//  action, _, err := client.DropletActions.EnableIPv6(ctx, 3164450)
// Enable Private Networking
//  action, _, err := client.DropletActions.EnablePrivateNetworking(ctx, 3164450) // Snapshot a Droplet
//  action, _, err := client.DropletActions.Snapshot(ctx, 3164450, "Nifty New Snapshot")
// Retrieve a Droplet Action
//  action, _, err := client.DropletActions.Get(ctx, 3164450, 36804807)
```

Ruby
Using DropletKit, the official DigitalOcean API client for Ruby:

```text
require 'droplet_kit'
token = ENV['DIGITALOCEAN_TOKEN']
client = DropletKit::Client.new(access_token: token)
# Enable Backups
client.droplet_actions.enable_backups(droplet_id: 3164450)
# Disable Backups
# client.droplet_actions.disable_backups(droplet_id: 3164450)
# Reboot a Droplet
# client.droplet_actions.reboot(droplet_id: 3164450)
# Power Cycle a Droplet
# client.droplet_actions.power_cycle(droplet_id: 3164450)
# Shutdown a Droplet
# client.droplet_actions.shutdown(droplet_id: 3067649)
# Power Off a Droplet
# client.droplet_actions.power_off(droplet_id: 3164450)
# Power On a Droplet
# client.droplet_actions.power_on(droplet_id: 3164450)
# Restore a Droplet
# client.droplet_actions.restore(droplet_id: 3067649, image: 12389723)
# Password Reset a Droplet
# client.droplet_actions.password_reset(droplet_id: 3164450)
# Resize a Droplet
# client.droplet_actions.resize(droplet_id: 3164450, size: '1gb')
# Rebuild a Droplet
# client.droplet_actions.rebuild(droplet_id: 3164450, image: 'ubuntu-16-04-x64')
# Rename a Droplet
# client.droplet_actions.rename(droplet_id: 3164450, name: 'nifty-new-name')
# Change the Kernel
# client.droplet_actions.change_kernel(droplet_id: 3164450, kernel: 991)
# Enable IPv6
# client.droplet_actions.enable_ipv6(droplet_id: 3164450)
# Enable Private Networking
# client.droplet_actions.enable_private_networking(droplet_id: 3164450)
# Snapshot a Droplet
# client.droplet_actions.snapshot(droplet_id: 3164450, name: 'Nifty New Snapshot')
```

Python Using PyDo, the official DigitalOcean API client for Python:

```text
import os
from pydo import Client
client = Client(token=os.environ.get("DIGITALOCEAN_TOKEN"))
# enable back ups example
req = {
  "type": "enable_backups"
}
resp = client.droplet_actions.post(droplet_id=346652, body=req)
```

## 2.2 Ensure a Firewall is Created (Automated)

Level: L2

Create a Firewall Using the Control Panel
1. Log in to the Control Panel.
2. Open the Create menu in the upper-right and choose Cloud Firewalls.
3. On the creation form, choose a name for your firewall in the Name field and then
define at least one rule.
When you first create a cloud firewall, there are four inbound and outbound rules
defined by default that allow some fundamental traffic. You can keep, modify, or delete
these rules, and create new ones.
• Default Inbound Rule: SSH
Because the compromise of a server typically begins over an inbound
connection, the default inbound connections remain entirely restricted with one
exception. The suggested rule allows SSH connections on port 22 from
anywhere so that users can to administer the server from a terminal.
• Default Outbound Rules: Permit All Traffic
Many fundamental services rely on outbound communication. Utilities like ping
require outbound ICMP. DNS lookups, VoIP and NTP all rely on outbound UDP.
Tasks like data synchronization, package list updates, web requests and email
require outbound TCP connections.
Because of this, the suggested outbound rules permit all traffic to any destination on
any port. These defaults make it easier to set up a new server without introducing
restrictions that could block expected functionality.
4. Apply to Droplets After configuring the firewall’s rules, apply the firewall to the
Droplets you want to secure using the Apply to Droplets field. You can also
leave this field blank and assign Droplets later.
In the Apply to Droplets field, type the name of a Droplet or resource tag into the
field. A drop-down populates with a applicable resources. Choose Droplets by name,
tag, or a combination of both. You can also search for Droplets by IP address.
There are limits on the number of Droplets and tags that can be added to a firewall, but
there are no limits to the number of Droplets that can be associated with a tag. Using
tags allows you to exceed the individual Droplet limit for firewalls. You can also tag a
Droplet when you create it, which means you can apply firewall rules immediately.
Droplets can be protected by more than one cloud firewall. When they are, a union of
the rules is applied. For example, if one rule allows TCP from any source and another
allows TCP from a restricted range, the union of the two means that TCP traffic is
allowed from anywhere.
5. Create the Firewall Once you’ve defined the firewall’s rules and added Droplets
to it, click Create Firewall.
After you’ve created a firewall, you can manage its rules and the resources that it
protects from the Firewalls tab in the Networking section of the control panel.
Using the CLI
You can provide the --droplet-ids flag a list of Droplet IDs to automatically assign
existing Droplets to a firewall during its creation. To retrieve a list of Droplets and their
IDs, use the doctl compute droplet list command.
1. Install doctl, the official DigitalOcean CLI.
2. Create a personal access token and save it for use with doctl.
3. Use the token to grant doctl access to your DigitalOcean account.

```text
doctl auth init
```

4. Finally, run

```text
doctl compute firewall create
```

Basic usage looks like this, but you can read the usage docs for more details:

```text
doctl compute firewall create [flags]
```

The following example creates a cloud firewall named example-firewall that
contains an inbound rule and an outbound rule and applies them to the specified
Droplets:

```text
doctl compute firewall create --name "example-firewall" --inbound-rules "protocol:tcp,ports:22,droplet_id:386734086" --outbound-rules "protocol:tcp,ports:22,address:0.0.0.0/0" --droplet-ids "386734086,391669331" --tag-names "frontend,backend,k8s:f81d4fae-7dec-11d0-a765-00a0c91e6bf6"
```

Using the API
You can provide the droplet_ids field with an array of Droplet IDs to automatically
assign existing Droplets to a firewall during its creation. To retrieve a list of Droplets and
their IDs, use the /v2/droplets endpoint.
1. Create a personal access token and save it for use with the API.
2. Send a POST request to https://api.digitalocean.com/v2/firewalls.
Using cURL

```text
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"name":"firewall","inbound_rules":[{"protocol":"tcp","ports":"80","sources":{"load_balancer_uids": ["4de7ac8b-495b-4884-9a69-1050c6793cd6"]}},{"protocol": "tcp","ports": "22","sources":{"tags": ["gateway"],"addresses": ["18.0.0.0/8"]}}],"outbound_rules":[{"protocol":"tcp","ports":"80","destinations":{"addresses":["0.0.0.0/0","::/0"]}}],"droplet_ids":[8043964]}' \
  "https://api.digitalocean.com/v2/firewalls"
```

GO
Using Godo, the official DigitalOcean API client for Go:

```text
import (
    "context"
    "os"
    "github.com/digitalocean/godo"
)
func main() {
    token := os.Getenv("DIGITALOCEAN_TOKEN")
    client := godo.NewFromToken(token)
    ctx := context.TODO()
    createRequest := &godo.FirewallRequest{
        Name: 'firewall',
        InboundRules: []godo.InboundRule{
            {
                Protocol: 'tcp',
                PortRange: '80',
                Sources: &godo.Sources{
                    LoadBalancerUIDs: []string{'4de7ac8b-495b-4884-9a69-1050c6793cd6'},
                },
            },
            {
                Protocol:  'tcp',
                PortRange: '22',
                Sources: &godo.Sources{
                    Addresses: []string{'18.0.0.0/8'},
                    Tags: []string{'gateway'},
                },
            },
        },
        OutboundRules: []godo.OutboundRule{
            {
                Protocol: 'tcp',
                PortRange: '80',
                Destinations: &godo.Destinations{
                    Addresses: []string{'0.0.0.0/0', '::/0'},
                },
            },
        },
        DropletIDs: []int{8043964},
    }
    firewall, req, err := client.Firewalls.Create(ctx, createRequest)
}
```

Ruby
Using DropletKit, the official DigitalOcean API client for Ruby:

```text
require 'droplet_kit'
token = ENV['DIGITALOCEAN_TOKEN']
client = DropletKit::Client.new(access_token: token)
firewall = DropletKit::Firewall.new(
  name: 'firewall',
  inbound_rules: [
    DropletKit::FirewallInboundRule.new(
      protocol: 'tcp',
      ports: '80',
      sources: {
        load_balancer_uids: ['4de7ac8b-495b-4884-9a69-1050c6793cd6']
      }
    ),
    DropletKit::FirewallInboundRule.new(
      protocol: 'tcp',
      ports: '22',
      sources: {
        tags: ['gateway'],
        addresses: ['18.0.0.0/8']
      }
    )
  ],
  outbound_rules: [
    DropletKit::FirewallOutboundRule.new(
      protocol: 'tcp',
      ports: '80',
      destinations: {
        addresses: ['0.0.0.0/0', '::/0'],
      }
    )
  ],
  droplet_ids: [8043964]
)
client.firewalls.create(firewall)
```

Python
Using PyDo, the official DigitalOcean API client for Python:

```text
import os
from pydo import Client
client = Client(token=os.environ.get("DIGITALOCEAN_TOKEN"))
req = {
  "name": "firewall",
  "inbound_rules": [
    {
      "protocol": "tcp",
      "ports": "80",
      "sources": {
        "load_balancer_uids": [
          "4de7ac8b-495b-4884-9a69-1050c6793cd6"
        ]
      }
    },
    {
      "protocol": "tcp",
      "ports": "22",
      "sources": {
        "tags": [
          "gateway"
        ],
        "addresses": [
          "18.0.0.0/8"
        ]
      }
    }
  ],
  "outbound_rules": [
    {
      "protocol": "tcp",
      "ports": "80",
      "destinations": {
        "addresses": [
          "0.0.0.0/0",
          "::/0"
        ]
      }
    }
  ],
  "droplet_ids": [
    8043964
  ]
}
resp = client.firewalls.create(body=req)
```

## 2.3 Ensure the Droplet is Connected to a Firewall (Automated)

Level: L1

Add Droplets from a Firewall Using the Control Panel
1. Log in to the control panel, choose Networking from the top menu, then
Firewalls.
2. Select the firewall you want to check or modify, then navigate to its Droplets
tab. A firewall’s Droplets tab lists all of the Droplets protected by the firewall.
Droplets added individually are shown on their own line, and Droplets added with
a tag are shown below the tag.
3. To add another Droplet or tag to the firewall, use the Add Droplets button.
Using the CLI
The commands to add Droplets from a firewall require the Droplet’s ID. To retrieve a list
of Droplets and their IDs, use the command:

```text
doctl compute droplet list
```

1. Install doctl, the official DigitalOcean CLI.
2. Create a personal access token and save it for use with doctl.
3. Use the token to grant doctl access to your DigitalOcean account.

```text
doctl auth init
```

4. Finally, run

```text
doctl compute firewall add-droplets
```

Basic usage looks like this, but you can read the usage docs for more details:

```text
doctl compute firewall add-droplets <firewall-id> [flags]
```

Using the API
The API calls to add and remove Droplets from a firewall require the Droplet’s ID. To
retrieve a list of Droplets and their IDs, use the /v2/droplets endpoint.
1. Create a personal access token and save it for use with the API.
2. Send a POST request to
https://api.digitalocean.com/v2/firewalls/{firewall_id}/drop
lets.
Using cURL

```text
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"droplet_ids":[49696269]}' \
  "https://api.digitalocean.com/v2/firewalls/bb4b2611-3d72-467b-8602-280330ecd65c/droplets"
```

Go
Using Godo, the official DigitalOcean API client for Go:

```text
import (
    "context"
    "os"
    "github.com/digitalocean/godo"
)
func main() {
    token := os.Getenv("DIGITALOCEAN_TOKEN")
    client := godo.NewFromToken(token)
    ctx := context.TODO()
    _, err := client.Firewalls.AddDroplets(ctx, 'bb4b2611-3d72-467b-8602-280330ecd65c', 49696269)
}
```

Ruby
Using DropletKit, the official DigitalOcean API client for Ruby:

```text
require 'droplet_kit'
token = ENV['DIGITALOCEAN_TOKEN']
client = DropletKit::Client.new(access_token: token) client.firewalls.add_droplets([49696269], id: 'bb4b2611-3d72-467b-8602-280330ecd65c')
```

Python
Using PyDo, the official DigitalOcean API client for Python:

```text
import os
from pydo import Client
client = Client(token=os.environ.get("DIGITALOCEAN_TOKEN"))
req = {
  "droplet_ids": [
    49696269
  ]
}
resp = client.firewalls.assign_droplets(firewall_id="39fa4gz", body=req)
```

## 2.4 Ensure Operating System on Droplet is Upgraded (Manual)

Level: L2

Please note that the specific commands may vary depending on the Linux distribution
you are using. The following instructions are for a typical Ubuntu-based system (such as
Ubuntu, Debian, or a similar distribution).
1. SSH into your Droplet: Open your terminal or SSH client and connect to your
Droplet using its IP address or hostname. Replace \<your-droplet-ip\> with your
Droplet's actual IP address:

```text
ssh username@your-droplet-ip
```

If you are using a non-root user with sudo privileges, you can log in with that user and
use sudo for administrative commands.
2. Check OS Version:
• Debian/Ubuntu OS:

```text
lsb_release -a
```

• Fedora/CentOS/RedHat

```text
cat /etc/os-release
cat /etc/redhat-release
```

• Other Linux Distributions

```text
uname -a
```

## 2.5 Ensure Operating System is Updated (Manual)

Level: L2

• AlmaLinux, Fedora, Rocky Linux

```text
dnf update
dnf needs-restarting -r
```

• CentOS

```text
dnf update
```

• Debian, Ubuntu

```text
apt update
apt upgrade
```

or

```text
apt dist-upgrade
```

## 2.6 Ensure Auditd is Enabled (Automated)

Level: L2

Follow the steps below to install and configure auditd for your operating system. Consult
the Benchmark for your Linux distribution for detailed instructions
1. SSH into your Droplet by opening your terminal or SSH client and connecting to
your Droplet using its IP address or hostname:

```text
ssh username@your-droplet-ip
```

Replace username with your username, and your-droplet-ip with your Droplet’s IP
address.
2. Install auditd using the Remediation Procedure appropriate for your Linux
distribution.
3. Ensure auditd is enabled and active. Please refer to the CIS Benchmark guide for
your Linux distribution.
4. Enable auditd service at bootup. Audit events need to be captured on processes
that start up prior to auditd, so that potential malicious activity cannot go
undetected. Please refer to the CIS Benchmark guide for your Linux distribution.
5. Ensure the audit backlog limit is sufficient. If audit=1 during boot, then the
backlog will hold 64 records. If more that 64 records are created during boot,
auditd records will be lost and potential malicious activity could go undetected.
The recommended audit backlog limit value is 8192 or larger. Please refer to the
CIS Benchmark guide for your Linux distribution.
6. Configure data retention. Once the log reaches the maximum size, it will be
rotated and a new log file will be started. It is important that an appropriate size is
determined for log files so that they do not impact the system and audit data is
not lost. Please refer to the CIS Benchmark guide for your Linux distribution.
7. Configure and test auditd rules. The Audit system operates on a set of rules that
define what is to be captured in the log files. The following types of Audit rules
can be specified:
• Control rules: Allow the Audit system’s behavior and some of its configuration to
be modified.
• File system rules: Allow the auditing of access to a particular file or a directory.
(Also known as file watches)
• System call rules: Allow logging of system calls that any specified program
makes.
Audit rules can be set on the command line using the auditctl utility (note: these rules
are not persistent across reboots). They can also be set in a file ending in .rules in the
/etc/audit/audit.d/ directory. To define Audit rules that are persistent across
reboots, you must either directly include them in the /etc/audit/audit.rules file
or use the augenrules program that reads rules located in the /etc/audit/rules.d/
directory.
Find the rule set right for your Droplet and use case. Refer to Red Hat’s Defining Audit
Rules guide and the CIS Benchmark for your Linux distribution.
8. Test the rules using the following command. No output implies correct syntax.

```text
sudo auditctl -t < THE FILEPATH FOR YOUR AUDIT.RULES FILE
```

9. Configure logrotate. The system includes the capability of rotating log files
regularly to avoid filling up the system with logs or making the logs
unmanageably large. The file /etc/logrotate.d/syslog is the configuration
file used to rotate log files created by syslog or rsyslog. By keeping the log files
smaller and more manageable, a system administrator can easily archive these
files to another system and spend less time looking through inordinately large log
files. Please refer to the CIS Benchmark guide for your Linux distribution.

## 2.7 Ensure SSH Keys are Used to Authenticate (Automated)

Level: L2

Creating an SSH Key Before Droplet Creation
Open a terminal and run the following command (macOS example):

```text
ssh-keygen
```

You will be prompted to save and name the key.

```text
Generating public/private rsa key pair. Enter file in which to save the key (/Users/USER/.ssh/id_rsa):
```

Next you will be asked to create and confirm a passphrase for the key (highly
recommended):

```text
Enter passphrase (empty for no passphrase): Enter same passphrase again:
```

Copy the contents of the .pub file, typically id_rsa.pub.

```text
cat ~/.ssh/id_rsa.pub
```

Next,
1. Go to the Settings section of your DigitalOcean dashboard.
2. Select the Security tab.
3. Click the Add SSH Key button.
4. Paste the public key into the Public Key box and name your key.
5. Click the blue Add SSH Key button. This SSH key can be selected during the
Choose Authentication Method step of Droplet creation.
For extra security on Ubuntu, Debian, and CentOS droplets, disable Password-based
SSH authentication with the following steps:
1. Open up the SSH configuration file. It is typically found at one of the following
locations, depending on your operating system:

```text
sudo nano /etc/ssh/sshd_config
sudo vi /etc/ssh/sshd_config
```

2. This command will open up the file within the text editor. Find the line in the file
that includes PasswordAuthentication (or create the line if it doesn’t exist), make
sure it is not commented out with a # at the beginning of the line, and change it to
no:

```text
Password Authentication no
```

3. Save and close the file when you are finished.
• In nano, use CTRL+O to save, hit ENTER to confirm the filename, then CTRL+X
to exit.
• In vi, press ESC and then :wq to write the changes to the file and quit.
4. Reload the sshd service to put these changes into effect:

```text
sudo systemctl reload sshd
```

5. Before exiting your current SSH session, make a test connection in another
terminal to verify you can still connect.
Password-based authentication for newly created Alma 9, Rocky 8, and Fedora
Droplets has been disabled due to an incompatibility between the operating system’s
password authentication mechanism and DigitalOcean’s provisioning system. SSH-
based login will remain available.
Creating an SSH Key After Droplet Creation
Please select the link for your Linux distribution to learn how to create a key pair,
authenticate keys, and disable password authentication for your server.
• CentOS
• Debian
• Ubuntu

## 2.8 Ensure Unused SSH Keys are Deleted (Automated)

Level: L2

Using the Control Panel
1. Log in to your DigitalOcean Account.
2. Select Settings.
3. Click the Security tab.
4. The tab shows a table of created SSH keys. Select the three dots at the end of
the row of the key you want to delete.
5. Select Delete.
Using the Command Line
To destroy a public SSH key that you have in your account, send a DELETE request to

```text
/v2/account/keys/$KEY_ID
```

or

```text
/v2/account/keys/$KEY_FINGERPRINT
```

A 204 status will be returned, indicating that the action was successful and that the
response body is empty.
Please refer to the API documentation for deleting an SSH key from your account:
https://docs.digitalocean.com/reference/api/api-reference/#operation/sshKeys_delete
These methods delete the SSH key from the account and prevent it from being used on
new Droplets, but it does not remove the SSH key from existing Droplets.
To ensure the security of existing assets, review each Droplet and either
• Delete the departing user’s account or
• Remove keys from appropriate authorized_keys file and change the user
account’s password.
For each Droplet in your team account:
• Delete the departing user’s user’s account
If the system has configured authorized_keys in a different way, please remove them
from however your system manages keys.
If it is necessary to keep the user account, please:
1. Change the password
2. Remove all appropriate entries from

```text
/home/$departing_user_username/.ssh/authorized_keys
```

If your team’s Droplets are using password auth you must:
1. Remove the user account all together; or
2. If the account must persist, change the password of the account to a complex
string 18+ characters in length.
3. If the user had knowledge of the root password, and root logins are allowed in
/etc/ssh/sshd_config, you must change the root password on all Droplets
that have that password and sshd config.

## 3.1 Ensure Log Forwarding is Enabled (Manual)

Level: L1

1. Go to the Kubernetes section of the control panel, select the cluster, and click the
Settings tab. In the Event log forwarding section, click Edit.
2. If you do not have an existing managed OpenSearch cluster, click Create a
database to open the Create Managed Database screen. Choose a
datacenter region, specify OpenSearch as the database engine, and other cluster
settings as described in Create OpenSearch Clusters.
3. After you create the managed OpenSearch cluster or want to select an existing
cluster, click Managed OpenSearch to open the Forward logs to Managed
OpenSearch window. Specify the following values:
• Destination Name: Name for the destination. Provide a descriptive name for
the destination.
• Select DigitalOcean OpenSearch database: OpenSearch cluster to
forward logs to. Select the cluster from the drop-down list.
• User: The username you use to access the cluster. Use the default doadmin
user or select another user from the drop-down list.
• Index name: The name of the OpenSearch index to forward the logs to.
Specify a lowercase index name or use the default value of logs. Indexes with
uppercase characters in their names may not appear in the dashboard. For more
information on indexes, see OpenSearch’s documentation.
4. Click Add destination to add the managed OpenSearch cluster as a log
forwarding destination.
5. If you want to change the destination, click the … menu and select Edit
destination to open the Edit Managed OpenSearch destination
window. Update the settings you want and click Save Destination.
6. To remove the log forwarding destination, click the … menu and select Remove.
Then, click Remove destination to confirm removing the destination.

## 3.2 Ensure an Upgrade Window is Defined (Automated)

Level: L2

The default upgrade window is chosen by the DigitalOcean Kubernetes backend to
guarantee an even workload across all maintenance windows for optimal processing.
You can specify a different maintenance window in the Settings tab of a cluster. In
the Upgrade window section, click Edit to specify a different start time. Upgrade
windows are made up of two parts: a time of day and, optionally, a day of the week. For
example, you can set your upgrade window to 5 AM any day of the week or to 8 PM on
Mondays.
Using the Control Panel
Upgrading On Demand
To update a cluster manually, visit the Overview tab of the cluster in the control panel.
You see a View Available Upgrade button if there is a new version available for
your cluster. Click this button to begin the upgrade process.
Once an upgrade starts, you can see its progress in the Overview and Resources
tabs.
Upgrading to a New Minor Version
The on-demand process is required when upgrading your cluster to a new minor version
of Kubernetes. During this process, you can run our cluster linter before upgrading. This
automatically checks the cluster to ensure it’s conforming to some common best
practices, and links to the fixes recommended in our documentation, to help mitigate
issues that might affect your cluster’s compatibility with the newer version of
Kubernetes. Click Run Linter on the upgrade window to begin.
Upgrading to New Control Plane
DigitalOcean Kubernetes clusters originally created with version 1.20 or older have a
version of the control plane architecture which does not allow you to enable high
availability. However, you can now upgrade your control plane to the new version. This
upgrade option is available for Kubernetes versions currently 1.22 and later.
In the cluster’s Overview page or the View Available Upgrade pop-up list, follow
the upgrade process to get the new control plane.
The upgrade process may disrupt your cluster’s operations for up to approximately 2
minutes. This is because the upgrade involves a significant Cilium configuration change;
so, during the migration, many worker nodes are on different configurations and
therefore cannot communicate with each other until all the pods have rapidly restarted.
In addition to following the steps to minimize disruptions during upgrades, we
recommend you do not create any new workloads during the upgrade. This includes
creating new deployments and increasing replica count for existing processes manually
or automatically (such as with replica-adjusting controllers like HPA).
Upgrading Automatically
To enable automatic upgrades for a cluster, visit the Settings tab of the cluster. In the
Automatically upgrade minor version patches section, click the
Automatically install minor version patches checkbox.
Automatic upgrades occur during a cluster’s 4-hour upgrade window. The default
upgrade window is chosen by the DigitalOcean Kubernetes backend to guarantee an
even workload across all maintenance windows for optimal processing.
You can specify a different maintenance window in the Settings tab of a cluster. In
the Upgrade window section, click Edit to specify a different start time. Upgrade
windows are made up of two parts: a time of day and, optionally, a day of the week. For
example, you can set your upgrade window to 5 AM any day of the week or to 8 PM on
Mondays.
You receive a notification email 30 days, 7 days, and 1 day before an automatic
upgrade.
Even if you have auto upgrades enabled, you can still upgrade on-demand by clicking
the View Available Upgrade button in the Overview tab.
Upgrade Using Automation
If you do not provide a version in the version field, the cluster upgrades to the next
minor version of Kubernetes (for example, 1.28.1 to 1.29.1). You can retrieve a list of
available version using the /v2/kubernetes/options endpoint or the doctl
kubernetes options command.
Upgrade Using the DigialOcean CLI
1. Install doctl, the official DigitalOcean CLI.
2. Create a personal access token and save it for use with doctl.
3. Use the token to grant doctl access to your DigitalOcean account.

```text
doctl auth init
```

4. Finally, run doctl kubernetes cluster upgrade. Basic usage looks like
this, but you can read the usage docs for more details:

```text
doctl kubernetes cluster upgrade <id|name> [flags]
```

The following example upgrades a cluster named example-cluster to version 1.28.2:

```text
doctl kubernetes cluster upgrade example-cluster --version 1.28.2-do.0
```

Upgrade Using the DigialOcean API
1. Create a personal access token and save it for use with the API.
2. Send a POST request to
https://api.digitalocean.com/v2/kubernetes/clusters/{cluster
_id}/upgrade.
cURL
Using cURL:

```text
curl -X GET \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  "https://api.digitalocean.com/v2/kubernetes/clusters/bd5f5959-5e1e-4205-a714-a914373942af/upgrades"
```

Go
Using Godo, the official DigitalOcean API client for Go:

```text
import (
    "context"
    "os"
    "github.com/digitalocean/godo"
)
func main() {
    token := os.Getenv("DIGITALOCEAN_TOKEN")
    client := godo.NewFromToken(token)
    ctx := context.TODO()
    upgradeRequest := &godo.KubernetesClusterUpgradeRequest{
        VersionSlug: "1.12.3-do.1",
    }
}
```

Python
Using PyDo, the official DigitalOcean API client for Python:

```text
import os
from pydo import Client
client = Client(token=os.environ.get("DIGITALOCEAN_TOKEN"))
req = {
  "version": "1.16.13-do.0"
}
resp = client.kubernetes.upgrade_cluster(cluster_id="1fd32a", body=req)
```

Upgrading to a Specific Version
To upgrade to a specific Kubernetes version, rather than automatically upgrading to the
latest version, you must first use your cluster ID to get a list of available upgrades for
that cluster:

```text
doctl kubernetes cluster get-upgrades <cluster-id>
```

Then, use the slug value returned by the get-upgrades call to perform the upgrade:

```text
doctl kubernetes cluster upgrade <cluster-id> --version 1.20.2-do.0
```

## 3.3 Ensure High Availability Control Plane is Enabled (Automated)

Level: L1

Using the Control Panel
To enable high availability on an existing cluster, go to the control panel and click the
cluster you want to enable high availability on. Then, in the Overview tab, scroll down
and find the Control Plane card.
In the card, click Add high availability. This opens a pop-up window where you
can confirm your change. Once enabled, you cannot disable high availability in the
future.
DigitalOcean Kubernetes clusters originally created with version 1.20 or older have a
version of the control plane which does not allow you to enable high availability. If you
cannot find this card, upgrade your control plane.
To check whether you can upgrade your cluster to the new control plane, see
Upgrading to New Control Plane.
Using Automation
You can enable high availability using the DigitalOcean Kubernetes doctl update
command or API endpoint by setting the ha value to true.
How to Update a Kubernetes Cluster Using the DigitalOcean CLI
1. Install doctl, the official DigitalOcean CLI.
2. Create a personal access token and save it for use with doctl.
3. Use the token to grant doctl access to your DigitalOcean account.

```text
doctl auth init
```

4. Finally, run doctl kubernetes cluster update. Basic usage looks like
this, but you can read the usage docs for more details:

```text
doctl kubernetes cluster update <id|name> [flags]
```

How to Update a Kubernetes Cluster Using the DigitalOcean API
1. Create a personal access token and save it for use with the API.
2. Send a PUT request to
https://api.digitalocean.com/v2/kubernetes/clusters/{cluster
_id}.
cURL
Using cURL:

```text
curl -X PUT \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"name": "stage-cluster-01", "tags":["staging", "web-team"]}' \
  "https://api.digitalocean.com/v2/kubernetes/clusters/bd5f5959-5e1e-4205-a714-a914373942af"
```

Go
Using Godo, the official DigitalOcean API client for Go:

```text
import (
    "context"
    "os"
    "github.com/digitalocean/godo"
)
func main() {
    token := os.Getenv("DIGITALOCEAN_TOKEN")
    client := godo.NewFromToken(token)
    ctx := context.TODO()
    updateRequest := &godo.KubernetesClusterUpdateRequest{
        Name: "stage-cluster-01",
        Tags: []string{"staging", "web-team"},
    }
    cluster, _, err := client.Kubernetes.Update(ctx, "bd5f5959-5e1e-4205-a714-a914373942af", updateRequest)
}
```

Ruby
Using DropletKit, the official DigitalOcean API client for Ruby:

```text
require 'droplet_kit'
token = ENV['DIGITALOCEAN_TOKEN']
client = DropletKit::Client.new(access_token: token)
cluster = DropletKit::KubernetesCluster.new(
  name: 'foo',
  tags: ['staging', 'web-team']
)
client.kubernetes_clusters.update(cluster, id: 'bd5f5959-5e1e-4205-a714-a914373942af')
```

Python
Using PyDo, the official DigitalOcean API client for Python:

```text
import os
from pydo import Client
client = Client(token=os.environ.get("DIGITALOCEAN_TOKEN"))
req = {
  "name": "prod-cluster-01",
  "tags": [
    "k8s",
    "k8s:bd5f5959-5e1e-4205-a714-a914373942af",
    "production",
    "web-team"
  ],
  "maintenance_policy": {
    "start_time": "12:00",
    "day": "any"
  },
  "auto_upgrade": True,
  "surge_upgrade": True,
  "ha": True
}
resp = client.kubernetes.update_cluster(cluster_id="1fd32a", body=req)
```

## 4.1 Ensure Security History is Monitored (Manual)

Level: L1

Security History can not be turned off.

## 4.2 Ensure Resource Monitoring is Enabled (Automated)

Level: L1

Installing the Metrics Agent on a New Droplet
Using the Control Panel
To install the metrics agent during Droplet creation with the control panel, find the We
recommend these options section and click Enable Monitoring. The metrics agent will
be automatically installed and enabled during the Droplet creation process.
Using the API or CLI
If you are using the DigitalOcean API to create Droplets, set the monitoring attribute
to true in the creation parameters to automatically install the metrics agent on the
Droplet during creation. The Droplet creation section of the API documentation contains
additional details.

```text
{
  "name": "example.com",
  "region": "nyc3",
  "size": "s-1vcpu-1gb",
  "image": "ubuntu-20-04-x64",
  "ssh_keys": [
    289794,
    "3b:16:e4:bf:8b:00:8b:b8:59:8c:a9:d3:f0:19:fa:45"
  ],
  "backups": true,
  "ipv6": true,
  "monitoring": true,
  "tags": [
    "env:prod",
    "web"
  ],
  "user_data": "#cloud-config\nruncmd:\n  - touch /test.txt\n",
  "vpc_uuid": "760e09ef-dc84-11e8-981e-3cfdfeaae000"
}
```

If you are using doctl, the DigitalOcean command line client, to create Droplets with
the doctl compute droplet create command, use the –enable-monitoring
flag to enable monitoring.
Installing the Metrics Manually
You can also install the metrics agent manually on supported operating systems and
versions. There is an installation script available that automatically detects the client
operating system and configures repositories to install the agent.
Please refer to the How to Install the DigitalOcean Metric Agent guide for instructions.
Set up Resource Alerts
Set up resource alerts after installing the metrics agent to track the operational health of
your infrastructure.

## 5.1 Ensure Access Control to Spaces are Set (Manual)

Level: L2

1. Sign into your DigitalOcean account.
2. Navigate to the Spaces Object Storage page.
3. Select the Access Keys tab.
4. Review the relationships between key permissions and buckets.
5. If changes are necessary, review our How to Manage Administrative Access to
Spaces guide to learn more.

## 5.2 Ensure Access and Secret Keys are Created (Manual)

Level: L2

Create Spaces Access Key
1. Sign in to your DigitalOcean account.
2. Navigate to the Spaces Object Storage page.
3. Select the Access Keys tab.
4. If necessary, select Create Access Key to open the New Spaces Access
Key window.
5. Select the key’s access scope:
a. Full access: Allows all S3 API commands on all buckets b. Limited access:
Permits more specific Read or Read/Write/Delete permissions for each bucket.
6. If limited access was selected, check the boxes for the buckets the key should
have access to. For each bucket, use the drop down menu to designate Read or
Read/Write/Delete permissions.
7. Name the key and click Create Access Key.
8. Immediately copy the Secret Key to a secure location as it will not be shown
again.
Edit Limited Access Spaces Key Permissions
1. Sign in to your DigitalOcean account.
2. Navigate to the Spaces Access Keys page.
3. Locate the key and select More (…).
4. Select Edit Permissions to open the Edit Permissions window.
5. Select the boxes for the buckets they key should have access to.
6. If necessary, change the permissions level via the provided dropdown.
For more information on creating and managing access to Access Keys, please visit our
How to Manage Access Keys documentation.

## 5.3 Ensure Spaces Bucket Lifecycle Policy is Set (Automated)

Level: L1

Lifecycle rules can be used to perform different actions on objects in a Spaces bucket
over the course of their “life.” For example, a Spaces bucket may be configured so that
objects in it expire and are automatically deleted after a certain length of time. Lifecycle
rules based on tagging are not supported.
Before creating lifecycle rules, set up s3cmd 2.x with DigitalOcean Spaces.
Follow these steps after setting up s3cmd:
Set an Expiration Rule
To automatically delete objects after a set number of days, run the following command,
substituting \<your-space-name\> with the name of your Spaces bucket:

```text
s3cmd expire --expiry-days=30 --expiry-prefix= s3://<your-space-name>
```

In this command, the lifecycle rule rule expires all objects in your specified Space 30
days after their creation.
Remove Incomplete Multipart Uploads
To automatically remove incomplete multipart uploads after a set number of days, run
the following command, substituting \<your-space-name\> with the name of your
Spaces bucket:

```text
s3cmd expire --expiry-mpu-days=1 s3://your-space-name
```

This command prevents abandoned multipart uploads from consuming storage
unnecessarily after 1 day.
For more details, see the s3cmd documentation.

## 5.4 Ensure File Listing Permissions are Set (Manual)

Level: L1

You can set the visibility of the list of contents when creating a bucket. On existing
buckets, you can view and edit it on the bucket’s Settings tab, in the File Listing
section.
The Spaces file listing looks similar to this:

```text
<ListBucketResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
   <Name>permissions</Name>
   <Prefix/>
   <Marker/>
   <MaxKeys>1000</MaxKeys>
   <IsTruncated>false</IsTruncated>
   <Contents>
     <Key>example-file.txt</Key>
     <LastModified>2017-09-17T19:20:21.360Z</LastModified>
     <ETag>"39365ac292b6471ef008d1099bf99963"</ETag>
     <Size>42</Size>
     <StorageClass>STANDARD</StorageClass>
     <Owner>
       <ID>2900818</ID>
       <DisplayName>2900818</DisplayName>
     </Owner>
   </Contents>
   <Contents>
     <Key>image.png</Key>
     <LastModified>2017-09-17T23:19:53.222Z</LastModified>
     <ETag>"00d3c043c2e54e99712d6e526932bb76"</ETag>
     <Size>95607</Size>
     <StorageClass>STANDARD</StorageClass>
     <Owner>
       <ID>2900818</ID>
       <DisplayName>2900818</DisplayName>
     </Owner>
   </Contents>
 </ListBucketResult>
```

## 5.5 Ensure Spaces CDN is Enabled (Manual)

Level: L2

Enable the CDN during Bucket Creation
The Spaces CDN can be enabled during bucket creation by identifying the CDN
(Content Delivery Network) section on the Spaces create page.
Click Enable CDN. An Edge Cache TTL drop-down menu will appear. This setting
determines the amount of time that the content is cached. You can keep the default of 1
hour or choose another value. You can also customize the CDN endpoint with a secure
subdomain you own.
Finish choosing the rest of the settings for the bucket, then click Create a Space.
Once the bucket is created, you can modify the edge cache TTL setting and custom
subdomain at any time on the bucket’s Settings page.
Enable the CDN for an Existing Bucket
1. The Spaces CDN can be enabled for an existing bucket. From the Control
Panel, navigate to the bucket’s detail page by selecting Spaces Object
Storage and subsequently, selecting the name of the bucket.
2. Click the Settings tab. The text in the CDN (Content Delivery Network) section
will tell you if the CDN is currently Enabled or Disabled for the bucket.
3. To enable the CDN, in the same CDN (Content Delivery Network) section, click
Edit.
4. In the options that open, click Enable CDN. When you do, several options for
the CDN will appear. You can customize the CDN endpoint with a secure
subdomain you own using the Use a custom subdomain menu. The Edge Cache
TTL determines the amount of time that the content is cached. You can keep the
default of 1 hour or choose another value.
5. When you’re done choosing options, click Save. Once the CDN is enabled, you
can return to this page to modify the edge cache TTL setting and custom
subdomain.

## 5.6 Ensure CORS is Enabled (Manual)

Level: L2

1. From the control panel, navigating to the designated bucket’s Settings page.
2. In the CORS Configuration row, click Add.
This opens the Advanced CORS Options window.
Within the Advanced CORS Options window, the following can be completed:
• Origin: Specifies the complete domain of the client you want to access your
bucket’s resources. The domain should start with a protocol identifier, such as
http, end with a hostname or hostname and port, and optionally include a
wildcard character () at the start of the hostname. For example,
**https://.example.com**. All other settings are only applied to requests from this
Origin.
• Allowed Methods: Determines which API methods can interact with your bucket.
You can allow or prohibit the following methods:
• GET: Downloads a resource.
• PUT: Updates a resource’s properties or information.
• DELETE: Deletes a resource.
• POST: Creates a new resource.
• HEAD: Retrieves a resource’s metadata, such as its file size.
• Allowed Headers: Determines which non-default headers are accepted in your
bucket. To verify that an incoming HTTP request abides by your CORS settings,
your bucket checks the request’s list of headers. Each header describes a
property of the request. For example, Content-Length and Content-Type are
some of the default headers that CORS automatically accepts. However, if your
client sends any non-default headers, you must first add them in your CORS
configuration.
• Access Control Max Age: Determines how long a request’s verification is
cached, in seconds. While verification is cached, the bucket can accept more
requests from the same origin without needing to be verified, which improves
performance. The recommended value is 5 seconds. Lower values may be useful
during development, and higher values may be useful if a single browser is
issuing many requests at once. Some browsers may also limit this value to as
high as 10 minutes.
CORS configurations unavailable via the control panel, such as ExposeHeaders, can
be implemented by uploading a configuration XML file via s3cmd. Please visit this
tutorial for more information about setting up s3cmd.
For example, the following XML file sets ExposeHeaders to ETag, alongside other
configuration options:

```text
<CORSConfiguration xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
      <CORSRule>
          <AllowedOrigin>*</AllowedOrigin>
          <AllowedMethod>POST</AllowedMethod>
          <AllowedMethod>PUT</AllowedMethod>
          <AllowedMethod>DELETE</AllowedMethod>
          <MaxAgeSeconds>3000</MaxAgeSeconds>
          <ExposeHeader>ETag</ExposeHeader>
          <AllowedHeader>*</AllowedHeader>
      </CORSRule>
  </CORSConfiguration>
```

You can then upload an XML configuration file to your bucket with the following s3cmd
command:

```text
s3cmd setcors /path/to/config.xml s3://BUCKET_NAME
```

## 5.7 Ensure Unneeded Spaces Bucket are Destroyed (Manual)

Level: L2

Destroying a Spaces bucket permanently and irrecoverably destroys the bucket and all
of its objects. When you confirm the destruction of your last bucket, your Spaces
subscription ends automatically and you are no longer charged.
1. To destroy a bucket, click its name on the Spaces page to go to its detail page,
then click the Settings tab.
2. In the Destroy this Space section, click Destroy to open the Destroy
Space configuration window. Enter the name of the bucket and click Destroy to
confirm.
When you confirm the destruction, the bucket goes into a pending destruction stage.
The bucket remains listed in the control panel with an estimated time of destruction, and
it is greyed out so you can’t view its overview page or open its More menu.
The bucket’s scheduled destruction time is 2 weeks or more, depending on the size of
the bucket. While a bucket is pending destruction, you cannot use it, it no longer counts
towards your billing charges, and you cannot reuse its name.
To cancel the destruction and regain access to your bucket, click Cancel Deletion
before the scheduled deletion time.

## 6.1 Ensure Drive is Encrypted with LUKS on Top of Volume (Manual)

Level: L2

Install Cryptsetup
cryptsetup is a utility used to manage LUKS volumes in addition to other encrypted
formats.
Debian/Ubuntu

```text
sudo apt-get install cryptsetup
sudo apt install cryptsetup
```

CentOS

```text
sudo yum install cryptsetup
```

Fedora

```text
sudo dnf install cryptsetup
```

Creating the Encrypted Disk
1. Use cryptsetup to initialize an encrypted disk on your Volume.

```text
sudo cryptsetup -y -v luksFormat /dev/disk/by-id/scsi-0DO_Volume_<volume-lon1-01>
```

Make sure to replace volume-lon1-01 with the name of your Volume. The -y flag will
require you to enter your passphrase twice when you’re prompted to create it. The -v
flag adds additional human-readable output to verify the success of the command.
The output will ask you to confirm overwriting the data on the Volume. Type YES in all
caps, then press ENTER to continue.

```text
WARNING!
========
This will overwrite data on /dev/disk/by-id/scsi-0DO_Volume_volume-lon1-01 irrevocably.
Are you sure? (Type uppercase yes): YES
```

2. Next, the output will prompt you to create a passphrase for the encrypted disk.
Enter a unique, strong passphrase and verify it by entering it a second time. This
passphrase is not recoverable, so keep it recorded in a safe place.

```text
. . .
Enter passphrase:
Verify passphrase:
Command successful.
```

If you need to, you can change this passphrase in the future with the cryptsetup
luksChangeKey command. You can also add up to 8 additional passphrases per
device with cryptsetup luksAddKey.
3. At this point, your disk is created and encrypted. Next, decrypt it and map it to a
label for easier referencing. Here, we’re labeling it name-of-volume, but you
can label it with anything you like.

```text
sudo cryptsetup luksOpen /dev/disk/by-id/scsi-0DO_Volume_volume-lon1-01 name-of-volume
```

You’ll be prompted for the passphrase. Once you enter it, the Volume will now be
mapped to /dev/mapper/name-of-volume.
4. To make sure everything worked, verify the details of the encrypted disk.

```text
cryptsetup status name-of-volume
```

You’ll see output like this indicating the Volume label and type:

```text
/dev/mapper/name-of-volume is active.
  type:    LUKS1
  cipher:  aes-xts-plain64
  keysize: 256 bits
  device:  /dev/sda
  offset:  4096 sectors
  size:    209711104 sectors
  mode:    read/write
```

At this point, you have a passphrase-protected encrypted disk. The next step is to
create a file system on that disk so the operating system can use it to store files.
Creating and Mounting the File System
1. Look at the current available disk space on the Droplet.

```text
df -h
```

You’ll see output similar to this, depending on your Droplet configuration:

```text
Filesystem      Size  Used Avail Use% Mounted on
udev            2.0G     0  2.0G   0% /dev
tmpfs           396M  5.6M  390M   2% /run
/dev/vda1        78G  877M   77G   2% /
tmpfs           2.0G     0  2.0G   0% /dev/shm
tmpfs           5.0M     0  5.0M   0% /run/lock
tmpfs           2.0G     0  2.0G   0% /sys/fs/cgroup
/dev/vda15      105M  3.4M  101M   4% /boot/efi
tmpfs           396M     0  396M   0% /run/user/1000
```

At this point, /dev/mapper/name-of-volume doesn’t show up on this list because
the Volume isn’t yet accessible to the Droplet. To make it accessible, you need to create
and mount the file system.
2. Use the mkfs.xfs utility (make file system) to create an XFS file system on the
volume.

```text
sudo mkfs.xfs /dev/mapper/name-of-volume
```

Once the file system is created, you can mount it, which means making it available to
the operating system on your Droplet.
3. Create a mount point, which is where the file system will be attached. A good
recommendation for a mount point is an empty directory in the /mnt directory, so
we’ll use /mnt/secure.

```text
sudo mkdir /mnt/secure
```

4. Mount the file system.

```text
sudo mount /dev/mapper/name-of-volume /mnt/secure
```

5. To make sure it worked, check the available disk space on your Droplet again:

```text
df -h
```

6. You’ll now see /dev/mapper/name-of-volume listed.

```text
Output
Filesystem                 Size  Used Avail Use% Mounted on
udev                       2.0G     0  2.0G   0% /dev
tmpfs                      396M  5.6M  390M   2% /run
/dev/vda1                   78G  877M   77G   2% /
tmpfs                      2.0G     0  2.0G   0% /dev/shm
tmpfs                      5.0M     0  5.0M   0% /run/lock
tmpfs                      2.0G     0  2.0G   0% /sys/fs/cgroup
/dev/vda15                 105M  3.4M  101M   4% /boot/efi
tmpfs                      396M     0  396M   0% /run/user/1000
/dev/mapper/name-of-volume  100G   33M  100G   1% /mnt/secure
```

This means your encrypted file system is attached and available for use.
When you no longer need to access the data on the Volume, you can unmount the file
system and lock the encrypted disk.
You can verify with df -h that the file system is no longer available. In order to make
the data on the Volume accessible again, you would run through the steps to open the
disk (cryptsetup luksOpen ...), create a mount point, and mount the file system.
To avoid going through this manual process every time you want use the Volume, you
can instead configure the file system to mount automatically when your Droplet boots.
Automatically Mounting the File System on Boot
The encrypted disk can have up to 8 passphrases. In this final step, we’ll create a key
and add it as a passphrase, then use that key to configure the Volume to be decrypted
and mounted as the Droplet is booting.
1. Create a key file at /root/.secure_key. This command will make a 4 KB file
with random contents:

```text
sudo dd if=/dev/urandom of=/root/.secure-key  bs=1024 count=4
```

2. Adjust the permissions of this key file so it’s only readable by the root user.

```text
sudo chmod 0400 /root/.secure-key
```

3. Add the key as a passphrase for the encrypted disk.

```text
cryptsetup luksAddKey /dev/disk/by-id/scsi-0DO_Volume_volume-lon1-01 /root/.secure-key
```

You’ll be prompted for a passphrase. You can enter the one you set when you first
created the encrypted disk.
4. /etc/crypttab is a configuration file that defines encrypted disks to set up
when the system starts. Open this file with nano or your favorite text editor.

```text
sudo nano /etc/crypttab
```

5. Add the following line to the bottom of the file to map the Volume at boot:

```text
name-of-volume /dev/disk/by-id/scsi-0DO_Volume_volume-lon1-01 /root/.secure-key luks
```

The format of the lines in /etc/crypttab is device_name device_path
key_path options. Here, the device name is name-of-volume (or the name you
chose instead), the path is /dev/disk/by-id/..., the key file is what we just
created at /root/.secure_key, and the options specify luks encryption.
6. Save and close the file.
7. /etc/fstab is a configuration file to automate mounting. Open this file for
editing.

```text
sudo nano /etc/fstab
```

8. Add the following line to the bottom of the file to automatically mount the disk at
boot:

```text
/dev/mapper/name-of-volume /mnt/secure xfs  defaults,nofail 0 0
```

The first three arguments of the lines in /etc/fstab are always device_path
mount_point file_system_type. Here, we have the same device path and mount
point as in Step 2, and we specify the XFS file system. You can read about the other
fields in fstab’s man page (man fstab).
9. Save and close the file. Your encrypted file system is now set to automatically
mount when your Droplet boots. You can test this by rebooting your Droplet, but
be cautious with any running services.
