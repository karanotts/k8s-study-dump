# What is Cilium

Cilium is an open source cloud native solution for providing, securing and observing connectivity between workloads. 
In kubernetes context, Cilium is a networking plugin that connects the pods. Cilium can also enforce network policies, encrypt traffic, and provide visibility into network traffic flows. 


Cilium assigns IP addresses to pods. All app containers that share a common IP are grouped together into an `Endpoint`. Cilium uses `endpoints` to manage container connectivity. Kubernetes `pods` map directly to Cilium `endpoints`.
All `endpoints` are assigned a label-based, unique cluster-wide `identity`.


## Capabilities

Cilium provides a Layer 3 network that can span multiple clusters and connect all containers. Cilium Cluster mesh supports connecting clusters in different regions. 


By default Cilium supports an `overlay` networking model where a vitrual network spans all hosts, and traffic is encapsulated for transport between different hosts. 


Cilium also provides `native routing` networking model using regular routing table on a host to route traffic to pod or external IP. 


Cilium `network policies` permit or prevent communitation between workloads. Cilium supports kubernetes native `NetworkPolicy` as well as its own enhanced `CiliumNetworkPolicy`. Cilium assigns "identity groups" of apps basing on metadata (`labels`).


Cilium supports transparent traffic encryption using IPSec or WireGuard.


Cilium implements distributed load balancing. 


Cilium provides observability tooling via Hubble. Hubble can export network metrics to Prometheus.