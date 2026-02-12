#
# Dependencies
#

include(FetchContent)

# SFML
set(BUILD_SHARED_LIBS OFF)
set(SFML_STATIC_LIBRARIES TRUE)
find_package(SFML 2.5 QUIET)
if(NOT SFML_FOUND)
    FetchContent_Declare(
        SFML
        GIT_REPOSITORY https://github.com/SFML/SFML.git
        GIT_TAG 2.6.x
    )
    
    FetchContent_MakeAvailable(SFML)
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE sfml-graphics sfml-window sfml-system)

# TGUI
set(TGUI_BACKEND SFML_GRAPHICS)
find_package(TGUI 1 QUIET)
if(NOT TGUI_FOUND)
    FetchContent_Declare(
        TGUI
        GIT_REPOSITORY https://github.com/texus/TGUI
        GIT_TAG v1.4.0
    )
    FetchContent_MakeAvailable(TGUI)
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE TGUI::TGUI)
