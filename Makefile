#########################################################################
# @author			Andreas Schweizer																					#
# @date				2020-05-19																								#
#																																				#
# @brief			Generic Makefile for C++ projects   											#
# @details		Builds C++ projects adhering to the following 						#
#							requirements:																							#
#							The directory structure is as a follows										#
#							├── Doxyfile																							#
#							├── Makefile																							#
#							├── src																										#
#							│   ├── *Main.cpp																					#
#							│   ├── *.cpp																							#
#							│   ├── h.cpp																							#
#							│   ├── subdir																						#
#							│   │   ├── *.cpp																					#
#							│   │   ├── *.h																						#
#							│   │		└── subdir																				#
#							│   │		    ├── *.cpp																			#
#							│   │		 	  └── *.h																				#
#							│   └── subdir																						#
#							│       ├── *.cpp																					#
#							│       └── *.h																						#
#							└── test																									#
#    									└── *Test.cpp																			#
#							The program source files are in subdirectory 							#
#							<src>. The subdirectory <src> is allowed to have further	#
#							subdirectories. 																					#
#							All cpp-files containing a main function end with 				#
#							<Main.cpp> and are located in folder <src>								#
#							Unittest files (google test) are in folder <test>. 				#
#							Each executable unittest file ends with <Test.cpp>. 			#
#########################################################################
#
########## compiler toolchain ##########
CXX = g++
########## compiler flags ##########
CXXFLAGS = -c -Wall -pedantic
RELFLAGS = -DNDEBUG -DUNIT_TEST
DBGFLAGS = -g -DUNIT_TEST
########## linker flags ##########
LDFLAGS =
LDTSTFLAGS = $(LDFLAGS) -lgtest -lpthread -lgtest_main
########## directories ##########
BINDIR 	= bin/
DBGDIR	= debug/
RELDIR 	= release/
SRCDIR 	= src/
INCLDIR = include/
TSTDIR	= test/
DOCDIR	= doc/
########## files ##########
# collect all .cpp files in directory /test (recursively)
tstcpp			= $(shell find $(TSTDIR) -name "*.cpp")
# collect all .cpp files in directory /src (recursively)
srccpp			= $(shell find $(SRCDIR) -name "*.cpp")
# collect all .t files in directory /src (recursively)
tfiles			= $(shell find $(SRCDIR) -name "*.t")
# all .cpp files in /test and /src
cppfiles 		= $(tstcpp) $(srccpp)
# all header files in /include and /test (recursively)
headerfiles = $(shell find $(INCLDIR) -name "*.h") \
							$(shell find $(TSTDIR) -name "*.h")
# include path for header files
INCLUDE = -I$(INCLDIR)
# all dependency files > one for each .cpp file
depfilesDBG	= $(subst $(TSTDIR),$(DBGDIR),$(tstcpp:.cpp=.d)) \
							$(subst $(SRCDIR),$(DBGDIR),$(srccpp:.cpp=.d))
depfilesREL	= $(subst $(TSTDIR),$(RELDIR),$(tstcpp:.cpp=.d)) \
							$(subst $(SRCDIR),$(RELDIR),$(srccpp:.cpp=.d))
# all debug object files corresponding to the .cpp files in /src
tstobjsDBG	= $(subst $(TSTDIR),$(DBGDIR),$(tstcpp:.cpp=.o))
# all release object files corresponding to the .cpp files in /src
tstobjsREL	= $(subst $(TSTDIR),$(RELDIR),$(tstcpp:.cpp=.o))
# all debug object files corresponding to the .cpp files in /test
srcobjsDBG	= $(subst $(SRCDIR),$(DBGDIR),$(srccpp:.cpp=.o))
# all release object files corresponding to the .cpp files in /test
srcobjsREL	= $(subst $(SRCDIR),$(RELDIR),$(srccpp:.cpp=.o))
########## executables ##########
# IMPORTANT: Ensure (1) that there is exactly one main file in SRCDIR and (2) the file name ends with Main.cpp
srcmaincpp = $(wildcard $(SRCDIR)*Main.cpp)
srcexeDBG	= $(subst $(SRCDIR),$(BINDIR)$(DBGDIR),$(subst .cpp,, $(srcmaincpp)))
srcexeREL	= $(subst $(SRCDIR),$(BINDIR)$(RELDIR),$(subst .cpp,, $(srcmaincpp)))
# IMPORTANT: Ensure (1) all executable tests are in folder TSTDIR and (2) the file names end with Test.cpp
tstmaincpp = $(wildcard $(TSTDIR)*Test.cpp)
tstexeDBG	= $(subst $(TSTDIR),$(BINDIR)$(DBGDIR),$(subst .cpp,, $(tstmaincpp)))
tstexeREL	= $(subst $(TSTDIR),$(BINDIR)$(RELDIR),$(subst .cpp,, $(tstmaincpp)))
########## space ##########
space = $(subst ,, )
#
#
# build all executables
# run all checks (cpplint, cppcheck, unittest, valgrind)
# generate documentation
all: build check test doc
# build all executables
build: debug release
# build all debug executables
debug: $(srcexeDBG) $(tstexeDBG)
-include $(depfilesDBG)
# build all release executables
release: $(srcexeREL) $(tstexeREL)
-include $(depfilesREL)

