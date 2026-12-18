# Pure-Janet JetBrains-style language intelligence for javascript.

(def- javascript-keywords ["async" "await" "break" "case" "catch" "class" "const" "continue" "debugger" "default" "delete" "do" "else" "export" "extends" "false" "finally" "for" "from" "function" "if" "import" "in" "instanceof" "let" "new" "null" "of" "return" "static" "super" "switch" "this" "throw" "true" "try" "typeof" "undefined" "var" "void" "while" "with" "yield"])
(def- javascript-stdlib ["console.log" "console.error" "Promise.all" "Object.keys" "Object.entries" "Array.isArray" "JSON.parse" "JSON.stringify" "fetch" "setTimeout" "Map" "Set"])
(def- javascript-symbol-rules [["function " "function"] ["async function " "function"] ["export function " "function"] ["export async function " "function"] ["class " "class"] ["export class " "class"] ["const " "constant"] ["export const " "constant"]])
(def- javascript-import-prefixes ["import " "require("])

(lang-intel/define "javascript"
  {:keywords javascript-keywords
    :completions (janet-intel/context-completions "javascript" javascript-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "javascript" buf path text javascript-symbol-rules javascript-import-prefixes))
    :hover (janet-intel/hover-with-ast "javascript")
    :inspections [(janet-intel/todo-inspection "javascript")
                  (janet-intel/trailing-ws-inspection "javascript")]
    :intentions [(janet-intel/flip-eq-intention "javascript")
                 (janet-intel/doc-comment-intention "javascript" "//")]})
