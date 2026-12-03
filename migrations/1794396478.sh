echo "Install CMake for building SigmaOS-style apps"

# The sigmaos-app agent skill now builds apps with CMake, Qt 6's own build
# system, as Folio does, rather than qmake6.
sigmaos-pkg-add cmake