#
# determine dependencies
#
$(DBGDIR)%.d: $(SRCDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) -MM -MT "$@ $(patsubst %.d,%.o,$@)" -MF $@ $<
$(DBGDIR)%.d: $(TSTDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) -MM -MT "$@ $(patsubst %.d,%.o,$@)" -MF $@ $<
$(RELDIR)%.d: $(SRCDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) -MM -MT "$@ $(patsubst %.d,%.o,$@)" -MF $@ $<
$(RELDIR)%.d: $(TSTDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) -MM -MT "$@ $(patsubst %.d,%.o,$@)" -MF $@ $<
#
# compile cpp files into object files
#
# debug
$(DBGDIR)%.o: $(SRCDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) $(INCLUDE) $< -o $@ $(DBGFLAGS)
$(DBGDIR)%.o: $(TSTDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) $(INCLUDE) $< -o $@ $(DBGFLAGS)
# release
$(RELDIR)%.o: $(SRCDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) $(INCLUDE) $< -o $@ $(RELFLAGS)
$(RELDIR)%.o: $(TSTDIR)%.cpp
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) $(INCLUDE) $< -o $@ $(RELFLAGS)
#
# link object files to executables
#
# debug
$(srcexeDBG): $(srcobjsDBG)
	@mkdir -p $(@D)
	$(CXX) -o $@ $(subst $(BINDIR),,$(@)).o $(filter-out %Main.o,$(srcobjsDBG))
$(tstexeDBG): $(tstobjsDBG) $(srcobjsDBG)
	@mkdir -p $(@D)
	$(CXX) -o $@ $(subst $(BINDIR),,$(@)).o $(filter-out %Main.o,$(srcobjsDBG)) $(LDTSTFLAGS)
# release
$(srcexeREL): $(srcobjsREL)
	@mkdir -p $(@D)
	$(CXX) -o $@ $(subst $(BINDIR),,$(@)).o $(filter-out %Main.o,$(srcobjsREL))
$(tstexeREL): $(tstobjsREL) $(srcobjsREL)
	@mkdir -p $(@D)
	$(CXX) -o $@ $(subst $(BINDIR),,$(@)).o $(filter-out %Main.o,$(srcobjsREL)) $(LDTSTFLAGS)

#
# run all checks
# - cpplint
# - cppcheck
# - unittests
# - valgrind (tool: memcheck)
#
check: checkstyle checkstatic checkdynamic
# coding guidelines
checkstyle:
	@echo --------------------- running cpplint ---------------------
	cpplint $(headerfiles) $(cppfiles)
ifneq ($(strip $(tfiles)),)
	cpplint --extensions=t $(tfiles)
endif
# static code analysis
checkstatic:
	@echo --------------------- running cppcheck ---------------------
	cppcheck $(headerfiles) $(cppfiles) $(tfiles) --language=c++
# unittests
test: testDBG testREL
testDBG: $(tstexeDBG) $(srcexeDBG)
ifneq ($(strip $(tstexeDBG)),)
	@echo --------------------- running unittests [DBG] ---------------------
	@cd $(BINDIR)$(DBGDIR) && \
		./$(subst $(space), && ./,$(notdir $(tstexeDBG)))
endif
testREL: $(tstexeREL) $(srcexeREL)
ifneq ($(strip $(tstexeREL)),)
	@echo --------------------- running unittests [REL] ---------------------
	@cd $(BINDIR)$(RELDIR) && \
		./$(subst $(space), && ./,$(notdir $(tstexeREL)))
endif
# Run valgrind (tool: memcheck)
checkdynamic: valgrindDBG
valgrindDBG: $(tstexeDBG) $(srcexeDBG)
ifneq ($(strip $(tstexeDBG)),)
	@echo --------------------- running valgrind [DBG] ---------------------
	@cd $(BINDIR)$(DBGDIR) && \
		valgrind --vgdb=no --leak-check=full --quiet \
		./$(subst $(space), > gtest.log && \
		valgrind --vgdb=no --leak-check=full --quiet ./,$(notdir $(tstexeDBG))) > gtest.log
endif
valgrindREL: $(tstexeREL) $(srcexeREL)
ifneq ($(strip $(tstexeREL)),)
	@echo --------------------- running valgrind [REL] ---------------------
	@cd $(BINDIR)$(RELDIR) && \
		valgrind --vgdb=no --leak-check=full --quiet \
		./$(subst $(space), > gtest.log && \
		valgrind --vgdb=no --leak-check=full --quiet ./,$(notdir $(tstexeREL))) > gtest.log
endif
#
# Generate source code documentation
#
doc: $(srcmaincpp) $(headerfiles)
	rm -f -r $(DOCDIR)
	@echo --------------------- running doxygen ---------------------
	doxygen Doxyfile

#
# Clean all
#
clean:
	rm -f $(shell find $(SRCDIR) -name "*.gch") $(shell find $(TSTDIR) -name "*.gch")
	rm -f -r $(DBGDIR)
	rm -f -r $(RELDIR)
	rm -f -r $(BINDIR)
	rm -f -r $(DOCDIR)
