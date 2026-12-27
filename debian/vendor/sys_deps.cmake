find_package(PkgConfig REQUIRED)

pkg_check_modules(ICU_UC_PKG REQUIRED IMPORTED_TARGET icu-uc)
if(NOT TARGET icu::uc)
  add_library(icu::uc ALIAS PkgConfig::ICU_UC_PKG)
endif()

pkg_check_modules(ICU_I18N_PKG REQUIRED IMPORTED_TARGET icu-i18n)
if(NOT TARGET icu::i18n)
  add_library(icu::i18n ALIAS PkgConfig::ICU_I18N_PKG)
endif()

pkg_check_modules(LZ4_PKG REQUIRED IMPORTED_TARGET liblz4)
if(NOT TARGET LZ4)
  add_library(LZ4 ALIAS PkgConfig::LZ4_PKG)
endif()

pkg_check_modules(DEFLATE_PKG REQUIRED IMPORTED_TARGET libdeflate)
pkg_check_modules(XXHASH_PKG REQUIRED IMPORTED_TARGET libxxhash)
link_libraries(PkgConfig::DEFLATE_PKG PkgConfig::XXHASH_PKG)
