echo "For trixie devx: gcc14 permissive"
rm -f ./sandbox3/rootfs-complete/usr/bin/gcc
cp -vf ./support/trixie64/gcc14_permissive/gcc ./sandbox3/rootfs-complete/usr/bin/
chmod +x ./sandbox3/rootfs-complete/usr/bin/gcc
ln -svf /usr/bin/gcc ./sandbox3/rootfs-complete/usr/bin/cc
# Petbuilds mount an overlay of devx over rootfs-complete, so the real gcc in
# devx would shadow the wrapper above; patch devx's gcc as well.
if [ -d ./sandbox3/devx/usr/bin ]; then
    rm -f ./sandbox3/devx/usr/bin/gcc
    cp -vf ./support/trixie64/gcc14_permissive/gcc ./sandbox3/devx/usr/bin/gcc
    chmod +x ./sandbox3/devx/usr/bin/gcc
    ln -svf /usr/bin/gcc ./sandbox3/devx/usr/bin/cc
    echo "Patched devx gcc for petbuilds"
fi
