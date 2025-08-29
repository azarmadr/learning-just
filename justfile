optBuild := "default"

build model:
    @echo Build optBuild={{optBuild}} model={{model}}

test a b: (build shell('echo "$1"3', a))
    @echo {{a}}/{{b}}

multiple-args *a:
    @echo {{a}}

a: && b
    @echo a
b:
    @echo b



pre := 'Prefix'
cmd := 'echo cmd: ' + pre
i := 'st'

i:
    @{{cmd}} i {{i}}


bench-build a opt1 opt2:
  @just optBuild="{{opt1}}" build {{a}}
  @just optBuild="{{opt2}}" build {{a}}

nu-test:
  #!nu.exe
  def f [] {false}
  if not (f) {print 3}
  f


perl-test:
  perl perl/test.pl
