fn main() -> Unit {
  let x = 1 @@@ 2
//        ^ font-lock-warning-face
//          ^^^ font-lock-warning-face
  let y = "abc
//        ^^^^ font-lock-warning-face
}
