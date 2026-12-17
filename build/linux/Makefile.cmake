# Makefile for building Linux targets:
#
# COPYRIGHT_BEGIN
#
# The MIT License (MIT)
#
# Copyright (c) 2020-2026 Wizzer Works
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
#
#  For information concerning this header file, contact Mark S. Millard,
#  of Wizzer Works at msm@wizzerworks.com.
#
#  More information concerning Wizzer Works may be found at
#
#      http://www.wizzerworks.com
#
# COPYRIGHT_END
#

# Install every file of a program, even one that CMake takes as up to date. The
# Debug and Release builds of an executable have no postfix, so they install to
# the same path; when both were linked in the same second (as in a parallel
# make), CMake would keep the Debug one installed first and skip the Release
# one.
#
# This is only for the programs, in the install rule of each one, which sets
# CMAKE_INSTALL_ALWAYS for its own `make install`. Installing every file gives
# the headers and libraries a new time each time, and then everything built
# with them is built again whenever anything is installed again. Libraries have
# a postfix, so they do not need it.

# Uber targets.
#   studio targets includes sdk, inventor targets
all: studio inventor

clean: studio_clean inventor_clean

clobber: studio_clobber inventor_clobber

install: studio_install inventor_install

uninstall: inventor_uninstall studio_uninstall

# Targets for Magic Lantern utility library.

$(MLE_HOME)/Core/util/linux/mlutil_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlutil cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux; cmake -Hbuild -Bmlutil_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlutil_stage_release: check_env $(MLE_HOME)/Core/util/linux/mlutil_release/Makefile

libmlutil_release: check_env libmlutil_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlutil_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux/mlutil_release; make;

libmlutil_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlutil_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/util/linux/mlutil_release/Makefile; then cd $(MLE_HOME)/Core/util/linux/mlutil_release; make clean; fi

libmlutil_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlutil_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux; rm -rf mlutil_release;

libmlutil_install_release: libmlutil_release
	@echo ""
	@echo "***** Running Makefile target libmlutil_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux/mlutil_release; make install;

libmlutil_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlutil_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/util/linux/mlutil_release/install_manifest.txt; then cd $(MLE_HOME)/Core/util/linux/mlutil_release; make uninstall/fast; fi

$(MLE_HOME)/Core/util/linux/mlutil_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlutil cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux; cmake -Hbuild -Bmlutil_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlutil_stage_debug: check_env $(MLE_HOME)/Core/util/linux/mlutil_debug/Makefile

libmlutil_debug: check_env libmlutil_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlutil_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux/mlutil_debug; make;

libmlutil_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlutil_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/util/linux/mlutil_debug/Makefile; then cd $(MLE_HOME)/Core/util/linux/mlutil_debug; make clean; fi

libmlutil_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlutil_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux; rm -rf mlutil_debug;

libmlutil_install_debug: libmlutil_debug
	@echo ""
	@echo "***** Running Makefile target libmlutil_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/util/linux/mlutil_debug; make install;

libmlutil_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlutil_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/util/linux/mlutil_debug/install_manifest.txt; then cd $(MLE_HOME)/Core/util/linux/mlutil_debug; make uninstall/fast; fi

libmlutil_stage: libmlutil_stage_release libmlutil_stage_debug
libmlutil: libmlutil_release libmlutil_debug
libmlutil_clean: libmlutil_clean_release libmlutil_clean_debug
libmlutil_clobber: libmlutil_clobber_release libmlutil_clobber_debug
libmlutil_install: libmlutil_install_debug libmlutil_install_release
libmlutil_uninstall: libmlutil_uninstall_release libmlutil_uninstall_debug

# Targets for Magic Lantern math library.

$(MLE_HOME)/Core/math/linux/libmlmath_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlmath cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux; cmake -Hlibmlmath -Blibmlmath_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlmath_stage_release: check_env $(MLE_HOME)/Core/math/linux/libmlmath_release/Makefile

libmlmath_release: check_env libmlutil_install_release libmlmath_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlmath_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux/libmlmath_release; make;

libmlmath_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlmath_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/math/linux/libmlmath_release/Makefile; then cd $(MLE_HOME)/Core/math/linux/libmlmath_release; make clean; fi

libmlmath_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlmath_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux; rm -rf libmlmath_release;

libmlmath_install_release: libmlmath_release
	@echo ""
	@echo "***** Running Makefile target libmlmath_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux/libmlmath_release; make install;

libmlmath_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlmath_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/math/linux/libmlmath_release/install_manifest.txt; then cd $(MLE_HOME)/Core/math/linux/libmlmath_release; make uninstall/fast; fi

$(MLE_HOME)/Core/math/linux/libmlmath_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlmath cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux; cmake -Hlibmlmath -Blibmlmath_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlmath_stage_debug: check_env $(MLE_HOME)/Core/math/linux/libmlmath_debug/Makefile

libmlmath_debug: check_env libmlutil_install_debug libmlmath_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlmath_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux/libmlmath_debug; make;

libmlmath_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlmath_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/math/linux/libmlmath_debug/Makefile; then cd $(MLE_HOME)/Core/math/linux/libmlmath_debug; make clean; fi

libmlmath_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlmath_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux; rm -rf libmlmath_debug;

libmlmath_install_debug: libmlmath_debug
	@echo ""
	@echo "***** Running Makefile target libmlmath_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/math/linux/libmlmath_debug; make install;

libmlmath_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlmath_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/math/linux/libmlmath_debug/install_manifest.txt; then cd $(MLE_HOME)/Core/math/linux/libmlmath_debug; make uninstall/fast; fi

libmlmath_stage: libmlmath_stage_release libmlmath_stage_debug
libmlmath: libmlmath_release libmlmath_debug
libmlmath_clean: libmlmath_clean_release libmlmath_clean_debug
libmlmath_clobber: libmlmath_clobber_release libmlmath_clobber_debug
libmlmath_install: libmlmath_install_debug libmlmath_install_release
libmlmath_uninstall: libmlmath_uninstall_release libmlmath_uninstall_debug

# Targets for Magic Lantern DigitalWorkprint library.

$(MLE_HOME)/DigitalWorkprint/lib/dwp_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libDWP cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib; cmake -Hlinux -Bdwp_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libDWP_stage_release: check_env $(MLE_HOME)/DigitalWorkprint/lib/dwp_release/Makefile

libDWP_release: check_env libmlutil_install_release libmlmath_install_release libDWP_stage_release
	@echo ""
	@echo "***** Running Makefile target libDWP_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_release; make;

libDWP_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDWP_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalWorkprint/lib/dwp_release/Makefile; then cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_release; make clean; fi

libDWP_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDWP_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib; rm -rf dwp_release;

libDWP_install_release: libDWP_release
	@echo ""
	@echo "***** Running Makefile target libDWP_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_release; make install;

libDWP_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDWP_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalWorkprint/lib/dwp_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_release; make uninstall/fast; fi

$(MLE_HOME)/DigitalWorkprint/lib/dwp_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libDWP cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib; cmake -Hlinux -Bdwp_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libDWP_stage_debug: check_env $(MLE_HOME)/DigitalWorkprint/lib/dwp_debug/Makefile

libDWP_debug: check_env libmlutil_install_debug libmlmath_install_debug libDWP_stage_debug
	@echo ""
	@echo "***** Running Makefile target libDWP_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_debug; make;

libDWP_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDWP_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalWorkprint/lib/dwp_debug/Makefile; then cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_debug; make clean; fi

libDWP_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDWP_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib; rm -rf dwp_debug;

libDWP_install_debug: libDWP_debug
	@echo ""
	@echo "***** Running Makefile target libDWP_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_debug; make install;

libDWP_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDWP_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalWorkprint/lib/dwp_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalWorkprint/lib/dwp_debug; make uninstall/fast; fi

libDWP_stage: libDWP_stage_release libDWP_stage_debug
libDWP: libDWP_release libDWP_debug
libDWP_clean: libDWP_clean_release libDWP_clean_debug
libDWP_clobber: libDWP_clobber_release libDWP_clobber_debug
libDWP_install: libDWP_install_debug libDWP_install_release
libDWP_uninstall: libDWP_uninstall_release libDWP_uninstall_debug

# Targets for Magic Lantern DigitalPlayprint library.

$(MLE_HOME)/DigitalPlayprint/lib/dpp_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libDPP cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib; cmake -Hlinux -Bdpp_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libDPP_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/lib/dpp_release/Makefile

libDPP_release: check_env libDWP_install_release libDPP_stage_release
	@echo ""
	@echo "***** Running Makefile target libDPP_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_release; make;

libDPP_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDPP_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/lib/dpp_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_release; make clean; fi

libDPP_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDPP_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib; rm -rf dpp_release;

libDPP_install_release: libDPP_release
	@echo ""
	@echo "***** Running Makefile target libDPP_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_release; make install;

libDPP_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDPP_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/lib/dpp_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_release; make uninstall/fast; fi

$(MLE_HOME)/DigitalPlayprint/lib/dpp_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libDPP cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib; cmake -Hlinux -Bdpp_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libDPP_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/lib/dpp_debug/Makefile

libDPP_debug: check_env libDWP_install_debug libDPP_stage_debug
	@echo ""
	@echo "***** Running Makefile target libDPP_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_debug; make;

libDPP_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDPP_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/lib/dpp_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_debug; make clean; fi

libDPP_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDPP_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib; rm -rf dpp_debug;

libDPP_install_debug: libDPP_debug
	@echo ""
	@echo "***** Running Makefile target libDPP_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_debug; make install;

libDPP_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDPP_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/lib/dpp_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/lib/dpp_debug; make uninstall/fast; fi

libDPP_stage: libDPP_stage_release libDPP_stage_debug
libDPP: libDPP_release libDPP_debug
libDPP_clean: libDPP_clean_release libDPP_clean_debug
libDPP_clobber: libDPP_clobber_release libDPP_clobber_debug
libDPP_install: libDPP_install_debug libDPP_install_release
libDPP_uninstall: libDPP_uninstall_release libDPP_uninstall_debug

# Targets for Magic Lantern DigitalPlayprint Runtime Library.

$(MLE_HOME)/DigitalPlayprint/runtime/playprint_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libplayprint cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime; cmake -Hlinux -Bplayprint_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libplayprint_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/runtime/playprint_release/Makefile

libplayprint_release: check_env libplayprint_stage_release
	@echo ""
	@echo "***** Running Makefile target libplayprint_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_release; make;

libplayprint_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libplayprint_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/runtime/playprint_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_release; make clean; fi

libplayprint_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libplayprint_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime; rm -rf playprint_release;

libplayprint_install_release: libplayprint_release
	@echo ""
	@echo "***** Running Makefile target libplayprint_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_release; make install;

libplayprint_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libplayprint_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/runtime/playprint_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_release; make uninstall/fast; fi

