## Cilium Cluster Mesh

Cluster Mesh allows to connect the networks of multiple clusters and allows all endpoints in all connected clusters to communicate while providing full policy enforcement and load balancing. 


Before enabling Cluster Mesh need to ensure that:
- All worked nodes are assigned unique IP
- All worker nodes have connectivity between each other
- All clusters are assigned unique PodCIDR ranges to prevent IP conflicts
- The network between cluster must allow inter-cluster commuinication (firewalling requirements)


Each cluster runs its own Cluster Mesh API server.

Cilium Agents in clusters listen for changes and replicate the multi cluster state into their own cluster. 

Access to Cluster Mesh API server is secured with TLS certificates. 

Access from one cluster into another is always READ ONLY.


## Installing Cluster Mesh
Install Cilium on ALL clusters

Install on cluster-01:
`cilium install --context $CLUSTER1 --set cluster.name=cluster-01 --set cluster.id=1 --set encryption.enabled=true --set encryption.type=wireguard --helm-set "l7Proxy=false"`

Confirm cluster is ready:
`cilium status --context $CLUSTER1`

Install on cluster-02:
`cilium install --context $CLUSTER2 --set cluster.name=cluster-02 --set cluster.id=2 --set encryption.enabled=true --set encryption.type=wireguard --helm-set "l7Proxy=false"`

Check cluster status:
`kubectl --context=$CLUSTER1 get secret -n kube-system cilium-ca -o yaml | kubectl --context $CLUSTER2 replace --force `
`cilium status --context $CLUSTER2`

Enable Cluster Mesh:
`cilium clustermesh enable --service-type NodePort --context $CLUSTER1`
`cilium clustermesh enable --service-type NodePort --context $CLUSTER2`



Once the Cluster Mesh is enabled, it's possible to enable network policy to secure cross cluster pod to pod comms.
```
apiVersion: "cilium.io/v2"
kind: CiliumNetworkPolicy
metadata:
  name: "allow-cross-cluster"
spec:
  description: "Allow x-wing in cluster1 to contact rebel-base in cluster2"
  endpointSelector:
    matchLabels:
      name: x-wing
      io.cilium.k8s.policy.cluster: cluster1
  egress:
  - toEndpoints:
    - matchLabels:
        name: rebel-base
        io.cilium.k8s.policy.cluster: cluster2
```
Remember that CiliumNetworkPolicy, like other Kubernetes resource definitions, is not automatically shared across clusters.