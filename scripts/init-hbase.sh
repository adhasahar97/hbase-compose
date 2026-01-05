#!/bin/bash

# Wait for HBase to be ready
echo "Waiting for HBase to be ready..."
sleep 30

# Create a sample table
echo "Creating sample table 'test' with column family 'cf'..."
docker-compose exec -T hmaster hbase shell <<EOF
create 'test', 'cf'
put 'test', 'row1', 'cf:name', 'Alice'
put 'test', 'row1', 'cf:age', '30'
put 'test', 'row2', 'cf:name', 'Bob'
put 'test', 'row2', 'cf:age', '25'
scan 'test'
EOF

echo "Sample table created successfully!"
echo ""
echo "To access HBase shell, run:"
echo "  docker-compose exec hmaster hbase shell"
