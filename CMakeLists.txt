cmake_minimum_required(VERSION 3.16)
project(eduquality LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

find_package(Drogon CONFIG REQUIRED)
find_package(OpenSSL REQUIRED)

add_executable(eduquality
    main.cc
    courses.cc
    reviews.cc
    ai.cc
    ai_routes.cc
)
target_link_libraries(eduquality PRIVATE Drogon::Drogon OpenSSL::Crypto)

include(CTest)
if(BUILD_TESTING)
    add_executable(eduquality_unit_tests unit.cc)
    target_include_directories(eduquality_unit_tests PRIVATE ".")
    add_test(NAME unit COMMAND eduquality_unit_tests)

    add_executable(eduquality_ai_logic_tests ai_logic_test.cc)
    target_include_directories(eduquality_ai_logic_tests PRIVATE ".")
    add_test(NAME ai_logic COMMAND eduquality_ai_logic_tests)
endif()
