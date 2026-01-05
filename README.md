# HBase Docker Compose

A simple HBase setup running on Docker Compose, compatible with ARM64 (Apple Silicon) and x86.

## Quick Start

```bash
# Build and start HBase
docker-compose up -d

# Wait for HBase to be ready (about 30 seconds)
docker-compose ps  # Check that status shows "healthy"

# Access HBase shell
docker-compose exec hbase bin/hbase shell
```

## Creating Tables

Once in the HBase shell:

```
# List existing tables
list

# Create a table with column family
create 'mytable', 'cf'

# Insert data
put 'mytable', 'row1', 'cf:col1', 'value1'
put 'mytable', 'row1', 'cf:col2', 'value2'

# Read data
get 'mytable', 'row1'

# Scan entire table
scan 'mytable'

# Describe table
describe 'mytable'

# Delete a table (must disable first)
disable 'mytable'
drop 'mytable'

# Exit shell
exit
```

## Sample Data Script

Run the init script to create a sample table with test data:

```bash
./scripts/init-hbase.sh
```

## Web UI

| Service      | URL                    | Description          |
|--------------|------------------------|----------------------|
| HBase Master | http://localhost:16010 | HBase Master Web UI  |

## Port Mappings

| Port  | Description            |
|-------|------------------------|
| 2181  | ZooKeeper              |
| 16000 | HBase Master RPC       |
| 16010 | HBase Master Web UI    |
| 16020 | RegionServer RPC       |
| 16030 | RegionServer Web UI    |

## Stop the Cluster

```bash
# Stop HBase
docker-compose down

# Stop and remove volumes (deletes all data)
docker-compose down -v
```

## Troubleshooting

### Check logs

```bash
docker-compose logs -f
```

### Check status

```bash
docker-compose ps
```

### Restart HBase

```bash
docker-compose restart
```

### Rebuild after changes

```bash
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

## Architecture

This setup runs HBase in standalone mode with embedded ZooKeeper, which is ideal for development and testing. Data is stored in Docker volumes for persistence.

```
┌──────────────────────────────────┐
│         Docker Container          │
│                                   │
│  ┌─────────────────────────────┐ │
│  │      HBase Standalone       │ │
│  │                             │ │
│  │  ┌─────────┐ ┌───────────┐ │ │
│  │  │ Master  │ │  Region   │ │ │
│  │  │ :16010  │ │  Server   │ │ │
│  │  └─────────┘ └───────────┘ │ │
│  │                             │ │
│  │  ┌─────────────────────┐   │ │
│  │  │    ZooKeeper        │   │ │
│  │  │      :2181          │   │ │
│  │  └─────────────────────┘   │ │
│  │                             │ │
│  │  ┌─────────────────────┐   │ │
│  │  │  Local Filesystem   │   │ │
│  │  │  (Docker Volumes)   │   │ │
│  │  └─────────────────────┘   │ │
│  └─────────────────────────────┘ │
└──────────────────────────────────┘
```
