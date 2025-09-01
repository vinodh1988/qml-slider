# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appCanvas2_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appCanvas2_autogen.dir\\ParseCache.txt"
  "appCanvas2_autogen"
  )
endif()
