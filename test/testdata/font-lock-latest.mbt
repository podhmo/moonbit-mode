// =============================================================================
// font-lock-latest.mbt -- current MoonBit syntax additions
// =============================================================================

// extenum / enumview / extend / aliases
// <- font-lock-comment-face

pub extenum Expr[T] {
//  ^^^^^^^ font-lock-keyword-face
//          ^^^^ font-lock-type-face
  Int(T)
//^^^ font-lock-type-face
  Add(Expr[T], Expr[T])
//^^^ font-lock-type-face
}

extenum Expr[T] += {
// <- font-lock-keyword-face
//      ^^^^ font-lock-type-face
  Mul(Expr[T], Expr[T])
}

enumview ExprView {
// <- font-lock-keyword-face
//       ^^^^^^^^ font-lock-type-face
  ViewInt
} for Expr with view(expr) {
//^^^ font-lock-keyword-face
//         ^^^^ font-lock-keyword-face
//              ^^^^ font-lock-function-name-face
  ViewInt
}

extend Reader with Compare::{compare}
// <- font-lock-keyword-face
//            ^^^^ font-lock-keyword-face
//                           ^^^^^^^ font-lock-function-name-face

fnalias display = show
// <- font-lock-keyword-face
//      ^^^^^^^ font-lock-function-name-face

declare type Declared
// <- font-lock-keyword-face
//      ^^^^ font-lock-keyword-face
//           ^^^^^^^^ font-lock-type-face

pub struct Command {
  fn new(String) -> Command
//   ^^^ font-lock-function-name-face
}

// control-flow and proof keywords
// <- font-lock-comment-face

fn latest_control_demo() -> Unit {
  var x = 0
//^^^ font-lock-keyword-face
//    ^ font-lock-variable-name-face
  guard! x >= 0 else { return }
//^^^^^^ font-lock-keyword-face
//              ^^^^ font-lock-keyword-face
//                     ^^^^^^ font-lock-keyword-face
  defer cleanup()
//^^^^^ font-lock-keyword-face
  errdefer cleanup()
//^^^^^^^^ font-lock-keyword-face
  proof_assert x >= 0
//^^^^^^^^^^^^ font-lock-keyword-face
  proof_let y = x
//^^^^^^^^^ font-lock-keyword-face
//          ^ font-lock-variable-name-face
}

// lexmatch / lexscan
// <- font-lock-comment-face

fn latest_lex_demo(s : String) -> Unit {
  lexmatch s using longest {
//^^^^^^^^ font-lock-keyword-face
//           ^^^^^ font-lock-keyword-face
//                 ^^^^^^^ font-lock-keyword-face
    "a" => ()
    _ => ()
  }
  if s lexmatch? ("a" as matched) {
//^^ font-lock-keyword-face
//     ^^^^^^^^^ font-lock-keyword-face
//                    ^^ font-lock-keyword-face
    ()
  }
  lexscan s with longest {
//^^^^^^^ font-lock-keyword-face
//          ^^^^ font-lock-keyword-face
//               ^^^^^^^ font-lock-keyword-face
    re"[0-9]+" => ()
//  ^^^^^^^^^^ font-lock-string-face
    token => token
//  ^^^^^ font-lock-variable-name-face
    _ => ()
  }
}

// quantifiers, labels, and where clauses
// <- font-lock-comment-face

fn quantifier_demo(n : Int) -> Int where {
//                                 ^^^^^ font-lock-keyword-face
  proof_ensure: result => ∃ i : Int, i <= result,
//^^^^^^^^^^^^ font-lock-constant-face
//                        ^ font-lock-keyword-face
//                          ^ font-lock-variable-name-face
} {
  proof_assert ∀ i : Int, i <= n
//^^^^^^^^^^^^ font-lock-keyword-face
//             ^ font-lock-keyword-face
//               ^ font-lock-variable-name-face
  n
}

fn labelled_block_demo() -> Unit {
  outer~: {
//^^^^^^ font-lock-constant-face
    break outer~
//  ^^^^^ font-lock-keyword-face
//        ^^^^^^ font-lock-constant-face
  }
}

// exception and cancellation effects
// <- font-lock-comment-face

fn latest_try_demo() -> Unit {
  let a = try! x |> f
//        ^^^^ font-lock-keyword-face
  let b = try? x + y
//        ^^^^ font-lock-keyword-face
  ignore(a)
  ignore(b)
}

async fn latest_nocancel_demo() -> Unit nocancel {
// <- font-lock-keyword-face
//                                      ^^^^^^^^ font-lock-keyword-face
  cleanup()
}

// literals and multiline strings
// <- font-lock-comment-face

fn latest_literal_demo() -> Unit {
  let byte = b'a'
//           ^^^^ font-lock-string-face
  let byte_escape = b'\xff'
//                  ^^ font-lock-string-face
//                    ^^^^ font-lock-escape-face
  let multiline = #|first
//                ^^^^^^^ font-lock-string-face
  let multiline2 = #|second
//                 ^^^^^^^^ font-lock-string-face
  let interpolated = $|hello \{multiline}
//                   ^^^^^^^^^^^^^^^^^^^^ font-lock-string-face
  ignore(byte)
  ignore(byte_escape)
  ignore(interpolated)
}

// operators
// <- font-lock-comment-face

fn latest_operator_demo() -> Unit {
  let values = [|1, 2|]
//             ^^ font-lock-bracket-face
//                   ^^ font-lock-bracket-face
  let matched = "abc" =~ re"abc"
//                    ^^ font-lock-operator-face
  proof_assert true → true
//                  ^ font-lock-operator-face
  let reverse = 10 >.. 0
//                 ^^^ font-lock-operator-face
  let reverse_inclusive = 10 >=.. 0
//                           ^^^^ font-lock-operator-face
  let piped = ignore <| 3
//                   ^^ font-lock-operator-face
  ignore(values)
  ignore(matched)
  ignore(reverse)
  ignore(reverse_inclusive)
  ignore(piped)
}
