#!/bin/bash
version=0.0.7

mkdir -p prometheus-infiniband-exporter_${version}_amd64/usr/bin
cp ../infiniband-exporter.py prometheus-infiniband-exporter_${version}_amd64/usr/bin/infiniband-exporter

mkdir -p prometheus-infiniband-exporter_${version}_amd64/usr/lib/systemd/system
cp ../infiniband-exporter.service prometheus-infiniband-exporter_${version}_amd64/usr/lib/systemd/system/

mkdir -p prometheus-infiniband-exporter_${version}_amd64/etc/sysconfig/
cp infiniband-exporter.conf prometheus-infiniband-exporter_${version}_amd64/etc/sysconfig/infiniband-exporter.conf

cp -r DEBIAN prometheus-infiniband-exporter_${version}_amd64/

dpkg-deb --build prometheus-infiniband-exporter_${version}_amd64/
