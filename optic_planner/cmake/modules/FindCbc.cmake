# include(FindLibraryWithDebug)

if (CBC_INCLUDES AND CBC_LIBRARIES AND CBC_SOLVER_LIBRARIES)
  set(CBC_FIND_QUIETLY TRUE)
endif (CBC_INCLUDES AND CBC_LIBRARIES AND CBC_SOLVER_LIBRARIES)

find_path(CBC_INCLUDES
  NAMES
  coin/CbcModel.hpp
  PATHS
  $ENV{CBCDIR}/include
  ${INCLUDE_INSTALL_DIR}
)

find_library(CBC_LIBRARIES
  Cbc
  PATHS
  $ENV{CBCDIR}/lib
  ${LIB_INSTALL_DIR}
)

find_library(CBC_SOLVER_LIBRARIES
  CbcSolver
  PATHS
  $ENV{CBCDIR}/lib
  ${LIB_INSTALL_DIR}
)


include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(Cbc DEFAULT_MSG
                                  CBC_INCLUDES CBC_LIBRARIES CBC_SOLVER_LIBRARIES)

mark_as_advanced(CBC_INCLUDES CBC_LIBRARY CBC_SOLVER_LIBRARY)

