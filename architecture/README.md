# Logical architecture

```mermaid
flowchart LR
 A["Source VM"] --> B["VMDK"]
 B --> C["Object Storage"]
 C -.->|Pending quota| D["Custom image"]
```
