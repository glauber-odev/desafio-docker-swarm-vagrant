#!/bin/bash

cd /vagrant/

echo "#!/bin/bash" > token.sh
docker swarm init --advertise-addr 192.168.1.50 | grep SWMTKN >> worker.sh