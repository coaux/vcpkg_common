
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO coaux/libaiff
    REF v5.1.1
    SHA512 7acd924921476c981b087f78cb4fb2fe66d3f8e5682985757786a6d2acfd21687620ebd0698c9485876c8de616d1ab4772e449b9fc3dcd6d22d6d4c6e9a9da52
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH ${SOURCE_PATH}
    OPTIONS
        -DLIBAIFF_DOCS=OFF
)

vcpkg_cmake_install()

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
configure_file("${CMAKE_CURRENT_LIST_DIR}/usage" "${CURRENT_PACKAGES_DIR}/share/${PORT}/usage" COPYONLY)