$(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libplayprint cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime; cmake -Hlinux -Bplayprint_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libplayprint_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug/Makefile

libplayprint_debug: check_env libplayprint_stage_debug
	@echo ""
	@echo "***** Running Makefile target libplayprint_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug; make;

libplayprint_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libplayprint_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug; make clean; fi

libplayprint_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libplayprint_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime; rm -rf playprint_debug;

libplayprint_install_debug: libplayprint_debug
	@echo ""
	@echo "***** Running Makefile target libplayprint_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug; make install;

libplayprint_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libplayprint_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/runtime/playprint_debug; make uninstall/fast; fi

libplayprint_stage: libplayprint_stage_release libplayprint_stage_debug
libplayprint: libplayprint_release libplayprint_debug
libplayprint_clean: libplayprint_clean_release libplayprint_clean_debug
libplayprint_clobber: libplayprint_clobber_release libplayprint_clobber_debug
libplayprint_install: libplayprint_install_debug libplayprint_install_release
libplayprint_uninstall: libplayprint_uninstall_release libplayprint_uninstall_debug

# Targets for Magic Lantern mastering tools.

# Build rules for DPPGen mastering library.

$(MLE_HOME)/DigitalPlayprint/master/master_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libDPPGen cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master; cmake -Hlinux -Bmaster_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libDPPGen_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/master_release/Makefile

libDPPGen_release: check_env libDPP_install_release libplayprint_install_release libDPPGen_stage_release
	@echo ""
	@echo "***** Running Makefile target libDPPGen_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/master_release; make;

libDPPGen_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDPPGen_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/master_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/master_release; make clean; fi

libDPPGen_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDPPGen_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master; rm -rf master_release;

libDPPGen_install_release: libDPPGen_release
	@echo ""
	@echo "***** Running Makefile target libDPPGen_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/master_release; make install;

libDPPGen_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libDPPGen_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/master_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/master_release; make uninstall/fast; fi

$(MLE_HOME)/DigitalPlayprint/master/master_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libDPPGen cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master; cmake -Hlinux -Bmaster_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libDPPGen_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/master_debug/Makefile

libDPPGen_debug: check_env libDPP_install_debug libplayprint_install_debug libDPPGen_stage_debug
	@echo ""
	@echo "***** Running Makefile target libDPPGen_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/master_debug; make;

libDPPGen_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDPPGen_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/master_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/master_debug; make clean; fi

libDPPGen_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDPPGen_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master; rm -rf master_debug;

libDPPGen_install_debug: libDPPGen_debug
	@echo ""
	@echo "***** Running Makefile target libDPPGen_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/master_debug; make install;

libDPPGen_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libDPPGen_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/master_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/master_debug; make uninstall/fast; fi

libDPPGen_stage: libDPPGen_stage_release libDPPGen_stage_debug
libDPPGen: libDPPGen_release libDPPGen_debug
libDPPGen_clean: libDPPGen_clean_release libDPPGen_clean_debug
libDPPGen_clobber: libDPPGen_clobber_release libDPPGen_clobber_debug
libDPPGen_install: libDPPGen_install_debug libDPPGen_install_release
libDPPGen_uninstall: libDPPGen_uninstall_release libDPPGen_uninstall_debug

# Build rules for gentables mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target gentables cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgentables -Bgentables_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

gentables_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release/Makefile

gentables_release: check_env libDPP_install_release libDPPGen_install_release gentables_stage_release
	@echo ""
	@echo "***** Running Makefile target gentables_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release; make;

gentables_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target gentables_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release; make clean; fi

gentables_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target gentables_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf gentables_release;

gentables_install_release: gentables_release
	@echo ""
	@echo "***** Running Makefile target gentables_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release; CMAKE_INSTALL_ALWAYS=1 make install;

gentables_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target gentables_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target gentables cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgentables -Bgentables_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

gentables_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug/Makefile

gentables_debug: check_env libDPP_install_debug libDPPGen_install_debug gentables_stage_debug
	@echo ""
	@echo "***** Running Makefile target gentables_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug; make;

gentables_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gentables_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug; make clean; fi

gentables_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gentables_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf gentables_debug;

gentables_install_debug: gentables_debug
	@echo ""
	@echo "***** Running Makefile target gentables_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug; CMAKE_INSTALL_ALWAYS=1 make install;

gentables_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gentables_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gentables_debug; xargs rm -vf < install_manifest.txt; fi

gentables_stage: gentables_stage_release gentables_stage_debug
gentables: gentables_release gentables_debug
gentables_clean: gentables_clean_release gentables_clean_debug
gentables_clobber: gentables_clobber_release gentables_clobber_debug
gentables_install: gentables_install_debug gentables_install_release
gentables_uninstall: gentables_uninstall_release gentables_uninstall_debug

# Build rules for gengroup mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target gengroup cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgengroup -Bgengroup_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

gengroup_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release/Makefile

gengroup_release: check_env libplayprint_install_release libDPP_install_release libDPPGen_install_release gengroup_stage_release
	@echo ""
	@echo "***** Running Makefile target gengroup_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release; make;

gengroup_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target gengroup_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release; make clean; fi

gengroup_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target gengroup_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf gengroup_release;

gengroup_install_release: gengroup_release
	@echo ""
	@echo "***** Running Makefile target gengroup_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release; CMAKE_INSTALL_ALWAYS=1 make install;

gengroup_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target gengroup_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target gengroup cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgengroup -Bgengroup_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

gengroup_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug/Makefile

gengroup_debug: check_env libplayprint_install_debug libDPP_install_debug libDPPGen_install_debug gengroup_stage_debug
	@echo ""
	@echo "***** Running Makefile target gengroup_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug; make;

gengroup_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gengroup_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug; make clean; fi

gengroup_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gengroup_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf gengroup_debug;

gengroup_install_debug: gengroup_debug
	@echo ""
	@echo "***** Running Makefile target gengroup_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug; CMAKE_INSTALL_ALWAYS=1 make install;

gengroup_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gengroup_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gengroup_debug; xargs rm -vf < install_manifest.txt; fi

gengroup_stage: gengroup_stage_release gengroup_stage_debug
gengroup: gengroup_release gengroup_debug
gengroup_clean: gengroup_clean_release gengroup_clean_debug
gengroup_clobber: gengroup_clobber_release gengroup_clobber_debug
gengroup_install: gengroup_install_debug gengroup_install_release
gengroup_uninstall: gengroup_uninstall_release gengroup_uninstall_debug

# Build rules for genscene mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target genscene cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenscene -Bgenscene_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genscene_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release/Makefile

genscene_release: check_env libDPPGen_install_release genscene_stage_release
	@echo ""
	@echo "***** Running Makefile target genscene_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release; make;

genscene_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target genscene_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release; make clean; fi

genscene_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target genscene_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genscene_release;

genscene_install_release: genscene_release
	@echo ""
	@echo "***** Running Makefile target genscene_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release; CMAKE_INSTALL_ALWAYS=1 make install;

genscene_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target genscene_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target genscene cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenscene -Bgenscene_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genscene_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug/Makefile

genscene_debug: check_env libDPPGen_install_debug genscene_stage_debug
	@echo ""
	@echo "***** Running Makefile target genscene_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug; make;

genscene_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genscene_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug; make clean; fi

genscene_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genscene_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genscene_debug;

genscene_install_debug: genscene_debug
	@echo ""
	@echo "***** Running Makefile target genscene_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug; CMAKE_INSTALL_ALWAYS=1 make install;

genscene_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genscene_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genscene_debug; xargs rm -vf < install_manifest.txt; fi

genscene_stage: genscene_stage_release genscene_stage_debug
genscene: genscene_release genscene_debug
genscene_clean: genscene_clean_release genscene_clean_debug
genscene_clobber: genscene_clobber_release genscene_clobber_debug
genscene_install: genscene_install_debug genscene_install_release
genscene_uninstall: genscene_uninstall_release genscene_uninstall_debug

# Build rules for genmedia mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target genmedia cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenmedia -Bgenmedia_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genmedia_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release/Makefile

genmedia_release: check_env libDPPGen_install_release genmedia_stage_release
	@echo ""
	@echo "***** Running Makefile target genmedia_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release; make;

genmedia_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target genmedia_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release; make clean; fi

genmedia_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target genmedia_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genmedia_release;

genmedia_install_release: genmedia_release
	@echo ""
	@echo "***** Running Makefile target genmedia_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release; CMAKE_INSTALL_ALWAYS=1 make install;

genmedia_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target genmedia_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target genmedia cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenmedia -Bgenmedia_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genmedia_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug/Makefile

genmedia_debug: check_env libDPPGen_install_debug genmedia_stage_debug
	@echo ""
	@echo "***** Running Makefile target genmedia_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug; make;

genmedia_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genmedia_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug; make clean; fi

genmedia_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genmedia_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genmedia_debug;

genmedia_install_debug: genmedia_debug
	@echo ""
	@echo "***** Running Makefile target genmedia_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug; CMAKE_INSTALL_ALWAYS=1 make install;

genmedia_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genmedia_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmedia_debug; xargs rm -vf < install_manifest.txt; fi

genmedia_stage: genmedia_stage_release genmedia_stage_debug
genmedia: genmedia_release genmedia_debug
genmedia_clean: genmedia_clean_release genmedia_clean_debug
genmedia_clobber: genmedia_clobber_release genmedia_clobber_debug
genmedia_install: genmedia_install_debug genmedia_install_release
genmedia_uninstall: genmedia_uninstall_release genmedia_uninstall_debug

# Build rules for genmakefile mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target genmakefile cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenmakefile -Bgenmakefile_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genmakefile_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release/Makefile

genmakefile_release: check_env libDPPGen_install_release genmakefile_stage_release
	@echo ""
	@echo "***** Running Makefile target genmakefile_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release; make;

genmakefile_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target genmakefile_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release; make clean; fi

genmakefile_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target genmakefile_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genmakefile_release;

genmakefile_install_release: genmakefile_release
	@echo ""
	@echo "***** Running Makefile target genmakefile_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release; CMAKE_INSTALL_ALWAYS=1 make install;

genmakefile_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target genmakefile_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target genmakefile cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenmakefile -Bgenmakefile_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genmakefile_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug/Makefile

genmakefile_debug: check_env libDPPGen_install_debug genmakefile_stage_debug
	@echo ""
	@echo "***** Running Makefile target genmakefile_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug; make;

genmakefile_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genmakefile_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug; make clean; fi

genmakefile_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genmakefile_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genmakefile_debug;

genmakefile_install_debug: genmakefile_debug
	@echo ""
	@echo "***** Running Makefile target genmakefile_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug; CMAKE_INSTALL_ALWAYS=1 make install;

genmakefile_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genmakefile_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genmakefile_debug; xargs rm -vf < install_manifest.txt; fi

genmakefile_stage: genmakefile_stage_release genmakefile_stage_debug
genmakefile: genmakefile_release genmakefile_debug
genmakefile_clean: genmakefile_clean_release genmakefile_clean_debug
genmakefile_clobber: genmakefile_clobber_release genmakefile_clobber_debug
genmakefile_install: genmakefile_install_debug genmakefile_install_release
genmakefile_uninstall: genmakefile_uninstall_release genmakefile_uninstall_debug

# Build rules for genppscript mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target genppscript cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenppscript -Bgenppscript_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genppscript_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release/Makefile

genppscript_release: check_env libDPPGen_install_release genppscript_stage_release
	@echo ""
	@echo "***** Running Makefile target genppscript_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release; make;

genppscript_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target genppscript_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release; make clean; fi

genppscript_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target genppscript_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genppscript_release;

genppscript_install_release: genppscript_release
	@echo ""
	@echo "***** Running Makefile target genppscript_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release; CMAKE_INSTALL_ALWAYS=1 make install;

genppscript_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target genppscript_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target genppscript cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenppscript -Bgenppscript_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genppscript_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug/Makefile

genppscript_debug: check_env libDPPGen_install_debug genppscript_stage_debug
	@echo ""
	@echo "***** Running Makefile target genppscript_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug; make;

genppscript_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genppscript_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug; make clean; fi

genppscript_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genppscript_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genppscript_debug;

genppscript_install_debug: genppscript_debug
	@echo ""
	@echo "***** Running Makefile target genppscript_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug; CMAKE_INSTALL_ALWAYS=1 make install;

genppscript_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genppscript_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genppscript_debug; xargs rm -vf < install_manifest.txt; fi

genppscript_stage: genppscript_stage_release genppscript_stage_debug
genppscript: genppscript_release genppscript_debug
genppscript_clean: genppscript_clean_release genppscript_clean_debug
genppscript_clobber: genppscript_clobber_release genppscript_clobber_debug
genppscript_install: genppscript_install_debug genppscript_install_release
genppscript_uninstall: genppscript_uninstall_release genppscript_uninstall_debug

# Build rules for gendpp mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target gendpp cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgendpp -Bgendpp_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

gendpp_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release/Makefile

gendpp_release: check_env libDPPGen_install_release gendpp_stage_release
	@echo ""
	@echo "***** Running Makefile target gendpp_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release; make;

gendpp_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target gendpp_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release; make clean; fi

gendpp_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target gendpp_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf gendpp_release;

gendpp_install_release: gendpp_release
	@echo ""
	@echo "***** Running Makefile target gendpp_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release; CMAKE_INSTALL_ALWAYS=1 make install;

gendpp_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target gendpp_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target gendpp cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgendpp -Bgendpp_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

gendpp_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug/Makefile

gendpp_debug: check_env libDPPGen_install_debug gendpp_stage_debug
	@echo ""
	@echo "***** Running Makefile target gendpp_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug; make;

gendpp_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gendpp_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug; make clean; fi

gendpp_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gendpp_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf gendpp_debug;

gendpp_install_debug: gendpp_debug
	@echo ""
	@echo "***** Running Makefile target gendpp_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug; CMAKE_INSTALL_ALWAYS=1 make install;

gendpp_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target gendpp_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/gendpp_debug; xargs rm -vf < install_manifest.txt; fi

gendpp_stage: gendpp_stage_release gendpp_stage_debug
gendpp: gendpp_release gendpp_debug
gendpp_clean: gendpp_clean_release gendpp_clean_debug
gendpp_clobber: gendpp_clobber_release gendpp_clobber_debug
gendpp_install: gendpp_install_debug gendpp_install_release
gendpp_uninstall: gendpp_uninstall_release gendpp_uninstall_debug

# Build rules for dumpgroup mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpgroup cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpgroup -Bdumpgroup_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpgroup_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release/Makefile

dumpgroup_release: check_env libDPPGen_install_release dumpgroup_stage_release
	@echo ""
	@echo "***** Running Makefile target dumpgroup_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release; make;

dumpgroup_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpgroup_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release; make clean; fi

dumpgroup_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpgroup_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpgroup_release;

dumpgroup_install_release: dumpgroup_release
	@echo ""
	@echo "***** Running Makefile target dumpgroup_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release; CMAKE_INSTALL_ALWAYS=1 make install;

dumpgroup_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpgroup_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpgroup cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpgroup -Bdumpgroup_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpgroup_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug/Makefile

dumpgroup_debug: check_env libDPPGen_install_debug dumpgroup_stage_debug
	@echo ""
	@echo "***** Running Makefile target dumpgroup_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug; make;

dumpgroup_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpgroup_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug; make clean; fi

dumpgroup_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpgroup_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpgroup_debug;

dumpgroup_install_debug: dumpgroup_debug
	@echo ""
	@echo "***** Running Makefile target dumpgroup_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug; CMAKE_INSTALL_ALWAYS=1 make install;

dumpgroup_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpgroup_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpgroup_debug; xargs rm -vf < install_manifest.txt; fi

dumpgroup_stage: dumpgroup_stage_release dumpgroup_stage_debug
dumpgroup: dumpgroup_release dumpgroup_debug
dumpgroup_clean: dumpgroup_clean_release dumpgroup_clean_debug
dumpgroup_clobber: dumpgroup_clobber_release dumpgroup_clobber_debug
dumpgroup_install: dumpgroup_install_debug dumpgroup_install_release
dumpgroup_uninstall: dumpgroup_uninstall_release dumpgroup_uninstall_debug

# Build rules for dumpscene mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpscene cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpscene -Bdumpscene_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpscene_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release/Makefile

dumpscene_release: check_env libDPPGen_install_release dumpscene_stage_release
	@echo ""
	@echo "***** Running Makefile target dumpscene_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release; make;

dumpscene_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpscene_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release; make clean; fi

dumpscene_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpscene_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpscene_release;

dumpscene_install_release: dumpscene_release
	@echo ""
	@echo "***** Running Makefile target dumpscene_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release; CMAKE_INSTALL_ALWAYS=1 make install;

dumpscene_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpscene_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpscene cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpscene -Bdumpscene_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpscene_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug/Makefile

dumpscene_debug: check_env libDPPGen_install_debug dumpscene_stage_debug
	@echo ""
	@echo "***** Running Makefile target dumpscene_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug; make;

dumpscene_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpscene_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug; make clean; fi

dumpscene_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpscene_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpscene_debug;

dumpscene_install_debug: dumpscene_debug
	@echo ""
	@echo "***** Running Makefile target dumpscene_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug; CMAKE_INSTALL_ALWAYS=1 make install;

dumpscene_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpscene_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpscene_debug; xargs rm -vf < install_manifest.txt; fi

dumpscene_stage: dumpscene_stage_release dumpscene_stage_debug
dumpscene: dumpscene_release dumpscene_debug
dumpscene_clean: dumpscene_clean_release dumpscene_clean_debug
dumpscene_clobber: dumpscene_clobber_release dumpscene_clobber_debug
dumpscene_install: dumpscene_install_debug dumpscene_install_release
dumpscene_uninstall: dumpscene_uninstall_release dumpscene_uninstall_debug

# Build rules for dumpmedia mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpmedia cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpmedia -Bdumpmedia_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpmedia_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release/Makefile

dumpmedia_release: check_env libDPPGen_install_release dumpmedia_stage_release
	@echo ""
	@echo "***** Running Makefile target dumpmedia_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release; make;

dumpmedia_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpmedia_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release; make clean; fi

dumpmedia_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpmedia_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpmedia_release;

dumpmedia_install_release: dumpmedia_release
	@echo ""
	@echo "***** Running Makefile target dumpmedia_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release; CMAKE_INSTALL_ALWAYS=1 make install;

dumpmedia_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpmedia_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpmedia cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpmedia -Bdumpmedia_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpmedia_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug/Makefile

dumpmedia_debug: check_env libDPPGen_install_debug dumpmedia_stage_debug
	@echo ""
	@echo "***** Running Makefile target dumpmedia_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug; make;

dumpmedia_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpmedia_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug; make clean; fi

dumpmedia_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpmedia_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpmedia_debug;

dumpmedia_install_debug: dumpmedia_debug
	@echo ""
	@echo "***** Running Makefile target dumpmedia_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug; CMAKE_INSTALL_ALWAYS=1 make install;

dumpmedia_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpmedia_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpmedia_debug; xargs rm -vf < install_manifest.txt; fi

dumpmedia_stage: dumpmedia_stage_release dumpmedia_stage_debug
dumpmedia: dumpmedia_release dumpmedia_debug
dumpmedia_clean: dumpmedia_clean_release dumpmedia_clean_debug
dumpmedia_clobber: dumpmedia_clobber_release dumpmedia_clobber_debug
dumpmedia_install: dumpmedia_install_debug dumpmedia_install_release
dumpmedia_uninstall: dumpmedia_uninstall_release dumpmedia_uninstall_debug

# Build rules for dumpdpp mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpdpp cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpdpp -Bdumpdpp_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpdpp_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release/Makefile

dumpdpp_release: check_env libDPPGen_install_release dumpdpp_stage_release
	@echo ""
	@echo "***** Running Makefile target dumpdpp_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release; make;

dumpdpp_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpdpp_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release; make clean; fi

dumpdpp_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpdpp_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpdpp_release;

dumpdpp_install_release: dumpdpp_release
	@echo ""
	@echo "***** Running Makefile target dumpdpp_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release; CMAKE_INSTALL_ALWAYS=1 make install;

dumpdpp_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target dumpdpp_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target dumpdpp cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hdumpdpp -Bdumpdpp_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

dumpdpp_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug/Makefile

dumpdpp_debug: check_env libDPPGen_install_debug dumpdpp_stage_debug
	@echo ""
	@echo "***** Running Makefile target dumpdpp_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug; make;

dumpdpp_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpdpp_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug; make clean; fi

dumpdpp_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpdpp_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf dumpdpp_debug;

dumpdpp_install_debug: dumpdpp_debug
	@echo ""
	@echo "***** Running Makefile target dumpdpp_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug; CMAKE_INSTALL_ALWAYS=1 make install;

dumpdpp_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target dumpdpp_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/dumpdpp_debug; xargs rm -vf < install_manifest.txt; fi

dumpdpp_stage: dumpdpp_stage_release dumpdpp_stage_debug
dumpdpp: dumpdpp_release dumpdpp_debug
dumpdpp_clean: dumpdpp_clean_release dumpdpp_clean_debug
dumpdpp_clobber: dumpdpp_clobber_release dumpdpp_clobber_debug
dumpdpp_install: dumpdpp_install_debug dumpdpp_install_release
dumpdpp_uninstall: dumpdpp_uninstall_release dumpdpp_uninstall_debug

# Build rules for genant mastering tool.

$(MLE_HOME)/DigitalPlayprint/master/linux/genant_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target genant cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenant -Bgenant_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genant_stage_release: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genant_release/Makefile

genant_release: check_env libplayprint_install_release libDPP_install_release libDPPGen_install_release genant_stage_release
	@echo ""
	@echo "***** Running Makefile target genant_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_release; make;

genant_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target genant_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genant_release/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_release; make clean; fi

genant_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target genant_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genant_release;

genant_install_release: genant_release
	@echo ""
	@echo "***** Running Makefile target genant_install_release *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_release; CMAKE_INSTALL_ALWAYS=1 make install;

genant_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target genant_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genant_release/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target genant cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; cmake -Hgenant -Bgenant_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

genant_stage_debug: check_env $(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug/Makefile

genant_debug: check_env libplayprint_install_debug libDPP_install_debug libDPPGen_install_debug genant_stage_debug
	@echo ""
	@echo "***** Running Makefile target genant_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug; make;

genant_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genant_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug/Makefile; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug; make clean; fi

genant_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genant_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux; rm -rf genant_debug;

genant_install_debug: genant_debug
	@echo ""
	@echo "***** Running Makefile target genant_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug; CMAKE_INSTALL_ALWAYS=1 make install;

genant_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target genant_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug/install_manifest.txt; then cd $(MLE_HOME)/DigitalPlayprint/master/linux/genant_debug; xargs rm -vf < install_manifest.txt; fi

genant_stage: genant_stage_release genant_stage_debug
genant: genant_release genant_debug
genant_clean: genant_clean_release genant_clean_debug
genant_clobber: genant_clobber_release genant_clobber_debug
genant_install: genant_install_debug genant_install_release
genant_uninstall: genant_uninstall_release genant_uninstall_debug

# Build rules for all mastering components.

master: libDPPGen gentables gengroup genscene genmedia genmakefile genppscript gendpp genant dumpgroup dumpscene dumpmedia dumpdpp

master_clean: libDPPGen_clean gentables_clean gengroup_clean genscene_clean genmedia_clean genmakefile_clean genppscript_clean gendpp_clean genant_clean dumpgroup_clean dumpscene_clean dumpmedia_clean dumpdpp_clean

master_clobber: libDPPGen_clobber gentables_clobber gengroup_clobber genscene_clobber genmedia_clobber genmakefile_clobber genppscript_clobber gendpp_clobber genant_clobber dumpgroup_clobber dumpscene_clobber dumpmedia_clobber dumpdpp_clobber

master_install: libDPPGen_install gentables_install gengroup_install genscene_install genmedia_install genmakefile_install genppscript_install gendpp_install genant_install dumpgroup_install dumpscene_install dumpmedia_install dumpdpp_install

master_uninstall: dumpdpp_uninstall dumpmedia_uninstall dumpscene_uninstall dumpgroup_uninstall genant_uninstall gendpp_uninstall genppscript_uninstall genmakefile_uninstall genmedia_uninstall genscene_uninstall gengroup_uninstall gentables_uninstall libDPPGen_uninstall

# Targets for Magic Lantern Runtime Engine libraries.

$(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; cmake -Hrehearsal -Bmlert_rehearsal_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlert_rehearsal_stage_release: check_env $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release/Makefile

libmlert_rehearsal_release: check_env libDWP_install_release libDPP_install_release libmlert_rehearsal_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release; make;

libmlert_rehearsal_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release/Makefile; then cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release; make clean; fi

libmlert_rehearsal_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; rm -rf mlert_rehearsal_release;

libmlert_rehearsal_install_release: libmlert_rehearsal_release
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release; make install;

libmlert_rehearsal_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release/install_manifest.txt; then cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_release; make uninstall/fast; fi

$(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; cmake -Hrehearsal -Bmlert_rehearsal_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlert_rehearsal_stage_debug: check_env $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug/Makefile

libmlert_rehearsal_debug: check_env libDWP_install_debug libDPP_install_debug libmlert_rehearsal_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug; make;

libmlert_rehearsal_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug/Makefile; then cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug; make clean; fi

libmlert_rehearsal_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; rm -rf mlert_rehearsal_debug;

libmlert_rehearsal_install_debug: libmlert_rehearsal_debug
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug; make install;

libmlert_rehearsal_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_rehearsal_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug/install_manifest.txt; then cd $(MLE_HOME)/Core/mlert/linux/mlert_rehearsal_debug; make uninstall/fast; fi

libmlert_rehearsal_stage: libmlert_rehearsal_stage_release libmlert_rehearsal_stage_debug
libmlert_rehearsal: libmlert_rehearsal_release libmlert_rehearsal_debug
libmlert_rehearsal_clean: libmlert_rehearsal_clean_release libmlert_rehearsal_clean_debug
libmlert_rehearsal_clobber: libmlert_rehearsal_clobber_release libmlert_rehearsal_clobber_debug
libmlert_rehearsal_install: libmlert_rehearsal_install_debug libmlert_rehearsal_install_release
libmlert_rehearsal_uninstall: libmlert_rehearsal_uninstall_release libmlert_rehearsal_uninstall_debug

$(MLE_HOME)/Core/mlert/linux/mlert_runtime_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; cmake -Hruntime -Bmlert_runtime_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlert_runtime_stage_release: check_env $(MLE_HOME)/Core/mlert/linux/mlert_runtime_release/Makefile

libmlert_runtime_release: check_env libDWP_install_release libDPP_install_release libplayprint_install_release libmlert_runtime_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_release; make;

libmlert_runtime_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_runtime_release/Makefile; then cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_release; make clean; fi

libmlert_runtime_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; rm -rf mlert_runtime_release;

libmlert_runtime_install_release: libmlert_runtime_release
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_release; make install;

libmlert_runtime_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_runtime_release/install_manifest.txt; then cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_release; make uninstall/fast; fi

$(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; cmake -Hruntime -Bmlert_runtime_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlert_runtime_stage_debug: check_env $(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug/Makefile

libmlert_runtime_debug: check_env libDWP_install_debug libDPP_install_debug libplayprint_install_debug libmlert_runtime_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug; make;

libmlert_runtime_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug/Makefile; then cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug; make clean; fi

libmlert_runtime_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; rm -rf mlert_runtime_debug;

libmlert_runtime_install_debug: libmlert_runtime_debug
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug; make install;

libmlert_runtime_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_runtime_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug/install_manifest.txt; then cd $(MLE_HOME)/Core/mlert/linux/mlert_runtime_debug; make uninstall/fast; fi

libmlert_runtime_stage: libmlert_runtime_stage_release libmlert_runtime_stage_debug
libmlert_runtime: libmlert_runtime_release libmlert_runtime_debug
libmlert_runtime_clean: libmlert_runtime_clean_release libmlert_runtime_clean_debug
libmlert_runtime_clobber: libmlert_runtime_clobber_release libmlert_runtime_clobber_debug
libmlert_runtime_install: libmlert_runtime_install_debug libmlert_runtime_install_release
libmlert_runtime_uninstall: libmlert_runtime_uninstall_release libmlert_runtime_uninstall_debug

$(MLE_HOME)/Core/mlert/linux/mlert_inventor_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; cmake -Hinventor -Bmlert_inventor_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlert_inventor_stage_release: check_env $(MLE_HOME)/Core/mlert/linux/mlert_inventor_release/Makefile

libmlert_inventor_release: check_env libDWP_install_release libDPP_install_release libmlert_inventor_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_release; make;

libmlert_inventor_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_inventor_release/Makefile; then cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_release; make clean; fi

libmlert_inventor_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; rm -rf mlert_inventor_release;

libmlert_inventor_install_release: libmlert_inventor_release
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_release; make install;

libmlert_inventor_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_inventor_release/install_manifest.txt; then cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_release; make uninstall/fast; fi

$(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; cmake -Hinventor -Bmlert_inventor_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlert_inventor_stage_debug: check_env $(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug/Makefile

libmlert_inventor_debug: check_env libDWP_install_debug libDPP_install_debug libmlert_inventor_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug; make;

libmlert_inventor_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug/Makefile; then cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug; make clean; fi

libmlert_inventor_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux; rm -rf mlert_inventor_debug;

libmlert_inventor_install_debug: libmlert_inventor_debug
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug; make install;

libmlert_inventor_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlert_inventor_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug/install_manifest.txt; then cd $(MLE_HOME)/Core/mlert/linux/mlert_inventor_debug; make uninstall/fast; fi

libmlert_inventor_stage: libmlert_inventor_stage_release libmlert_inventor_stage_debug
libmlert_inventor: libmlert_inventor_release libmlert_inventor_debug
libmlert_inventor_clean: libmlert_inventor_clean_release libmlert_inventor_clean_debug
libmlert_inventor_clobber: libmlert_inventor_clobber_release libmlert_inventor_clobber_debug
libmlert_inventor_install: libmlert_inventor_install_debug libmlert_inventor_install_release
libmlert_inventor_uninstall: libmlert_inventor_uninstall_release libmlert_inventor_uninstall_debug

libmlert_stage: libmlert_rehearsal_stage libmlert_runtime_stage libmlert_inventor_stage
libmlert: libmlert_rehearsal_clean libmlert_rehearsal libmlert_runtime_clean libmlert_runtime libmlert_inventor_clean libmlert_inventor
libmlert_clean: libmlert_rehearsal_clean libmlert_runtime_clean libmlert_inventor_clean
libmlert_clobber: libmlert_rehearsal_clobber libmlert_runtime_clobber libmlert_inventor_clobber
libmlert_install: libmlert_rehearsal_clean libmlert_rehearsal_install libmlert_runtime_clean libmlert_runtime_install libmlert_inventor_clean libmlert_inventor_install
libmlert_uninstall: libmlert_rehearsal_uninstall libmlert_runtime_uninstall libmlert_inventor_uninstall

# Targets for Magic Lantern SDK Properties

$(MLE_HOME)/Parts/props/props_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target props cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props; cmake -Hlinux -Bprops_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

props_stage_release: check_env $(MLE_HOME)/Parts/props/props_release/Makefile

props_release: check_env props_stage_release
	@echo ""
	@echo "***** Running Makefile target props_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props/props_release; make;

props_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target props_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/props/props_release/Makefile; then cd $(MLE_HOME)/Parts/props/props_release; make clean; fi

props_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target props_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props; rm -rf props_release;

props_install_release: props_release
	@echo ""
	@echo "***** Running Makefile target props_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props/props_release; make install;

props_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target props_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/props/props_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/props/props_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/props/props_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target props cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props; cmake -Hlinux -Bprops_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

props_stage_debug: check_env $(MLE_HOME)/Parts/props/props_debug/Makefile

props_debug: check_env props_stage_debug
	@echo ""
	@echo "***** Running Makefile target props_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props/props_debug; make;

props_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target props_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/props/props_debug/Makefile; then cd $(MLE_HOME)/Parts/props/props_debug; make clean; fi

props_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target props_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props; rm -rf props_debug;

props_install_debug: props_debug
	@echo ""
	@echo "***** Running Makefile target props_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/props/props_debug; make install;

props_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target props_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/props/props_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/props/props_debug; make uninstall/fast; fi

props_stage: props_stage_release props_stage_debug
props: props_release props_debug
props_clean: props_clean_release props_clean_debug
props_clobber: props_clobber_release props_clobber_debug
props_install: props_install_debug props_install_release
props_uninstall: props_uninstall_release props_uninstall_debug

# Targets for Magic Lantern SDK Packages

$(MLE_HOME)/Parts/packages/linux/packages_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target packages cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux; cmake -Hbuild -Bpackages_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

packages_stage_release: check_env $(MLE_HOME)/Parts/packages/linux/packages_release/Makefile

packages_release: check_env libmlert_runtime_install_release packages_stage_release
	@echo ""
	@echo "***** Running Makefile target packages_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux/packages_release; make;

packages_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target packages_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/packages/linux/packages_release/Makefile; then cd $(MLE_HOME)/Parts/packages/linux/packages_release; make clean; fi

packages_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target packages_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux; rm -rf packages_release;

packages_install_release: packages_release
	@echo ""
	@echo "***** Running Makefile target packages_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux/packages_release; make install;

packages_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target packages_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/packages/linux/packages_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/packages/linux/packages_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/packages/linux/packages_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target packages cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux; cmake -Hbuild -Bpackages_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

packages_stage_debug: check_env $(MLE_HOME)/Parts/packages/linux/packages_debug/Makefile

packages_debug: check_env libmlert_runtime_install_debug packages_stage_debug
	@echo ""
	@echo "***** Running Makefile target packages_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux/packages_debug; make;

packages_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target packages_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/packages/linux/packages_debug/Makefile; then cd $(MLE_HOME)/Parts/packages/linux/packages_debug; make clean; fi

packages_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target packages_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux; rm -rf packages_debug;

packages_install_debug: packages_debug
	@echo ""
	@echo "***** Running Makefile target packages_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/packages/linux/packages_debug; make install;

packages_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target packages_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/packages/linux/packages_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/packages/linux/packages_debug; make uninstall/fast; fi

packages_stage: packages_stage_release packages_stage_debug
packages: packages_release packages_debug
packages_clean: packages_clean_release packages_clean_debug
packages_clobber: packages_clobber_release packages_clobber_debug
packages_install: packages_install_debug packages_install_release
packages_uninstall: packages_uninstall_release packages_uninstall_debug

# Targets for Magic Lantern SDK Roles

$(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; cmake -Hivrole-rehearsal -Bivrole_rehearsal_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

roles_rehearsal_stage_release: check_env $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release/Makefile

roles_rehearsal_release: check_env libmlert_rehearsal_install_release props_install_release roles_rehearsal_stage_release
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release; make;

roles_rehearsal_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release/Makefile; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release; make clean; fi

roles_rehearsal_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; rm -rf ivrole_rehearsal_release;

roles_rehearsal_install_release: roles_rehearsal_release
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release; make install;

roles_rehearsal_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; cmake -Hivrole-rehearsal -Bivrole_rehearsal_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

roles_rehearsal_stage_debug: check_env $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug/Makefile

roles_rehearsal_debug: check_env libmlert_rehearsal_install_debug props_install_debug roles_rehearsal_stage_debug
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug; make;

roles_rehearsal_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug/Makefile; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug; make clean; fi

roles_rehearsal_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; rm -rf ivrole_rehearsal_debug;

roles_rehearsal_install_debug: roles_rehearsal_debug
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug; make install;

roles_rehearsal_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_rehearsal_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_rehearsal_debug; make uninstall/fast; fi

roles_rehearsal_stage: roles_rehearsal_stage_release roles_rehearsal_stage_debug
roles_rehearsal: roles_rehearsal_release roles_rehearsal_debug
roles_rehearsal_clean: roles_rehearsal_clean_release roles_rehearsal_clean_debug
roles_rehearsal_clobber: roles_rehearsal_clobber_release roles_rehearsal_clobber_debug
roles_rehearsal_install: roles_rehearsal_install_debug roles_rehearsal_install_release
roles_rehearsal_uninstall: roles_rehearsal_uninstall_release roles_rehearsal_uninstall_debug

$(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target roles_runtime cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; cmake -Hivrole-runtime -Bivrole_runtime_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

roles_runtime_stage_release: check_env $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release/Makefile

roles_runtime_release: check_env libmlert_runtime_install_release props_install_release roles_runtime_stage_release
	@echo ""
	@echo "***** Running Makefile target roles_runtime_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release; make;

roles_runtime_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_runtime_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release/Makefile; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release; make clean; fi

roles_runtime_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_runtime_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; rm -rf ivrole_runtime_release;

roles_runtime_install_release: roles_runtime_release
	@echo ""
	@echo "***** Running Makefile target roles_runtime_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release; make install;

roles_runtime_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_runtime_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target roles_runtime cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; cmake -Hivrole-runtime -Bivrole_runtime_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

roles_runtime_stage_debug: check_env $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug/Makefile

roles_runtime_debug: check_env libmlert_runtime_install_debug props_install_debug roles_runtime_stage_debug
	@echo ""
	@echo "***** Running Makefile target roles_runtime_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug; make;

roles_runtime_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_runtime_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug/Makefile; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug; make clean; fi

roles_runtime_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_runtime_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; rm -rf ivrole_runtime_debug;

roles_runtime_install_debug: roles_runtime_debug
	@echo ""
	@echo "***** Running Makefile target roles_runtime_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug; make install;

roles_runtime_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_runtime_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_runtime_debug; make uninstall/fast; fi

roles_runtime_stage: roles_runtime_stage_release roles_runtime_stage_debug
roles_runtime: roles_runtime_release roles_runtime_debug
roles_runtime_clean: roles_runtime_clean_release roles_runtime_clean_debug
roles_runtime_clobber: roles_runtime_clobber_release roles_runtime_clobber_debug
roles_runtime_install: roles_runtime_install_debug roles_runtime_install_release
roles_runtime_uninstall: roles_runtime_uninstall_release roles_runtime_uninstall_debug

$(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target roles_inventor cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; cmake -Hivrole-inventor -Bivrole_inventor_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

roles_inventor_stage_release: check_env $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release/Makefile

roles_inventor_release: check_env libmlert_inventor_install_release props_install_release roles_inventor_stage_release
	@echo ""
	@echo "***** Running Makefile target roles_inventor_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release; make;

roles_inventor_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_inventor_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release/Makefile; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release; make clean; fi

roles_inventor_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_inventor_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; rm -rf ivrole_inventor_release;

roles_inventor_install_release: roles_inventor_release
	@echo ""
	@echo "***** Running Makefile target roles_inventor_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release; make install;

roles_inventor_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target roles_inventor_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target roles_inventor cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; cmake -Hivrole-inventor -Bivrole_inventor_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

roles_inventor_stage_debug: check_env $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug/Makefile

roles_inventor_debug: check_env libmlert_inventor_install_debug props_install_debug roles_inventor_stage_debug
	@echo ""
	@echo "***** Running Makefile target roles_inventor_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug; make;

roles_inventor_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_inventor_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug/Makefile; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug; make clean; fi

roles_inventor_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_inventor_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux; rm -rf ivrole_inventor_debug;

roles_inventor_install_debug: roles_inventor_debug
	@echo ""
	@echo "***** Running Makefile target roles_inventor_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug; make install;

roles_inventor_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target roles_inventor_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/roles/inventor/build/linux/ivrole_inventor_debug; make uninstall/fast; fi

roles_inventor_stage: roles_inventor_stage_release roles_inventor_stage_debug
roles_inventor: roles_inventor_release roles_inventor_debug
roles_inventor_clean: roles_inventor_clean_release roles_inventor_clean_debug
roles_inventor_clobber: roles_inventor_clobber_release roles_inventor_clobber_debug
roles_inventor_install: roles_inventor_install_debug roles_inventor_install_release
roles_inventor_uninstall: roles_inventor_uninstall_release roles_inventor_uninstall_debug

roles_stage: roles_rehearsal_stage roles_runtime_stage roles_inventor_stage
roles: roles_rehearsal_clean roles_rehearsal roles_runtime_clean roles_runtime roles_inventor_clean roles_inventor
roles_clean: roles_rehearsal_clean roles_runtime_clean roles_inventor_clean
roles_clobber: roles_rehearsal_clobber roles_runtime_clobber roles_inventor_clobber
roles_install: roles_rehearsal_clean roles_rehearsal_install roles_runtime_clean roles_runtime_install roles_inventor_clean roles_inventor_install
roles_uninstall: roles_rehearsal_uninstall roles_runtime_uninstall roles_inventor_uninstall

# Targets for Magic Lantern SDK MediaRefs

$(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; cmake -Hivmref-rehearsal -Bivmref_rehearsal_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

mediarefs_rehearsal_stage_release: check_env $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release/Makefile

mediarefs_rehearsal_release: check_env libmlert_rehearsal_install_release mediarefs_rehearsal_stage_release
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release; make;

mediarefs_rehearsal_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release/Makefile; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release; make clean; fi

mediarefs_rehearsal_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; rm -rf ivmref_rehearsal_release;

mediarefs_rehearsal_install_release: mediarefs_rehearsal_release
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release; make install;

mediarefs_rehearsal_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; cmake -Hivmref-rehearsal -Bivmref_rehearsal_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

mediarefs_rehearsal_stage_debug: check_env $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug/Makefile

mediarefs_rehearsal_debug: check_env libmlert_rehearsal_install_debug mediarefs_rehearsal_stage_debug
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug; make;

mediarefs_rehearsal_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug/Makefile; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug; make clean; fi

mediarefs_rehearsal_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; rm -rf ivmref_rehearsal_debug;

mediarefs_rehearsal_install_debug: mediarefs_rehearsal_debug
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug; make install;

mediarefs_rehearsal_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_rehearsal_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_rehearsal_debug; make uninstall/fast; fi

mediarefs_rehearsal_stage: mediarefs_rehearsal_stage_release mediarefs_rehearsal_stage_debug
mediarefs_rehearsal: mediarefs_rehearsal_release mediarefs_rehearsal_debug
mediarefs_rehearsal_clean: mediarefs_rehearsal_clean_release mediarefs_rehearsal_clean_debug
mediarefs_rehearsal_clobber: mediarefs_rehearsal_clobber_release mediarefs_rehearsal_clobber_debug
mediarefs_rehearsal_install: mediarefs_rehearsal_install_debug mediarefs_rehearsal_install_release
mediarefs_rehearsal_uninstall: mediarefs_rehearsal_uninstall_release mediarefs_rehearsal_uninstall_debug

$(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; cmake -Hivmref-runtime -Bivmref_runtime_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

mediarefs_runtime_stage_release: check_env $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release/Makefile

mediarefs_runtime_release: check_env libmlert_runtime_install_release mediarefs_runtime_stage_release
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release; make;

mediarefs_runtime_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release/Makefile; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release; make clean; fi

mediarefs_runtime_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; rm -rf ivmref_runtime_release;

mediarefs_runtime_install_release: mediarefs_runtime_release
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release; make install;

mediarefs_runtime_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; cmake -Hivmref-runtime -Bivmref_runtime_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

mediarefs_runtime_stage_debug: check_env $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug/Makefile

mediarefs_runtime_debug: check_env libmlert_runtime_install_debug mediarefs_runtime_stage_debug
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug; make;

mediarefs_runtime_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug/Makefile; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug; make clean; fi

mediarefs_runtime_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; rm -rf ivmref_runtime_debug;

mediarefs_runtime_install_debug: mediarefs_runtime_debug
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug; make install;

mediarefs_runtime_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_runtime_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_runtime_debug; make uninstall/fast; fi

mediarefs_runtime_stage: mediarefs_runtime_stage_release mediarefs_runtime_stage_debug
mediarefs_runtime: mediarefs_runtime_release mediarefs_runtime_debug
mediarefs_runtime_clean: mediarefs_runtime_clean_release mediarefs_runtime_clean_debug
mediarefs_runtime_clobber: mediarefs_runtime_clobber_release mediarefs_runtime_clobber_debug
mediarefs_runtime_install: mediarefs_runtime_install_debug mediarefs_runtime_install_release
mediarefs_runtime_uninstall: mediarefs_runtime_uninstall_release mediarefs_runtime_uninstall_debug

$(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; cmake -Hivmref-inventor -Bivmref_inventor_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

mediarefs_inventor_stage_release: check_env $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release/Makefile

mediarefs_inventor_release: check_env libmlert_inventor_install_release mediarefs_inventor_stage_release
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release; make;

mediarefs_inventor_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release/Makefile; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release; make clean; fi

mediarefs_inventor_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; rm -rf ivmref_inventor_release;

mediarefs_inventor_install_release: mediarefs_inventor_release
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release; make install;

mediarefs_inventor_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; cmake -Hivmref-inventor -Bivmref_inventor_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

mediarefs_inventor_stage_debug: check_env $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug/Makefile

mediarefs_inventor_debug: check_env libmlert_inventor_install_debug mediarefs_inventor_stage_debug
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug; make;

mediarefs_inventor_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug/Makefile; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug; make clean; fi

mediarefs_inventor_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux; rm -rf ivmref_inventor_debug;

mediarefs_inventor_install_debug: mediarefs_inventor_debug
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug; make install;

mediarefs_inventor_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target mediarefs_inventor_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/mediaref/inventor/build/linux/ivmref_inventor_debug; make uninstall/fast; fi

mediarefs_inventor_stage: mediarefs_inventor_stage_release mediarefs_inventor_stage_debug
mediarefs_inventor: mediarefs_inventor_release mediarefs_inventor_debug
mediarefs_inventor_clean: mediarefs_inventor_clean_release mediarefs_inventor_clean_debug
mediarefs_inventor_clobber: mediarefs_inventor_clobber_release mediarefs_inventor_clobber_debug
mediarefs_inventor_install: mediarefs_inventor_install_debug mediarefs_inventor_install_release
mediarefs_inventor_uninstall: mediarefs_inventor_uninstall_release mediarefs_inventor_uninstall_debug

mediarefs_stage: mediarefs_rehearsal_stage mediarefs_runtime_stage mediarefs_inventor_stage
mediarefs: mediarefs_rehearsal_clean mediarefs_rehearsal mediarefs_runtime_clean mediarefs_runtime mediarefs_inventor_clean mediarefs_inventor
mediarefs_clean: mediarefs_rehearsal_clean mediarefs_runtime_clean mediarefs_inventor_clean
mediarefs_clobber: mediarefs_rehearsal_clobber mediarefs_runtime_clobber mediarefs_inventor_clobber
mediarefs_install: mediarefs_rehearsal_clean mediarefs_rehearsal_install mediarefs_runtime_clean mediarefs_runtime_install mediarefs_inventor_clean mediarefs_inventor_install
mediarefs_uninstall: mediarefs_rehearsal_uninstall mediarefs_runtime_uninstall mediarefs_inventor_uninstall

# Targets for Magic Lantern SDK Sets

$(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; cmake -Hivset-rehearsal -Bivset_rehearsal_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

sets_rehearsal_stage_release: check_env $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release/Makefile

sets_rehearsal_release: check_env props_install_release libmlert_rehearsal_install_release sets_rehearsal_stage_release
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release; make;

sets_rehearsal_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release/Makefile; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release; make clean; fi

sets_rehearsal_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; rm -rf ivset_rehearsal_release;

sets_rehearsal_install_release: sets_rehearsal_release
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release; make install;

sets_rehearsal_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; cmake -Hivset-rehearsal -Bivset_rehearsal_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

sets_rehearsal_stage_debug: check_env $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug/Makefile

sets_rehearsal_debug: check_env props_install_debug libmlert_rehearsal_install_debug sets_rehearsal_stage_debug
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug; make;

sets_rehearsal_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug/Makefile; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug; make clean; fi

sets_rehearsal_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; rm -rf ivset_rehearsal_debug;

sets_rehearsal_install_debug: sets_rehearsal_debug
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug; make install;

sets_rehearsal_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_rehearsal_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_rehearsal_debug; make uninstall/fast; fi

sets_rehearsal_stage: sets_rehearsal_stage_release sets_rehearsal_stage_debug
sets_rehearsal: sets_rehearsal_release sets_rehearsal_debug
sets_rehearsal_clean: sets_rehearsal_clean_release sets_rehearsal_clean_debug
sets_rehearsal_clobber: sets_rehearsal_clobber_release sets_rehearsal_clobber_debug
sets_rehearsal_install: sets_rehearsal_install_debug sets_rehearsal_install_release
sets_rehearsal_uninstall: sets_rehearsal_uninstall_release sets_rehearsal_uninstall_debug

$(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target sets_runtime cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; cmake -Hivset-runtime -Bivset_runtime_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

sets_runtime_stage_release: check_env $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release/Makefile

sets_runtime_release: check_env props_install_release libmlert_runtime_install_release sets_runtime_stage_release
	@echo ""
	@echo "***** Running Makefile target sets_runtime_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release; make;

sets_runtime_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_runtime_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release/Makefile; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release; make clean; fi

sets_runtime_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_runtime_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; rm -rf ivset_runtime_release;

sets_runtime_install_release: sets_runtime_release
	@echo ""
	@echo "***** Running Makefile target sets_runtime_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release; make install;

sets_runtime_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_runtime_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target sets_runtime cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; cmake -Hivset-runtime -Bivset_runtime_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

sets_runtime_stage_debug: check_env $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug/Makefile

sets_runtime_debug: check_env props_install_debug libmlert_runtime_install_debug sets_runtime_stage_debug
	@echo ""
	@echo "***** Running Makefile target sets_runtime_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug; make;

sets_runtime_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_runtime_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug/Makefile; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug; make clean; fi

sets_runtime_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_runtime_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; rm -rf ivset_runtime_debug;

sets_runtime_install_debug: sets_runtime_debug
	@echo ""
	@echo "***** Running Makefile target sets_runtime_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug; make install;

sets_runtime_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_runtime_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_runtime_debug; make uninstall/fast; fi

sets_runtime_stage: sets_runtime_stage_release sets_runtime_stage_debug
sets_runtime: sets_runtime_release sets_runtime_debug
sets_runtime_clean: sets_runtime_clean_release sets_runtime_clean_debug
sets_runtime_clobber: sets_runtime_clobber_release sets_runtime_clobber_debug
sets_runtime_install: sets_runtime_install_debug sets_runtime_install_release
sets_runtime_uninstall: sets_runtime_uninstall_release sets_runtime_uninstall_debug

$(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target sets_inventor cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; cmake -Hivset-inventor -Bivset_inventor_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

sets_inventor_stage_release: check_env $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release/Makefile

sets_inventor_release: check_env props_install_release libmlert_inventor_install_release sets_inventor_stage_release
	@echo ""
	@echo "***** Running Makefile target sets_inventor_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release; make;

sets_inventor_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_inventor_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release/Makefile; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release; make clean; fi

sets_inventor_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_inventor_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; rm -rf ivset_inventor_release;

sets_inventor_install_release: sets_inventor_release
	@echo ""
	@echo "***** Running Makefile target sets_inventor_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release; make install;

sets_inventor_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target sets_inventor_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target sets_inventor cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; cmake -Hivset-inventor -Bivset_inventor_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

sets_inventor_stage_debug: check_env $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug/Makefile

sets_inventor_debug: check_env props_install_debug libmlert_inventor_install_debug sets_inventor_stage_debug
	@echo ""
	@echo "***** Running Makefile target sets_inventor_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug; make;

sets_inventor_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_inventor_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug/Makefile; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug; make clean; fi

sets_inventor_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_inventor_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build; rm -rf ivset_inventor_debug;

sets_inventor_install_debug: sets_inventor_debug
	@echo ""
	@echo "***** Running Makefile target sets_inventor_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug; make install;

sets_inventor_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target sets_inventor_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/sets/inventor/build/ivset_inventor_debug; make uninstall/fast; fi

sets_inventor_stage: sets_inventor_stage_release sets_inventor_stage_debug
sets_inventor: sets_inventor_release sets_inventor_debug
sets_inventor_clean: sets_inventor_clean_release sets_inventor_clean_debug
sets_inventor_clobber: sets_inventor_clobber_release sets_inventor_clobber_debug
sets_inventor_install: sets_inventor_install_debug sets_inventor_install_release
sets_inventor_uninstall: sets_inventor_uninstall_release sets_inventor_uninstall_debug

sets_stage: sets_rehearsal_stage sets_runtime_stage sets_inventor_stage
sets: sets_rehearsal_clean sets_rehearsal sets_runtime_clean sets_runtime sets_inventor_clean sets_inventor
sets_clean: sets_rehearsal_clean sets_runtime_clean sets_inventor_clean
sets_clobber: sets_rehearsal_clobber sets_runtime_clobber sets_inventor_clobber
sets_install: sets_rehearsal_clean sets_rehearsal_install sets_runtime_clean sets_runtime_install sets_inventor_clean sets_inventor_install
sets_uninstall: sets_rehearsal_uninstall sets_runtime_uninstall sets_inventor_uninstall

# Targets for Magic Lantern SDK Stages

$(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; cmake -Hivstage-rehearsal -Bivstage_rehearsal_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

stages_rehearsal_stage_release: check_env $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release/Makefile

stages_rehearsal_release: check_env libmlert_rehearsal_install_release roles_rehearsal_install_release mediarefs_rehearsal_install_release sets_rehearsal_install_release stages_rehearsal_stage_release
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release; make;

stages_rehearsal_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release/Makefile; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release; make clean; fi

stages_rehearsal_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; rm -rf ivstage_rehearsal_release;

stages_rehearsal_install_release: stages_rehearsal_release
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release; make install;

stages_rehearsal_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; cmake -Hivstage-rehearsal -Bivstage_rehearsal_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

stages_rehearsal_stage_debug: check_env $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug/Makefile

stages_rehearsal_debug: check_env libmlert_rehearsal_install_debug roles_rehearsal_install_debug mediarefs_rehearsal_install_debug sets_rehearsal_install_debug stages_rehearsal_stage_debug
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug; make;

stages_rehearsal_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug/Makefile; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug; make clean; fi

stages_rehearsal_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; rm -rf ivstage_rehearsal_debug;

stages_rehearsal_install_debug: stages_rehearsal_debug
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug; make install;

stages_rehearsal_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_rehearsal_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_rehearsal_debug; make uninstall/fast; fi

stages_rehearsal_stage: stages_rehearsal_stage_release stages_rehearsal_stage_debug
stages_rehearsal: stages_rehearsal_release stages_rehearsal_debug
stages_rehearsal_clean: stages_rehearsal_clean_release stages_rehearsal_clean_debug
stages_rehearsal_clobber: stages_rehearsal_clobber_release stages_rehearsal_clobber_debug
stages_rehearsal_install: stages_rehearsal_install_debug stages_rehearsal_install_release
stages_rehearsal_uninstall: stages_rehearsal_uninstall_release stages_rehearsal_uninstall_debug

$(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target stages_runtime cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; cmake -Hivstage-runtime -Bivstage_runtime_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

stages_runtime_stage_release: check_env $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release/Makefile

stages_runtime_release: check_env libmlert_runtime_install_release roles_runtime_install_release mediarefs_runtime_install_release sets_runtime_install_release stages_runtime_stage_release
	@echo ""
	@echo "***** Running Makefile target stages_runtime_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release; make;

stages_runtime_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_runtime_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release/Makefile; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release; make clean; fi

stages_runtime_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_runtime_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; rm -rf ivstage_runtime_release;

stages_runtime_install_release: stages_runtime_release
	@echo ""
	@echo "***** Running Makefile target stages_runtime_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release; make install;

stages_runtime_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_runtime_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target stages_runtime cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; cmake -Hivstage-runtime -Bivstage_runtime_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

stages_runtime_stage_debug: check_env $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug/Makefile

stages_runtime_debug: check_env libmlert_runtime_install_debug roles_runtime_install_debug mediarefs_runtime_install_debug sets_runtime_install_debug stages_runtime_stage_debug
	@echo ""
	@echo "***** Running Makefile target stages_runtime_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug; make;

stages_runtime_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_runtime_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug/Makefile; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug; make clean; fi

stages_runtime_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_runtime_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; rm -rf ivstage_runtime_debug;

stages_runtime_install_debug: stages_runtime_debug
	@echo ""
	@echo "***** Running Makefile target stages_runtime_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug; make install;

stages_runtime_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_runtime_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_runtime_debug; make uninstall/fast; fi

stages_runtime_stage: stages_runtime_stage_release stages_runtime_stage_debug
stages_runtime: stages_runtime_release stages_runtime_debug
stages_runtime_clean: stages_runtime_clean_release stages_runtime_clean_debug
stages_runtime_clobber: stages_runtime_clobber_release stages_runtime_clobber_debug
stages_runtime_install: stages_runtime_install_debug stages_runtime_install_release
stages_runtime_uninstall: stages_runtime_uninstall_release stages_runtime_uninstall_debug

$(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target stages_inventor cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; cmake -Hivstage-inventor -Bivstage_inventor_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

stages_inventor_stage_release: check_env $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release/Makefile

stages_inventor_release: check_env libmlert_inventor_install_release roles_inventor_install_release mediarefs_inventor_install_release sets_inventor_install_release stages_inventor_stage_release
	@echo ""
	@echo "***** Running Makefile target stages_inventor_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release; make;

stages_inventor_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_inventor_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release/Makefile; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release; make clean; fi

stages_inventor_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_inventor_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; rm -rf ivstage_inventor_release;

stages_inventor_install_release: stages_inventor_release
	@echo ""
	@echo "***** Running Makefile target stages_inventor_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release; make install;

stages_inventor_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target stages_inventor_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target stages_inventor cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; cmake -Hivstage-inventor -Bivstage_inventor_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

stages_inventor_stage_debug: check_env $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug/Makefile

stages_inventor_debug: check_env libmlert_inventor_install_debug roles_inventor_install_debug mediarefs_inventor_install_debug sets_inventor_install_debug stages_inventor_stage_debug
	@echo ""
	@echo "***** Running Makefile target stages_inventor_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug; make;

stages_inventor_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_inventor_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug/Makefile; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug; make clean; fi

stages_inventor_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_inventor_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux; rm -rf ivstage_inventor_debug;

stages_inventor_install_debug: stages_inventor_debug
	@echo ""
	@echo "***** Running Makefile target stages_inventor_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug; make install;

stages_inventor_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target stages_inventor_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/stages/inventor/build/linux/ivstage_inventor_debug; make uninstall/fast; fi

stages_inventor_stage: stages_inventor_stage_release stages_inventor_stage_debug
stages_inventor: stages_inventor_release stages_inventor_debug
stages_inventor_clean: stages_inventor_clean_release stages_inventor_clean_debug
stages_inventor_clobber: stages_inventor_clobber_release stages_inventor_clobber_debug
stages_inventor_install: stages_inventor_install_debug stages_inventor_install_release
stages_inventor_uninstall: stages_inventor_uninstall_release stages_inventor_uninstall_debug

stages_stage: stages_rehearsal_stage stages_runtime_stage stages_inventor_stage
stages: stages_rehearsal_clean stages_rehearsal stages_runtime_clean stages_runtime stages_inventor_clean stages_inventor
stages_clean: stages_rehearsal_clean stages_runtime_clean stages_inventor_clean
stages_clobber: stages_rehearsal_clobber stages_runtime_clobber stages_inventor_clobber
stages_install: stages_rehearsal_clean stages_rehearsal_install stages_runtime_clean stages_runtime_install stages_inventor_clean stages_inventor_install
stages_uninstall: stages_rehearsal_uninstall stages_runtime_uninstall stages_inventor_uninstall

# Targets for Magic Lantern SDK Actors

$(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; cmake -Hivactor_rehearsal -Bivactor_rehearsal_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

actors_rehearsal_stage_release: check_env $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release/Makefile

actors_rehearsal_release: check_env actors_rehearsal_stage_release
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release; make;

actors_rehearsal_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release/Makefile; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release; make clean; fi

actors_rehearsal_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; rm -rf ivactor_rehearsal_release;

actors_rehearsal_install_release: actors_rehearsal_release
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release; make install;

actors_rehearsal_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; cmake -Hivactor_rehearsal -Bivactor_rehearsal_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

actors_rehearsal_stage_debug: check_env $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug/Makefile

actors_rehearsal_debug: check_env actors_rehearsal_stage_debug
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug; make;

actors_rehearsal_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug/Makefile; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug; make clean; fi

actors_rehearsal_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; rm -rf ivactor_rehearsal_debug;

actors_rehearsal_install_debug: actors_rehearsal_debug
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug; make install;

actors_rehearsal_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_rehearsal_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_rehearsal_debug; make uninstall/fast; fi

actors_rehearsal_stage: actors_rehearsal_stage_release actors_rehearsal_stage_debug
actors_rehearsal: actors_rehearsal_release actors_rehearsal_debug
actors_rehearsal_clean: actors_rehearsal_clean_release actors_rehearsal_clean_debug
actors_rehearsal_clobber: actors_rehearsal_clobber_release actors_rehearsal_clobber_debug
actors_rehearsal_install: actors_rehearsal_install_debug actors_rehearsal_install_release
actors_rehearsal_uninstall: actors_rehearsal_uninstall_release actors_rehearsal_uninstall_debug

$(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target actors_runtime cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; cmake -Hivactor_runtime -Bivactor_runtime_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

actors_runtime_stage_release: check_env $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release/Makefile

actors_runtime_release: check_env actors_runtime_stage_release
	@echo ""
	@echo "***** Running Makefile target actors_runtime_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release; make;

actors_runtime_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_runtime_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release/Makefile; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release; make clean; fi

actors_runtime_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_runtime_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; rm -rf ivactor_runtime_release;

actors_runtime_install_release: actors_runtime_release
	@echo ""
	@echo "***** Running Makefile target actors_runtime_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release; make install;

actors_runtime_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_runtime_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target actors_runtime cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; cmake -Hivactor_runtime -Bivactor_runtime_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

actors_runtime_stage_debug: check_env $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug/Makefile

actors_runtime_debug: check_env actors_runtime_stage_debug
	@echo ""
	@echo "***** Running Makefile target actors_runtime_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug; make;

actors_runtime_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_runtime_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug/Makefile; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug; make clean; fi

actors_runtime_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_runtime_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; rm -rf ivactor_runtime_debug;

actors_runtime_install_debug: actors_runtime_debug
	@echo ""
	@echo "***** Running Makefile target actors_runtime_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug; make install;

actors_runtime_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_runtime_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_runtime_debug; make uninstall/fast; fi

actors_runtime_stage: actors_runtime_stage_release actors_runtime_stage_debug
actors_runtime: actors_runtime_release actors_runtime_debug
actors_runtime_clean: actors_runtime_clean_release actors_runtime_clean_debug
actors_runtime_clobber: actors_runtime_clobber_release actors_runtime_clobber_debug
actors_runtime_install: actors_runtime_install_debug actors_runtime_install_release
actors_runtime_uninstall: actors_runtime_uninstall_release actors_runtime_uninstall_debug

$(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target actors_inventor cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; cmake -Hivactor_inventor -Bivactor_inventor_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

actors_inventor_stage_release: check_env $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release/Makefile

actors_inventor_release: check_env actors_inventor_stage_release
	@echo ""
	@echo "***** Running Makefile target actors_inventor_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release; make;

actors_inventor_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_inventor_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release/Makefile; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release; make clean; fi

actors_inventor_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_inventor_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; rm -rf ivactor_inventor_release;

actors_inventor_install_release: actors_inventor_release
	@echo ""
	@echo "***** Running Makefile target actors_inventor_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release; make install;

actors_inventor_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target actors_inventor_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release/install_manifest.txt; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_release; make uninstall/fast; fi

$(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target actors_inventor cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; cmake -Hivactor_inventor -Bivactor_inventor_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

actors_inventor_stage_debug: check_env $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug/Makefile

actors_inventor_debug: check_env actors_inventor_stage_debug
	@echo ""
	@echo "***** Running Makefile target actors_inventor_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug; make;

actors_inventor_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_inventor_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug/Makefile; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug; make clean; fi

actors_inventor_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_inventor_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux; rm -rf ivactor_inventor_debug;

actors_inventor_install_debug: actors_inventor_debug
	@echo ""
	@echo "***** Running Makefile target actors_inventor_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug; make install;

actors_inventor_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target actors_inventor_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug/install_manifest.txt; then cd $(MLE_HOME)/Parts/actors/inventor/build/linux/ivactor_inventor_debug; make uninstall/fast; fi

actors_inventor_stage: actors_inventor_stage_release actors_inventor_stage_debug
actors_inventor: actors_inventor_release actors_inventor_debug
actors_inventor_clean: actors_inventor_clean_release actors_inventor_clean_debug
actors_inventor_clobber: actors_inventor_clobber_release actors_inventor_clobber_debug
actors_inventor_install: actors_inventor_install_debug actors_inventor_install_release
actors_inventor_uninstall: actors_inventor_uninstall_release actors_inventor_uninstall_debug

actors_stage: actors_rehearsal_stage actors_runtime_stage actors_inventor_stage
actors: actors_rehearsal_clean actors_rehearsal actors_runtime_clean actors_runtime actors_inventor_clean actors_inventor
actors_clean: actors_rehearsal_clean actors_runtime_clean actors_inventor_clean
actors_clobber: actors_rehearsal_clobber actors_runtime_clobber actors_inventor_clobber
actors_install: actors_rehearsal_clean actors_rehearsal_install actors_runtime_clean actors_runtime_install actors_inventor_clean actors_inventor_install
actors_uninstall: actors_rehearsal_uninstall actors_runtime_uninstall actors_inventor_uninstall

# Targets for Magic Lantern SDK Players

$(MLE_HOME)/Players/rehearsal/build/player_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target players cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build; cmake -Hlinux -Bplayer_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

players_stage_release: check_env $(MLE_HOME)/Players/rehearsal/build/player_release/Makefile

players_release: check_env libmleatk_install_release stages_rehearsal_install_release libmlloaders_rehearsal_install_release players_stage_release
	@echo ""
	@echo "***** Running Makefile target players_release *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build/player_release; make;

players_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target players_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Players/rehearsal/build/player_release/Makefile; then cd $(MLE_HOME)/Players/rehearsal/build/player_release; make clean; fi

players_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target players_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build; rm -rf player_release;

players_install_release: players_release
	@echo ""
	@echo "***** Running Makefile target players_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build/player_release; CMAKE_INSTALL_ALWAYS=1 make install;

players_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target players_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Players/rehearsal/build/player_release/install_manifest.txt; then cd $(MLE_HOME)/Players/rehearsal/build/player_release; xargs rm -vf < install_manifest.txt; fi

$(MLE_HOME)/Players/rehearsal/build/player_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target players cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build; cmake -Hlinux -Bplayer_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

players_stage_debug: check_env $(MLE_HOME)/Players/rehearsal/build/player_debug/Makefile

players_debug: check_env libmleatk_install_debug stages_rehearsal_install_debug libmlloaders_rehearsal_install_debug players_stage_debug
	@echo ""
	@echo "***** Running Makefile target players_debug *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build/player_debug; make;

players_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target players_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Players/rehearsal/build/player_debug/Makefile; then cd $(MLE_HOME)/Players/rehearsal/build/player_debug; make clean; fi

players_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target players_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build; rm -rf player_debug;

players_install_debug: players_debug
	@echo ""
	@echo "***** Running Makefile target players_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Players/rehearsal/build/player_debug; CMAKE_INSTALL_ALWAYS=1 make install;

players_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target players_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Players/rehearsal/build/player_debug/install_manifest.txt; then cd $(MLE_HOME)/Players/rehearsal/build/player_debug; xargs rm -vf < install_manifest.txt; fi

players_stage: players_stage_release players_stage_debug
players: players_release players_debug
players_clean: players_clean_release players_clean_debug
players_clobber: players_clobber_release players_clobber_debug
players_install: players_install_debug players_install_release
players_uninstall: players_uninstall_release players_uninstall_debug

# Magic Lantern SDK
#  sdk build does not include Qt target for Linux. See Makefile.qt.

sdk: libmlutil libmlmath libDWP libDPP libplayprint libDPPGen gentables gengroup genscene genmedia genmakefile genppscript gendpp genant dumpgroup dumpscene dumpmedia dumpdpp libmlert props packages roles mediarefs sets stages actors libmlloaders libmleatk

sdk_clean: libmlutil_clean libmlmath_clean libDWP_clean libDPP_clean libplayprint_clean libDPPGen_clean gentables_clean gengroup_clean genscene_clean genmedia_clean genmakefile_clean genppscript_clean gendpp_clean genant_clean dumpgroup_clean dumpscene_clean dumpmedia_clean dumpdpp_clean libmlert_clean props_clean packages_clean roles_clean mediarefs_clean sets_clean stages_clean actors_clean libmlloaders_clean libmleatk_clean

sdk_clobber: libmlutil_clobber libmlmath_clobber libDWP_clobber libDPP_clobber libplayprint_clobber libDPPGen_clobber gentables_clobber gengroup_clobber genscene_clobber genmedia_clobber genmakefile_clobber genppscript_clobber gendpp_clobber genant_clobber dumpgroup_clobber dumpscene_clobber dumpmedia_clobber dumpdpp_clobber libmlert_clobber props_clobber packages_clobber roles_clobber mediarefs_clobber sets_clobber stages_clobber actors_clobber libmlloaders_clobber libmleatk_clobber

sdk_install: libmlutil_install libmlmath_install libDWP_install libDPP_install libplayprint_install libDPPGen_install gentables_install gengroup_install genscene_install genmedia_install genmakefile_install genppscript_install gendpp_install genant_install dumpgroup_install dumpscene_install dumpmedia_install dumpdpp_install libmlert_install props_install packages_install roles_install mediarefs_install sets_install stages_install actors_install libmlloaders_install libmleatk_install

# The core libraries (utility, math, DWP and DPP) are uninstalled last, after
# everything that is built with them; a build directory that is out of date
# configures again when it is uninstalled, and then needs them.
core_uninstall: libDPP_uninstall libDWP_uninstall libmlmath_uninstall libmlutil_uninstall

sdk_uninstall: sdk_components_uninstall core_uninstall
sdk_components_uninstall: libmleatk_uninstall libmlloaders_uninstall actors_uninstall stages_uninstall sets_uninstall mediarefs_uninstall roles_uninstall props_uninstall packages_uninstall libmlert_uninstall dumpdpp_uninstall dumpmedia_uninstall dumpscene_uninstall dumpgroup_uninstall genant_uninstall gendpp_uninstall genppscript_uninstall genmakefile_uninstall genmedia_uninstall genscene_uninstall gengroup_uninstall gentables_uninstall libDPPGen_uninstall libplayprint_uninstall


sdk_rehearsal: libmlutil libmlmath libDWP libDPP libmlert_rehearsal props roles_rehearsal mediarefs_rehearsal sets_rehearsal stages_rehearsal actors_rehearsal libmleatk libmlloaders_rehearsal players

sdk_rehearsal_clean: libmlutil_clean libmlmath_clean libDWP_clean libDPP_clean libmlert_rehearsal_clean props_clean roles_rehearsal_clean mediarefs_rehearsal_clean sets_rehearsal_clean stages_rehearsal_clean actors_rehearsal_clean libmleatk_clean libmlloaders_rehearsal_clean players_clean

sdk_rehearsal_clobber: libmlutil_clobber libmlmath_clobber libDWP_clobber libDPP_clobber libmlert_rehearsal_clobber props_clobber roles_rehearsal_clobber mediarefs_rehearsal_clobber sets_rehearsal_clobber stages_rehearsal_clobber actors_rehearsal_clobber libmleatk_clobber libmlloaders_rehearsal_clobber players_clobber

sdk_rehearsal_install: libmlutil_install libmlmath_install libDWP_install libDPP_install libmlert_rehearsal_install props_install roles_rehearsal_install mediarefs_rehearsal_install sets_rehearsal_install stages_rehearsal_install actors_rehearsal_install libmleatk_install libmlloaders_rehearsal_install players_install

sdk_rehearsal_uninstall: sdk_rehearsal_components_uninstall core_uninstall
sdk_rehearsal_components_uninstall: players_uninstall libmlloaders_rehearsal_uninstall libmleatk_uninstall actors_rehearsal_uninstall stages_rehearsal_uninstall sets_rehearsal_uninstall mediarefs_rehearsal_uninstall roles_rehearsal_uninstall props_uninstall libmlert_rehearsal_uninstall


sdk_runtime: libmlutil libmlmath libDWP libDPP libplayprint libDPPGen gentables gengroup genscene genmedia genmakefile genppscript gendpp genant dumpgroup dumpscene dumpmedia dumpdpp libmlert_runtime props packages roles_runtime mediarefs_runtime sets_runtime stages_runtime actors_runtime libmlloaders_runtime

sdk_runtime_clean: libmlutil_clean libmlmath_clean libDWP_clean libDPP_clean libplayprint_clean libDPPGen_clean gentables_clean gengroup_clean genscene_clean genmedia_clean genmakefile_clean genppscript_clean gendpp_clean genant_clean dumpgroup_clean dumpscene_clean dumpmedia_clean dumpdpp_clean libmlert_runtime_clean props_clean packages_clean roles_runtime_clean mediarefs_runtime_clean sets_runtime_clean stages_runtime_clean actors_runtime_clean libmlloaders_runtime_clean

sdk_runtime_clobber: libmlutil_clobber libmlmath_clobber libDWP_clobber libDPP_clobber libplayprint_clobber libDPPGen_clobber gentables_clobber gengroup_clobber genscene_clobber genmedia_clobber genmakefile_clobber genppscript_clobber gendpp_clobber genant_clobber dumpgroup_clobber dumpscene_clobber dumpmedia_clobber dumpdpp_clobber libmlert_runtime_clobber props_clobber packages_clobber roles_runtime_clobber mediarefs_runtime_clobber sets_runtime_clobber stages_runtime_clobber actors_runtime_clobber libmlloaders_runtime_clobber

sdk_runtime_install: libmlutil_install libmlmath_install libDWP_install libDPP_install libplayprint_install libDPPGen_install gentables_install gengroup_install genscene_install genmedia_install genmakefile_install genppscript_install gendpp_install genant_install dumpgroup_install dumpscene_install dumpmedia_install dumpdpp_install libmlert_runtime_install props_install packages_install roles_runtime_install mediarefs_runtime_install sets_runtime_install stages_runtime_install actors_runtime_install libmlloaders_runtime_install

sdk_runtime_uninstall: sdk_runtime_components_uninstall core_uninstall
sdk_runtime_components_uninstall: libmlloaders_runtime_uninstall actors_runtime_uninstall stages_runtime_uninstall sets_runtime_uninstall mediarefs_runtime_uninstall roles_runtime_uninstall props_uninstall packages_uninstall libmlert_runtime_uninstall dumpdpp_uninstall dumpmedia_uninstall dumpscene_uninstall dumpgroup_uninstall genant_uninstall gendpp_uninstall genppscript_uninstall genmakefile_uninstall genmedia_uninstall genscene_uninstall gengroup_uninstall gentables_uninstall libDPPGen_uninstall libplayprint_uninstall


sdk_inventor: libmlutil libmlmath libDWP libDPP libplayprint libDPPGen gentables gengroup genscene genmedia genmakefile genppscript gendpp genant dumpgroup dumpscene dumpmedia dumpdpp libmlert_inventor props roles_inventor mediarefs_inventor sets_inventor stages_inventor actors_inventor libmlloaders_inventor

sdk_inventor_clean: libmlutil_clean libmlmath_clean libDWP_clean libDPP_clean libplayprint_clean libDPPGen_clean gentables_clean gengroup_clean genscene_clean genmedia_clean genmakefile_clean genppscript_clean gendpp_clean genant_clean dumpgroup_clean dumpscene_clean dumpmedia_clean dumpdpp_clean libmlert_inventor_clean props_clean roles_inventor_clean mediarefs_inventor_clean sets_inventor_clean stages_inventor_clean actors_inventor_clean libmlloaders_inventor_clean

sdk_inventor_clobber: libmlutil_clobber libmlmath_clobber libDWP_clobber libDPP_clobber libplayprint_clobber libDPPGen_clobber gentables_clobber gengroup_clobber genscene_clobber genmedia_clobber genmakefile_clobber genppscript_clobber gendpp_clobber genant_clobber dumpgroup_clobber dumpscene_clobber dumpmedia_clobber dumpdpp_clobber libmlert_inventor_clobber props_clobber roles_inventor_clobber mediarefs_inventor_clobber sets_inventor_clobber stages_inventor_clobber actors_inventor_clobber libmlloaders_inventor_clobber

sdk_inventor_install: libmlutil_install libmlmath_install libDWP_install libDPP_install libplayprint_install libDPPGen_install gentables_install gengroup_install genscene_install genmedia_install genmakefile_install genppscript_install gendpp_install genant_install dumpgroup_install dumpscene_install dumpmedia_install dumpdpp_install libmlert_inventor_install props_install roles_inventor_install mediarefs_inventor_install sets_inventor_install stages_inventor_install actors_inventor_install libmlloaders_inventor_install

sdk_inventor_uninstall: sdk_inventor_components_uninstall core_uninstall
sdk_inventor_components_uninstall: libmlloaders_inventor_uninstall actors_inventor_uninstall stages_inventor_uninstall sets_inventor_uninstall mediarefs_inventor_uninstall roles_inventor_uninstall props_uninstall libmlert_inventor_uninstall dumpdpp_uninstall dumpmedia_uninstall dumpscene_uninstall dumpgroup_uninstall genant_uninstall gendpp_uninstall genppscript_uninstall genmakefile_uninstall genmedia_uninstall genscene_uninstall gengroup_uninstall gentables_uninstall libDPPGen_uninstall libplayprint_uninstall


# Targets for Magic Lantern Authoring Toolkit (ATK)

$(MLE_HOME)/ATK/linux/mleatk_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmleatk cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux; cmake -Hrehearsal -Bmleatk_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmleatk_stage_release: check_env $(MLE_HOME)/ATK/linux/mleatk_release/Makefile

libmleatk_release: check_env libmlutil_install_release libmlmath_install_release libDWP_install_release libmlert_rehearsal_install_release sets_rehearsal_install_release roles_rehearsal_install_release libmleatk_stage_release
	@echo ""
	@echo "***** Running Makefile target libmleatk_release *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux/mleatk_release; make;

libmleatk_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmleatk_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/ATK/linux/mleatk_release/Makefile; then cd $(MLE_HOME)/ATK/linux/mleatk_release; make clean; fi

libmleatk_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmleatk_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux; rm -rf mleatk_release;

libmleatk_install_release: libmleatk_release
	@echo ""
	@echo "***** Running Makefile target libmleatk_install_release *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux/mleatk_release; make install;

libmleatk_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmleatk_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/ATK/linux/mleatk_release/install_manifest.txt; then cd $(MLE_HOME)/ATK/linux/mleatk_release; make uninstall/fast; fi

$(MLE_HOME)/ATK/linux/mleatk_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmleatk cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux; cmake -Hrehearsal -Bmleatk_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmleatk_stage_debug: check_env $(MLE_HOME)/ATK/linux/mleatk_debug/Makefile

libmleatk_debug: check_env libmlutil_install_debug libmlmath_install_debug libDWP_install_debug libmlert_rehearsal_install_debug sets_rehearsal_install_debug roles_rehearsal_install_debug libmleatk_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmleatk_debug *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux/mleatk_debug; make;

libmleatk_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmleatk_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/ATK/linux/mleatk_debug/Makefile; then cd $(MLE_HOME)/ATK/linux/mleatk_debug; make clean; fi

libmleatk_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmleatk_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux; rm -rf mleatk_debug;

libmleatk_install_debug: libmleatk_debug
	@echo ""
	@echo "***** Running Makefile target libmleatk_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/ATK/linux/mleatk_debug; make install;

libmleatk_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmleatk_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/ATK/linux/mleatk_debug/install_manifest.txt; then cd $(MLE_HOME)/ATK/linux/mleatk_debug; make uninstall/fast; fi

libmleatk_stage: libmleatk_stage_release libmleatk_stage_debug
libmleatk: libmleatk_release libmleatk_debug
libmleatk_clean: libmleatk_clean_release libmleatk_clean_debug
libmleatk_clobber: libmleatk_clobber_release libmleatk_clobber_debug
libmleatk_install: libmleatk_install_debug libmleatk_install_release
libmleatk_uninstall: libmleatk_uninstall_release libmleatk_uninstall_debug

# Targets for Magic Lantern Loader library.

$(MLE_HOME)/Loaders/build/loaders_rehearsal_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; cmake -Hrehearsal -Bloaders_rehearsal_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)" -DWITH_LOG4CXX=ON;

libmlloaders_rehearsal_stage_release: check_env $(MLE_HOME)/Loaders/build/loaders_rehearsal_release/Makefile

libmlloaders_rehearsal_release: check_env libmleatk_install_release libmlloaders_rehearsal_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_release; make;

libmlloaders_rehearsal_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_rehearsal_release/Makefile; then cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_release; make clean; fi

libmlloaders_rehearsal_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; rm -rf loaders_rehearsal_release;

libmlloaders_rehearsal_install_release: libmlloaders_rehearsal_release
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_release; make install;

libmlloaders_rehearsal_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_rehearsal_release/install_manifest.txt; then cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_release; make uninstall/fast; fi

$(MLE_HOME)/Loaders/build/loaders_rehearsal_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; cmake -Hrehearsal -Bloaders_rehearsal_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)" -DWITH_LOG4CXX=ON;

libmlloaders_rehearsal_stage_debug: check_env $(MLE_HOME)/Loaders/build/loaders_rehearsal_debug/Makefile

libmlloaders_rehearsal_debug: check_env libmleatk_install_debug libmlloaders_rehearsal_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_debug; make;

libmlloaders_rehearsal_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_rehearsal_debug/Makefile; then cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_debug; make clean; fi

libmlloaders_rehearsal_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; rm -rf loaders_rehearsal_debug;

libmlloaders_rehearsal_install_debug: libmlloaders_rehearsal_debug
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_debug; make install;

libmlloaders_rehearsal_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_rehearsal_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_rehearsal_debug/install_manifest.txt; then cd $(MLE_HOME)/Loaders/build/loaders_rehearsal_debug; make uninstall/fast; fi

libmlloaders_rehearsal_stage: libmlloaders_rehearsal_stage_release libmlloaders_rehearsal_stage_debug
libmlloaders_rehearsal: libmlloaders_rehearsal_release libmlloaders_rehearsal_debug
libmlloaders_rehearsal_clean: libmlloaders_rehearsal_clean_release libmlloaders_rehearsal_clean_debug
libmlloaders_rehearsal_clobber: libmlloaders_rehearsal_clobber_release libmlloaders_rehearsal_clobber_debug
libmlloaders_rehearsal_install: libmlloaders_rehearsal_install_debug libmlloaders_rehearsal_install_release
libmlloaders_rehearsal_uninstall: libmlloaders_rehearsal_uninstall_release libmlloaders_rehearsal_uninstall_debug

$(MLE_HOME)/Loaders/build/loaders_runtime_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; cmake -Hruntime -Bloaders_runtime_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlloaders_runtime_stage_release: check_env $(MLE_HOME)/Loaders/build/loaders_runtime_release/Makefile

libmlloaders_runtime_release: check_env libplayprint_install_release libmlloaders_runtime_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_runtime_release; make;

libmlloaders_runtime_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_runtime_release/Makefile; then cd $(MLE_HOME)/Loaders/build/loaders_runtime_release; make clean; fi

libmlloaders_runtime_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; rm -rf loaders_runtime_release;

libmlloaders_runtime_install_release: libmlloaders_runtime_release
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_runtime_release; make install;

libmlloaders_runtime_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_runtime_release/install_manifest.txt; then cd $(MLE_HOME)/Loaders/build/loaders_runtime_release; make uninstall/fast; fi

$(MLE_HOME)/Loaders/build/loaders_runtime_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; cmake -Hruntime -Bloaders_runtime_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlloaders_runtime_stage_debug: check_env $(MLE_HOME)/Loaders/build/loaders_runtime_debug/Makefile

libmlloaders_runtime_debug: check_env libplayprint_install_debug libmlloaders_runtime_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_runtime_debug; make;

libmlloaders_runtime_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_runtime_debug/Makefile; then cd $(MLE_HOME)/Loaders/build/loaders_runtime_debug; make clean; fi

libmlloaders_runtime_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; rm -rf loaders_runtime_debug;

libmlloaders_runtime_install_debug: libmlloaders_runtime_debug
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_runtime_debug; make install;

libmlloaders_runtime_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_runtime_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_runtime_debug/install_manifest.txt; then cd $(MLE_HOME)/Loaders/build/loaders_runtime_debug; make uninstall/fast; fi

libmlloaders_runtime_stage: libmlloaders_runtime_stage_release libmlloaders_runtime_stage_debug
libmlloaders_runtime: libmlloaders_runtime_release libmlloaders_runtime_debug
libmlloaders_runtime_clean: libmlloaders_runtime_clean_release libmlloaders_runtime_clean_debug
libmlloaders_runtime_clobber: libmlloaders_runtime_clobber_release libmlloaders_runtime_clobber_debug
libmlloaders_runtime_install: libmlloaders_runtime_install_debug libmlloaders_runtime_install_release
libmlloaders_runtime_uninstall: libmlloaders_runtime_uninstall_release libmlloaders_runtime_uninstall_debug

$(MLE_HOME)/Loaders/build/loaders_inventor_release/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor cmake - Release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; cmake -Hinventor -Bloaders_inventor_release -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlloaders_inventor_stage_release: check_env $(MLE_HOME)/Loaders/build/loaders_inventor_release/Makefile

libmlloaders_inventor_release: check_env libmlloaders_inventor_stage_release
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_inventor_release; make;

libmlloaders_inventor_clean_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_clean_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_inventor_release/Makefile; then cd $(MLE_HOME)/Loaders/build/loaders_inventor_release; make clean; fi

libmlloaders_inventor_clobber_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_clobber_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; rm -rf loaders_inventor_release;

libmlloaders_inventor_install_release: libmlloaders_inventor_release
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_install_release *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_inventor_release; make install;

libmlloaders_inventor_uninstall_release: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_uninstall_release *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_inventor_release/install_manifest.txt; then cd $(MLE_HOME)/Loaders/build/loaders_inventor_release; make uninstall/fast; fi

$(MLE_HOME)/Loaders/build/loaders_inventor_debug/Makefile:
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor cmake - Debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; cmake -Hinventor -Bloaders_inventor_debug -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=$(MLE_ROOT) -DCMAKE_PREFIX_PATH="$(MLE_ROOT)";

libmlloaders_inventor_stage_debug: check_env $(MLE_HOME)/Loaders/build/loaders_inventor_debug/Makefile

libmlloaders_inventor_debug: check_env libmlloaders_inventor_stage_debug
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_inventor_debug; make;

libmlloaders_inventor_clean_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_clean_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_inventor_debug/Makefile; then cd $(MLE_HOME)/Loaders/build/loaders_inventor_debug; make clean; fi

libmlloaders_inventor_clobber_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_clobber_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build; rm -rf loaders_inventor_debug;

libmlloaders_inventor_install_debug: libmlloaders_inventor_debug
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_install_debug *****"
	@echo ""
	cd $(MLE_HOME)/Loaders/build/loaders_inventor_debug; make install;

libmlloaders_inventor_uninstall_debug: check_env
	@echo ""
	@echo "***** Running Makefile target libmlloaders_inventor_uninstall_debug *****"
	@echo ""
	if test -f $(MLE_HOME)/Loaders/build/loaders_inventor_debug/install_manifest.txt; then cd $(MLE_HOME)/Loaders/build/loaders_inventor_debug; make uninstall/fast; fi

libmlloaders_inventor_stage: libmlloaders_inventor_stage_release libmlloaders_inventor_stage_debug
libmlloaders_inventor: libmlloaders_inventor_release libmlloaders_inventor_debug
libmlloaders_inventor_clean: libmlloaders_inventor_clean_release libmlloaders_inventor_clean_debug
libmlloaders_inventor_clobber: libmlloaders_inventor_clobber_release libmlloaders_inventor_clobber_debug
libmlloaders_inventor_install: libmlloaders_inventor_install_debug libmlloaders_inventor_install_release
libmlloaders_inventor_uninstall: libmlloaders_inventor_uninstall_release libmlloaders_inventor_uninstall_debug

libmlloaders_stage: libmlloaders_rehearsal_stage libmlloaders_inventor_stage libmlloaders_runtime_stage
libmlloaders: libmlloaders_rehearsal_clean libmlloaders_rehearsal libmlloaders_inventor_clean libmlloaders_inventor libmlloaders_runtime_clean libmlloaders_runtime
libmlloaders_clean: libmlloaders_rehearsal_clean libmlloaders_inventor_clean libmlloaders_runtime_clean
libmlloaders_clobber: libmlloaders_rehearsal_clobber libmlloaders_inventor_clobber libmlloaders_runtime_clobber
libmlloaders_install: libmlloaders_rehearsal_clean libmlloaders_rehearsal_install libmlloaders_inventor_clean libmlloaders_inventor_install libmlloaders_runtime_clean libmlloaders_runtime_install
libmlloaders_uninstall: libmlloaders_rehearsal_uninstall libmlloaders_inventor_uninstall libmlloaders_runtime_uninstall

# Magic Lantern Studio
studio: sdk_rehearsal sdk_runtime libmleatk players

studio_clean: sdk_rehearsal_clean sdk_runtime_clean libmleatk_clean players_clean

studio_clobber: sdk_rehearsal_clobber sdk_runtime_clobber libmleatk_clobber players_clobber

studio_install: sdk_rehearsal_install sdk_runtime_install libmleatk_install players_install

studio_uninstall: players_uninstall libmleatk_uninstall sdk_runtime_components_uninstall sdk_rehearsal_components_uninstall core_uninstall

# Rehearsal components
rehearsal: libmlert_rehearsal props roles_rehearsal mediarefs_rehearsal sets_rehearsal stages_rehearsal actors_rehearsal

rehearsal_clean: libmlert_rehearsal_clean props_clean roles_rehearsal_clean mediarefs_rehearsal_clean sets_rehearsal_clean stages_rehearsal_clean actors_rehearsal_clean

rehearsal_clobber: libmlert_rehearsal_clobber props_clobber roles_rehearsal_clobber mediarefs_rehearsal_clobber sets_rehearsal_clobber stages_rehearsal_clobber actors_rehearsal_clobber

rehearsal_install: libmlert_rehearsal_install props_install roles_rehearsal_install mediarefs_rehearsal_install sets_rehearsal_install stages_rehearsal_install actors_rehearsal_install

rehearsal_uninstall: actors_rehearsal_uninstall stages_rehearsal_uninstall sets_rehearsal_uninstall mediarefs_rehearsal_uninstall roles_rehearsal_uninstall props_uninstall libmlert_rehearsal_uninstall

# Inventor DPP Runtime components

runtime: libmlert_runtime props packages roles_runtime mediarefs_runtime sets_runtime stages_runtime actors_runtime

runtime_clean: libmlert_runtime_clean props_clean packages_clean roles_runtime_clean mediarefs_runtime_clean sets_runtime_clean stages_runtime_clean actors_runtime_clean

runtime_clobber: libmlert_runtime_clobber props_clobber packages_clobber roles_runtime_clobber mediarefs_runtime_clobber sets_runtime_clobber stages_runtime_clobber actors_runtime_clobber

runtime_install: libmlert_runtime_install props_install packages_install roles_runtime_install mediarefs_runtime_install sets_runtime_install stages_runtime_install actors_runtime_install

runtime_uninstall: actors_runtime_uninstall stages_runtime_uninstall sets_runtime_uninstall mediarefs_runtime_uninstall roles_runtime_uninstall props_uninstall packages_uninstall libmlert_runtime_uninstall

# Inventor DWP Runtime components

inventor: libmlert_inventor props roles_inventor mediarefs_inventor sets_inventor stages_inventor actors_inventor libmlloaders_inventor

inventor_clean: libmlert_inventor_clean props_clean roles_inventor_clean mediarefs_inventor_clean sets_inventor_clean stages_inventor_clean actors_inventor_clean libmlloaders_inventor_clean

inventor_clobber: libmlert_inventor_clobber props_clobber roles_inventor_clobber mediarefs_inventor_clobber sets_inventor_clobber stages_inventor_clobber actors_inventor_clobber libmlloaders_inventor_clobber

inventor_install: libmlert_inventor_install props_install roles_inventor_install mediarefs_inventor_install sets_inventor_install stages_inventor_install actors_inventor_install libmlloaders_inventor_install

inventor_uninstall: libmlloaders_inventor_uninstall actors_inventor_uninstall stages_inventor_uninstall sets_inventor_uninstall mediarefs_inventor_uninstall roles_inventor_uninstall props_uninstall libmlert_inventor_uninstall

.PHONY: check_MLE_HOME check_MLE_ROOT check_MLE_WORKPRINTS

# Make sure environment variables are set.
check_MLE_HOME:
	@if test "$(MLE_HOME)" = "" ; then \
	echo "***** MLE_HOME environment variable not set."; \
	exit 1; \
	fi

check_MLE_ROOT:
	@if test "$(MLE_ROOT)" = "" ; then \
	echo "***** MLE_ROOT environment variable not set."; \
	exit 1; \
	fi

check_MLE_WORKPRINTS:
	@if test "$(MLE_WORKPRINTS)" = "" ; then \
	echo "***** MLE_WORKPRINTS environment variable not set."; \
	exit 1; \
	fi

check_env: check_MLE_HOME check_MLE_ROOT check_MLE_WORKPRINTS
	@echo "Using Magic Lantern environment:"; \
	echo "    MLE_HOME= $(MLE_HOME)"; \
	echo "    MLE_ROOT= $(MLE_ROOT)"; \
	echo "    MLE_WORKPRINTS= $(MLE_WORKPRINTS)"; \
	echo "    JAVA_HOME= $(JAVA_HOME)"; \
	echo "    PATH= $(PATH)"; \
	echo "";
