#!bin/bash

mkdir my_project
cd my_project
mkdir src docs tests build

cd src
mkdir images scripts data
cd -

cd docs
mkdir images scripts data
cd -

cd tests
mkdir images scripts data
cd -

cd build
mkdir images scripts data
cd -

for d in . \
         src docs tests build \
         {src,docs,tests,build}/{images,scripts,data}; do
    if [ "$d" = "." ]; then
        echo "Создана директория: my_project"
    else
        echo "Создана директория: my_project/$d"
    fi
done

touch README.md
