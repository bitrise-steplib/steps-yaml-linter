#!/bin/env bash
set -ex

THIS_SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

if [ "${mode}" != "lint" ] && [ "${mode}" != "format" ] ; then
	echo "mode should be either 'lint' or 'format'"
	exit 1
fi

if ! command -v yamlfmt &> /dev/null ; then
	go install github.com/google/yamlfmt/cmd/yamlfmt@latest
fi

yamlfmt_args=()
if [ "${mode}" == "lint" ] ; then
	yamlfmt_args+=(-lint)
fi
yamlfmt_args+=(-conf "${THIS_SCRIPT_DIR}/.yamlfmt" "${workdir}/step.yml")

yamlfmt "${yamlfmt_args[@]}"
