cargo build --release                       # about a minute on 6 cores
export PATH=$PWD/target/release:$PATH
cc -O2 -o demo crates/fd-cli/tests/project_fixture.c    # a small program to try it on

fast-decomp functions demo --name list      # address, size, instructions, name, flags
fast-decomp decompile demo --function list_sum           # one function, C, to standard output
fast-decomp export demo --out demo-decomp   # every function in its own file, plus index files
fast-decomp project init demo               # demo.fdproj/, with an AGENTS.md for this binary
fast-decomp annotate demo types --decl "struct node { int32_t key; int32_t flags; struct node *next; };"
fast-decomp annotate demo func 0x12c0 --name sum_keys --sig "int32_t sum_keys(struct node *list)"
fast-decomp decompile demo --function sum_keys           # the names and the type, everywhere
echo '{"id":1,"op":"callers","function":"sum_keys"}' | fast-decomp serve demo
