# Pin the complete MIT-licensed CommonLibSSE-NG source tree.
# This revision provides Renderer::GetRendererDataSingleton(), used by SkyLine.
set(_commonlib_commit "550cc4fb9114649dcf526d1f3d73d710c5d7003b")

vcpkg_from_git(
    OUT_SOURCE_PATH SOURCE_PATH
    URL https://github.com/FatelessAI/CommonLibVR.git
    REF ${_commonlib_commit}
)

if(NOT EXISTS "${SOURCE_PATH}/cmake/Prebuilt.cmake"
    OR NOT EXISTS "${SOURCE_PATH}/cmake/sourcelist.cmake"
    OR NOT EXISTS "${SOURCE_PATH}/cmake/testlist.cmake"
    OR NOT EXISTS "${SOURCE_PATH}/include/RE/R/Renderer.h")
    message(FATAL_ERROR "Pinned CommonLibSSE-NG source tree is incomplete: ${SOURCE_PATH}")
endif()

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TESTS=OFF
        -DSKSE_SUPPORT_XBYAK=ON
        -DENABLE_SKYRIM_SE=ON
        -DENABLE_SKYRIM_AE=ON
        -DENABLE_SKYRIM_VR=OFF
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME CommonLibSSE CONFIG_PATH lib/cmake)
vcpkg_copy_pdbs()

file(GLOB CMAKE_CONFIGS "${CURRENT_PACKAGES_DIR}/share/CommonLibSSE/CommonLibSSE/*.cmake")
file(INSTALL ${CMAKE_CONFIGS} DESTINATION "${CURRENT_PACKAGES_DIR}/share/CommonLibSSE")
file(INSTALL "${SOURCE_PATH}/cmake/CommonLibSSE.cmake" DESTINATION "${CURRENT_PACKAGES_DIR}/share/CommonLibSSE")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/share/CommonLibSSE/CommonLibSSE")
file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
