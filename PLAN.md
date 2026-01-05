# HBase Docker Compose - Implementation Plan

## Overview
Create a fully distributed HBase cluster using Docker Compose with the following components:
- ZooKeeper ensemble (3 nodes for quorum)
- HDFS cluster (1 NameNode + 2 DataNodes)
- HBase cluster (1 HMaster + 2 RegionServers)
- HBase Master Web UI exposed on port 16010

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Docker Network                            │
│                                                              │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐                     │
│  │   zk1    │ │   zk2    │ │   zk3    │   ZooKeeper         │
│  │  :2181   │ │  :2181   │ │  :2181   │   Ensemble          │
│  └──────────┘ └──────────┘ └──────────┘                     │
│                                                              │
│  ┌──────────────┐ ┌────────────┐ ┌────────────┐             │
│  │   namenode   │ │ datanode1  │ │ datanode2  │   HDFS      │
│  │   :9870 UI   │ │            │ │            │   Cluster   │
│  └──────────────┘ └────────────┘ └────────────┘             │
│                                                              │
│  ┌──────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │   hmaster    │ │regionserver1│ │regionserver2│   HBase   │
│  │  :16010 UI   │ │             │ │             │   Cluster │
│  └──────────────┘ └─────────────┘ └─────────────┘           │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

## Files

| File | Description |
|------|-------------|
| `docker-compose.yml` | Main compose file with all services |
| `conf/hbase-site.xml` | HBase configuration |
| `conf/hdfs-site.xml` | HDFS configuration |
| `conf/core-site.xml` | Hadoop core configuration |
| `scripts/init-hbase.sh` | Helper script for table creation |
| `README.md` | Documentation |

## Exposed Ports

| Service    | Port  | Purpose                |
|------------|-------|------------------------|
| hmaster    | 16010 | HBase Master Web UI    |
| namenode   | 9870  | HDFS NameNode Web UI   |
| zk1        | 2181  | ZooKeeper client port  |

## Usage

```bash
# Start the cluster
docker-compose up -d

# Wait for services to be ready (~30 seconds)

# Access HBase shell
docker-compose exec hmaster hbase shell

# Create a table
hbase> create 'test', 'cf'
hbase> put 'test', 'row1', 'cf:col1', 'value1'
hbase> scan 'test'

# Stop the cluster
docker-compose down
```
