# SPDX-License-Identifier: Apache-2.0

# If documentation fails because Zephyr Getting Started Python dependencies are
# missing, create and activate a virtual environment, then install them:
#
# python3 -m venv ~/ecfw-docs-venv
# source ~/ecfw-docs-venv/bin/activate
# python -m pip install --upgrade pip
# python -m pip install west
# export ZEPHYR_BASE="$HOME/sandbox/ecfwwork/zephyr_fork"  # adjust to your checkout
# python -m pip install -r "$ZEPHYR_BASE/scripts/requirements.txt"
# python -m pip install -r "$ZEPHYR_BASE/doc/requirements.txt"
#
# Activate the same environment before running the build command below.
# To build documentation
# ./build_doc.sh

export CI_PROJECT_DIR=${PWD}
export CI_EC_SCRIPTS=.ci-functions
export DOCUMENTATION_FOLDER=docs

# Build documentation
rm -rf ${CI_PROJECT_DIR}/html
sphinx-build -b html doc html
rm -rf ${CI_PROJECT_DIR}/html/_sources/
rm -rf ${CI_PROJECT_DIR}/html/.doctrees/
cp -r ${CI_PROJECT_DIR}/html/* ${CI_PROJECT_DIR}/docs/
cp ${CI_PROJECT_DIR}/doc/.nojekyll ${CI_PROJECT_DIR}/docs
rm -rf ${CI_PROJECT_DIR}/html

unset CI_PROJECT_DIR
unset CI_EC_SCRIPTS
unset DOCUMENTATION_FOLDER
