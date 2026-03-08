#set page(
  footer: align(center)[
    #context counter(page).display()
  ]
)

#set text(font: "New Computer Modern", size: 11pt)
#set par(justify: true)

#align(center)[
  #text(size: 18pt, weight: "bold")[Design and Analysis of Algorithms]
]

#v(1em)

#align(center)[
  #rect(
    width: 70%,
    stroke: 1pt,
    inset: 10pt,
    [
      #align(center)[
        #text(size: 12pt, weight: "bold")[Total Questions: 200]\
        #text(size: 12pt, weight: "bold")[For Mid Term Examination]\
      ]
    ]
  )
]

#v(1em)

#let question_counter = counter("question")

#let question(body) = {
  question_counter.step()
  block(
    inset: (top: 1.5em),
    breakable: false,
    context [
      #text(weight: "bold")[#question_counter.display(). ] #body
    ]
  )
}

#let choices(..items) = {
  let choices = items.pos()
  for choice in choices {
    block(
      inset: (left: 3.7em, top: 0.25em),
      choice
    )
  }
}

#let choice(body) = [
  $square.stroked$ #body
]

#let checkans(body) = [
  $checkmark$ #text(fill: blue, weight: "bold")[#body]
]

#let explanation(body) = {
  block(
    inset: (left: 2em, top: 0.3em),
    text(style: "italic", fill: rgb("#444444"), size: 10pt)[Explanation: #body]
  )
}


#let code_block(
  code_text,
  alignment: left,  // Options: left, center, right
  width: 50%,       // Width of code block (e.g., 80%, 100%, 95%)
  background: rgb("#f5f5f5"),
  border_color: rgb("#cccccc"),
  radius: 14pt,
  inset_padding: 10pt,
  font_size: 9pt,
) = {
  align(alignment)[
    #block(
      width: width,
      fill: background,
      stroke: border_color + 1.5pt,
      radius: radius,
      inset: inset_padding,
      breakable: false,
      [
        #set text(size: font_size, font: "Courier New")
        #code_text
      ]
    )
  ]
}

// ========================================
// TOPIC 1: INTRODUCTION (15 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 1: Introduction to Algorithms]

#question[
  What is the primary difference between an algorithm and a program?
  #choices(
    choice[An algorithm is written in a programming language, a program is not],
    checkans[An algorithm is a step-by-step procedure independent of implementation, while a program is the implementation in a specific language],
    choice[A program is more efficient than an algorithm],
    choice[An algorithm cannot be executed, but a program can]
  )
  #explanation[An algorithm is a language-independent logical solution, while a program is its concrete implementation in a specific programming language.]
]

#question[
  Which of the following is NOT a characteristic of a good algorithm?
  #choices(
    choice[Finiteness],
    choice[Definiteness],
    checkans[Ambiguity],
    choice[Effectiveness]
  )
  #explanation[Algorithms must be definite and unambiguous. Ambiguity contradicts the definiteness property required for algorithms.]
]

#question[
  What is the correct order of algorithm design steps?
  #choices(
    choice[Implementation → Analysis → Design → Problem Understanding],
    checkans[Problem Understanding → Design → Analysis → Implementation],
    choice[Design → Implementation → Problem Understanding → Analysis],
    choice[Analysis → Design → Implementation → Problem Understanding]
  )
  #explanation[The systematic approach starts with understanding the problem, then designing a solution, analyzing it for correctness and efficiency, and finally implementing it.]
]

#question[
  Which feature ensures that an algorithm terminates after a finite number of steps?
  #choices(
    choice[Definiteness],
    choice[Input],
    checkans[Finiteness],
    choice[Output]
  )
  #explanation[Finiteness is the property that guarantees an algorithm will terminate after a finite number of steps, not run indefinitely.]
]

#question[
  Why is algorithm analysis important before implementation?
  #choices(
    choice[It makes the code look professional],
    checkans[It helps predict performance and resource usage before actual coding],
    choice[It is required by programming languages],
    choice[It eliminates all bugs in the program]
  )
  #explanation[Analysis helps us understand time and space requirements, allowing us to choose the best algorithm before investing time in implementation.]
]

#question[
  An algorithm must have:
  #choices(
    choice[At least one input],
    choice[No inputs],
    checkans[Zero or more inputs and at least one output],
    choice[Multiple outputs]
  )
  #explanation[By definition, an algorithm can have zero or more inputs but must produce at least one output to be useful.]
]

#question[
  Which statement about algorithms is TRUE?
  #choices(
    choice[Algorithms are always implemented in C++],
    checkans[An algorithm can be expressed in natural language, pseudocode, or flowcharts],
    choice[Algorithms must use specific data structures],
    choice[Programs are platform-independent while algorithms are not]
  )
  #explanation[Algorithms are abstract and can be represented in various forms including natural language, pseudocode, flowcharts, or any programming language.]
]

#question[
  The effectiveness property of an algorithm means:
  #choices(
    choice[The algorithm runs in minimum time],
    checkans[Each step must be basic enough to be executed in a finite amount of time],
    choice[The algorithm uses minimum space],
    choice[The algorithm produces correct output]
  )
  #explanation[Effectiveness means every operation in the algorithm must be sufficiently basic that it can be performed exactly and in finite time.]
]

#question[
  What does definiteness in an algorithm refer to?
  #choices(
    choice[The algorithm must terminate],
    checkans[Each step must be precisely defined and unambiguous],
    choice[The algorithm must produce output],
    choice[The algorithm must be fast]
  )
  #explanation[Definiteness ensures that each step of the algorithm is rigorously and unambiguously specified, leaving no room for interpretation.]
]

#question[
  Which of the following best describes the relationship between algorithm and program?
  #choices(
    choice[They are the same thing],
    choice[A program is more abstract than an algorithm],
    checkans[An algorithm is a high-level description; a program is its concrete implementation],
    choice[Algorithms are only for mathematical problems]
  )
  #explanation[An algorithm is the conceptual solution strategy, while a program is the practical implementation of that strategy in code.]
]

#question[
  In algorithm design, what comes after problem analysis?
  #choices(
    choice[Coding],
    choice[Testing],
    checkans[Designing the solution approach],
    choice[Optimization]
  )
  #explanation[After understanding the problem through analysis, the next step is to design a solution strategy before moving to implementation.]
]

#question[
  Which is NOT a valid way to represent an algorithm?
  #choices(
    choice[Pseudocode],
    choice[Flowchart],
    choice[Natural language],
    checkans[Compiled binary code]
  )
  #explanation[Compiled binary code is a machine-level program representation, not an algorithm representation which should be human-readable and platform-independent.]
]

#question[
  The input property of an algorithm specifies that:
  #choices(
    checkans[An algorithm has zero or more inputs taken from a specified set],
    choice[An algorithm must have at least two inputs],
    choice[Inputs are optional and not necessary],
    choice[Inputs must be integers only]
  )
  #explanation[Inputs are values from a specified set that are given to the algorithm before execution; an algorithm may have zero inputs (e.g., random number generator).]
]

#question[
  What is the primary goal of algorithm analysis?
  #choices(
    choice[To write the code faster],
    choice[To reduce the number of lines in code],
    checkans[To determine the computational complexity and efficiency],
    choice[To make the algorithm look complex]
  )
  #explanation[Algorithm analysis focuses on understanding resource requirements (time and space) as a function of input size to compare and select efficient algorithms.]
]

#question[
  Which statement is FALSE about algorithms?
  #choices(
    choice[Algorithms can be analyzed mathematically],
    choice[Algorithms are language-independent],
    checkans[Algorithms depend on the hardware they run on],
    choice[Algorithms can solve a class of problems]
  )
  #explanation[Algorithms are abstract, hardware-independent solutions. Hardware affects program execution speed but not the algorithm's logical steps.]
]

// ========================================
// TOPIC 2: ALGORITHM COMPLEXITY (30 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 2: Algorithm Complexity Analysis]

#question[
  What does time complexity measure?
  #choices(
    choice[The actual time in seconds],
    choice[The number of lines in code],
    checkans[The number of basic operations as a function of input size],
    choice[The compilation time]
  )
  #explanation[Time complexity measures how the number of basic operations grows with input size, independent of actual execution time on specific hardware.]
]

#question[
  Space complexity includes:
  #choices(
    choice[Only the space for input],
    choice[Only the space for variables],
    checkans[Both fixed space and variable space requirements],
    choice[Only the output space]
  )
  #explanation[Space complexity accounts for all memory used: fixed space (constants, code) and variable space (data structures, recursion stack).]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
    for(int i = 0; i < n; i++) {
        printf("%d", i);
    }
```
  )
  #choices(
    choice[$O(1)$],
    checkans[$O(n)$],
    choice[$O(n^2)$],
    choice[$O(log n)$]
  )
  #explanation[The loop executes exactly n times, with constant work per iteration, resulting in linear O(n) time complexity.]
]

#question[
  What is the time complexity of the following nested loop?
  #code_block(
```cpp
      for(int i = 0; i < n; i++) {
          for(int j = 0; j < n; j++) {
              printf("%d", i+j);
          }
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    checkans[$O(n^2)$],
    choice[$O(2n)$],
    choice[$O(n log n)$]
  )
  #explanation[The outer loop runs n times, and for each iteration, the inner loop runs n times, giving n × n = $n^2$ total iterations.]
]

#question[
  In the best case, linear search has a time complexity of:
  #choices(
    checkans[$O(1)$],
    choice[$O(n)$],
    choice[$O(log n)$],
    choice[$O(n^2)$]
  )
  #explanation[Best case occurs when the target element is found at the first position, requiring only one comparison.]
]

#question[
  In the worst case, linear search has a time complexity of:
  #choices(
    choice[$O(1)$],
    checkans[$O(n)$],
    choice[$O(log n)$],
    choice[$O(n^2)$]
  )
  #explanation[Worst case occurs when the element is at the last position or not present, requiring n comparisons through the entire array.]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
      for(int i = 0; i < n; i++) {
          for(int j = 0; j < i; j++) {
              printf("%d", i*j);
          }
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    checkans[$O(n^2)$],
    choice[$O(n log n)$],
    choice[$O(n^3)$]
  )
  #explanation[Total iterations = 0+1+2+...+(n-1) = n(n-1)/2, which simplifies to $O(n^2)$.]
]

#question[
  The average case complexity is:
  #choices(
    choice[Always equal to worst case],
    choice[Always equal to best case],
    checkans[The expected complexity over all possible inputs],
    choice[Always equal to $O(n)$]
  )
  #explanation[Average case is computed by considering all possible inputs and their probabilities, giving the expected performance.]
]

#question[
  What is the time complexity of binary search in the worst case?
  #choices(
    choice[$O(1)$],
    choice[$O(n)$],
    checkans[$O(log n)$],
    choice[$O(n^2)$]
  )
  #explanation[Binary search halves the search space each time, requiring at most $log_2 n$ comparisons to find or determine absence of an element.]
]

#question[
  What is the time complexity of the following loop?
  #code_block(
```cpp
      for(int i = 1; i < n; i = i * 2) {
          printf("%d", i);
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    checkans[$O(log n)$],
    choice[$O(n^2)$],
    choice[$O(2^n)$]
  )
  #explanation[The loop variable doubles each iteration (1, 2, 4, 8, ...), taking $log_2 n$ iterations to reach n.]
]

#question[
  Auxiliary space complexity refers to:
  #choices(
    choice[Total space used by the algorithm],
    choice[Space used by input],
    checkans[Extra space used by the algorithm excluding input space],
    choice[Space used by output]
  )
  #explanation[Auxiliary space is the temporary or extra space used by an algorithm, not counting the space needed to store the input itself.]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
      for(int i = 0; i < n; i++) {
          for(int j = 0; j < m; j++) {
              printf("%d", i+j);
          }
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    choice[$O(m)$],
    checkans[$O(n times m)$],
    choice[$O(n + m)$]
  )
  #explanation[Outer loop runs n times, inner loop runs m times for each outer iteration, giving n × m total operations.]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
      int sum = 0;
      for(int i = 0; i < n; i++) {
        for(int j = 0; j < n; j++) {
            for(int k = 0; k < n; k++) {
                sum++;
            }
        }
      }
  ```
  )
  #choices(
    choice[$O(n^2)$],
    checkans[$O(n^3)$],
    choice[$O(3n)$],
    choice[$O(n)$]
  )
  #explanation[Three nested loops each running n times results in n × n × n = $n^3$ operations.]
]

#question[
  The best case time complexity occurs when:
  #choices(
    choice[The algorithm takes maximum time],
    checkans[The algorithm takes minimum time for any input of size n],
    choice[The algorithm takes average time],
    choice[The input is random]
  )
  #explanation[Best case represents the scenario where the algorithm performs optimally, requiring the minimum number of operations for a given input size.]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
      for(int i = n; i > 0; i = i/2) {
        printf("%d", i);
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    checkans[$O(log n)$],
    choice[$O(n^2)$],
    choice[$O(sqrt(n))$]
  )
  #explanation[The loop variable is halved each iteration (n, n/2, n/4, ..., 1), taking $log_2 n$ iterations.]
]

#question[
  Which complexity represents the tightest bound for analyzing worst case?
  #choices(
    choice[Best case],
    choice[Average case],
    checkans[Worst case],
    choice[Amortized case]
  )
  #explanation[Worst case provides an upper bound guarantee - the algorithm will never perform worse than this, making it crucial for reliability.]
]

#question[
  What is the time complexity of accessing an array element arr\[i\]?
  #choices(
    checkans[$O(1)$],
    choice[$O(n)$],
    choice[$O(log n)$],
    choice[$O(i)$]
  )
  #explanation[Array elements are accessed directly using index calculation (base address + i × element size), which is a constant-time operation.]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
      for(int i = 0; i < n; i++) {
        printf("%d", i);
      }

      for(int j = 0; j < n; j++) {
        printf("%d", j);
      }
  ```
  )
  #choices(
    choice[$O(2n)$],
    checkans[$O(n)$],
    choice[$O(n^2)$],
    choice[$O(log n)$]
  )
  #explanation[Two sequential loops each of O(n) give O(n) + O(n) = O(2n) = O(n), as constants are dropped in Big-O notation.]
]

#question[
  The worst case time complexity is important because:
  #choices(
    choice[It is easy to calculate],
    checkans[It gives an upper bound guarantee on execution time],
    choice[It is always achievable],
    choice[It represents the average performance]
  )
  #explanation[Worst case provides a performance guarantee - we know the algorithm will never exceed this time, which is critical for real-time systems.]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
      int i = 1;
      while(i < n) {
          i = i * 3;
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    checkans[$O(log_3 n)$ or $O(log n)$],
    choice[$O(3^n)$],
    choice[$O(n^3)$]
  )
  #explanation[The variable triples each iteration (1, 3, 9, 27, ...), taking $log_3 n$ iterations, which is $O(log n)$ as base is constant.]
]

#question[
  Space complexity of an algorithm with n recursive calls (each call using constant space) is:
  #choices(
    choice[$O(1)$],
    checkans[$O(n)$],
    choice[$O(log n)$],
    choice[$O(n^2)$]
  )
  #explanation[Each recursive call adds a frame to the call stack; with n calls and constant space per call, total space is O(n).]
]

#question[
  What is the time complexity of the following code?
  #code_block(
```cpp
      for(int i = 0; i < n; i++) {
          for(int j = i; j < n; j++) {
              printf("%d", i+j);
          }
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    checkans[$O(n^2)$],
    choice[$O(n log n)$],
    choice[$O(2^n)$]
  )
  #explanation[Total iterations = n + (n-1) + (n-2) + ... + 1 = n(n+1)/2, which simplifies to $O(n^2)$.]
]

#question[
  Analyzing loops: What is the time complexity?
  #code_block(
```cpp
      for(int i = 1; i <= n; i++) {
          for(int j = 1; j <= i*i; j++) {
              printf("*");
          }
      }
  ```
  )
  #choices(
    choice[$O(n^2)$],
    choice[$O(n^3)$],
    checkans[$O(n^3)$],
    choice[$O(n^4)$]
  )
  #explanation[Inner loop iterations: $1^2 + 2^2 + ... + n^2 = n(n+1)(2n+1)/6 approx n^3/3$, giving $O(n^3)$.]
]

#question[
  What is the time complexity of the following?
  #code_block(
```cpp
      for(int i = 0; i < n; i++) {
          for(int j = 0; j < i; j++) {
              for(int k = 0; k < j; k++) {
                  printf("%d", k);
              }
          }
      }
  ```
  )
  #choices(
    choice[$O(n^2)$],
    checkans[$O(n^3)$],
    choice[$O(n)$],
    choice[$O(n^4)$]
  )
  #explanation[Summing nested iterations gives approximately $n^3/6$, which is $O(n^3)$.]
]

#question[
  In complexity analysis, we typically focus on:
  #choices(
    choice[Exact number of operations],
    choice[Constants and lower order terms],
    checkans[Growth rate as input size increases],
    choice[Hardware specifications]
  )
  #explanation[Asymptotic analysis focuses on how runtime grows with input size, ignoring constants and lower-order terms which become insignificant for large n.]
]

#question[
  What is the time complexity of this code?
  #code_block(
```cpp
      for(int i = n/2; i < n; i++) {
          for(int j = 1; j < n; j = j*2) {
              printf("%d", i+j);
          }
      }
  ```
  )
  #choices(
    choice[$O(n^2)$],
    checkans[$O(n log n)$],
    choice[$O(log n)$],
    choice[$O(n)$]
  )
  #explanation[Outer loop runs n/2 times (which is O(n)), inner loop runs $log n$ times, giving O(n) × O(log n) = O(n log n).]
]

#question[
  The time complexity of insertion at the beginning of an array of size n is:
  #choices(
    choice[$O(1)$],
    checkans[$O(n)$],
    choice[$O(log n)$],
    choice[$O(n^2)$]
  )
  #explanation[Inserting at the beginning requires shifting all n existing elements one position right, taking O(n) time.]
]

#question[
  What is the space complexity of the following algorithm?
  #code_block(
```cpp
      int arr[100];
      for(int i = 0; i < n; i++) {
          arr[i % 100] = i;
      }
  ```
  )
  #choices(
    checkans[$O(1)$],
    choice[$O(n)$],
    choice[$O(100)$],
    choice[$O(n + 100)$]
  )
  #explanation[The array size is constant (100) regardless of n, so space complexity is O(1) - constant space.]
]

#question[
  What is the time complexity of this nested loop?
  #code_block(
```cpp
      for(int i = 1; i <= n; i++) {
          for(int j = 1; j <= n; j = j + i) {
              printf("%d", j);
          }
      }
  ```
  )
  #choices(
    choice[$O(n)$],
    checkans[$O(n log n)$],
    choice[$O(n^2)$],
    choice[$O(log n)$]
  )
  #explanation[For each i, inner loop runs n/i times. Total = n/1 + n/2 + ... + n/n = n(1 + 1/2 + ... + 1/n) ≈ n log n.]
]

#question[
  When analyzing average case complexity, we consider:
  #choices(
    choice[Only the best input],
    choice[Only the worst input],
    checkans[All possible inputs with their probabilities],
    choice[Random inputs only]
  )
  #explanation[Average case is calculated by taking the weighted average over all possible inputs, where weights are the probability of each input occurring.]
]

// ========================================
// TOPIC 3: ASYMPTOTIC NOTATIONS (25 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 3: Asymptotic Notations]

#question[
  Big-O notation represents:
  #choices(
    choice[Exact complexity],
    choice[Lower bound],
    checkans[Upper bound],
    choice[Average bound]
  )
  #explanation[Big-O provides an asymptotic upper bound - the function will not grow faster than this bound for sufficiently large inputs.]
]

#question[
  Big-Omega ($Omega$) notation represents:
  #choices(
    choice[Upper bound],
    checkans[Lower bound],
    choice[Exact bound],
    choice[Average case]
  )
  #explanation[Big-Omega provides a lower bound - the function will grow at least as fast as this bound for sufficiently large inputs.]
]

#question[
  Big-Theta ($Theta$) notation represents:
  #choices(
    choice[Only upper bound],
    choice[Only lower bound],
    checkans[Tight bound (both upper and lower)],
    choice[Best case]
  )
  #explanation[Big-Theta provides a tight bound, meaning the function grows exactly at this rate - it's both O and Ω of the same function.]
]

#question[
  If $f(n) = 3n^2 + 2n + 1$, then $f(n)$ is:
  #choices(
    choice[$O(n)$],
    checkans[$O(n^2)$],
    choice[$O(log n)$],
    choice[$O(2^n)$]
  )
  #explanation[The highest degree term $n^2$ dominates for large n, so the function is O($n^2$). Lower terms become insignificant.]
]

#question[
  Which of the following is the tightest upper bound for $f(n) = 5n^2 + 3n$?
  #choices(
    choice[$O(n^3)$],
    checkans[$O(n^2)$],
    choice[$O(n)$],
    choice[$O(n log n)$]
  )
  #explanation[While O($n^3$) is technically correct, O($n^2$) is the tightest (smallest) upper bound that still holds true.]
]

#question[
  If $f(n) = O(g(n))$ and $g(n) = O(h(n))$, then:
  #choices(
    choice[$f(n) = O(g(n) + h(n))$],
    checkans[$f(n) = O(h(n))$],
    choice[$h(n) = O(f(n))$],
    choice[No relation can be established]
  )
  #explanation[Big-O notation is transitive - if f is bounded by g and g is bounded by h, then f is bounded by h.]
]

#question[
  Which growth rate is fastest?
  #choices(
    choice[$O(n^2)$],
    choice[$O(n log n)$],
    checkans[$O(2^n)$],
    choice[$O(n^3)$]
  )
  #explanation[Exponential functions like $2^n$ grow much faster than any polynomial. For n=20: $n^3$=8000 but $2^n$≈1 million.]
]

#question[
  Arrange in increasing order of growth: $O(n)$, $O(log n)$, $O(n^2)$, $O(1)$
  #choices(
    choice[$O(n)$, $O(log n)$, $O(n^2)$, $O(1)$],
    checkans[$O(1)$, $O(log n)$, $O(n)$, $O(n^2)$],
    choice[$O(log n)$, $O(1)$, $O(n)$, $O(n^2)$],
    choice[$O(n^2)$, $O(n)$, $O(log n)$, $O(1)$]
  )
  #explanation[Constant < Logarithmic < Linear < Quadratic is the standard hierarchy of growth rates.]
]

#question[
  $5n^2 + 3n + 2 = Theta(?)$
  #choices(
    choice[$Theta(n)$],
    checkans[$Theta(n^2)$],
    choice[$Theta(n^3)$],
    choice[$Theta(1)$]
  )
  #explanation[For Theta notation, we take the highest degree term. The function grows exactly at rate $n^2$ asymptotically.]
]

#question[
  If an algorithm has $Theta(n^2)$ complexity, what can we say about its Big-O?
  #choices(
    choice[$O(n)$],
    checkans[$O(n^2)$ or any higher complexity],
    choice[Only $O(n^2)$],
    choice[Cannot determine]
  )
  #explanation[If $f(n) = Theta(n^2)$, then $f(n) = O(n^2)$. Also, O($n^3$), O($n^4$), etc. are valid but looser upper bounds.]
]

#question[
  Which statement is TRUE?
  #choices(
    choice[$n^2 = O(n)$],
    choice[$2^n = O(n^2)$],
    checkans[$n log n = O(n^2)$],
    choice[$n! = O(2^n)$]
  )
  #explanation[$n log n$ grows slower than $n^2$, so it is correctly bounded by O($n^2$). The other options show slower functions claiming to bound faster ones.]
]

#question[
  What is the relationship between $O$, $Omega$, and $Theta$?
  #choices(
    choice[$Theta$ is looser than both $O$ and $Omega$],
    checkans[If $f(n) = Theta(g(n))$, then $f(n) = O(g(n))$ and $f(n) = Omega(g(n))$],
    choice[$O$ and $Omega$ cannot coexist for the same function],
    choice[$Theta$ only applies to polynomial functions]
  )
  #explanation[Theta is the intersection of O and Omega - if a function is Theta of g(n), it must be both O and Omega of g(n).]
]

#question[
  $log(n!) = ?$
  #choices(
    choice[$Theta(n)$],
    checkans[$Theta(n log n)$],
    choice[$Theta(n^2)$],
    choice[$Theta(log n)$]
  )
  #explanation[Using Stirling's approximation, $log(n!) approx n log n - n$, which is $Theta(n log n)$.]
]

#question[
  Which of the following is NOT true?
  #choices(
    choice[$O(n + m) = O(max(n, m))$ when $n$ and $m$ are independent],
    choice[$O(c dot f(n)) = O(f(n))$ for constant $c > 0$],
    checkans[$O(n^2) + O(n) = O(n)$],
    choice[$O(f(n)) dot O(g(n)) = O(f(n) dot g(n))$]
  )
  #explanation[When adding complexities, we take the larger one: O($n^2$) + O(n) = O($n^2$), not O(n). The higher order term dominates.]
]

#question[
  For $f(n) = n^3 + n^2 log n$, the tightest asymptotic bound is:
  #choices(
    choice[$Theta(n^2 log n)$],
    checkans[$Theta(n^3)$],
    choice[$Theta(n^4)$],
    choice[$Theta(n^2)$]
  )
  #explanation[$n^3$ grows faster than $n^2 log n$, so $n^3$ dominates and determines the asymptotic behavior.]
]

#question[
  The complexity $O(log log n)$ grows:
  #choices(
    choice[Faster than $O(log n)$],
    choice[Same as $O(log n)$],
    checkans[Slower than $O(log n)$],
    choice[Faster than $O(n)$]
  )
  #explanation[Log of log grows extremely slowly. For n=1000, log n ≈ 10, but log log n ≈ 3.3.]
]

#question[
  If $f(n) = Omega(g(n))$, then:
  #choices(
    choice[$f(n)$ grows slower than $g(n)$],
    checkans[$f(n)$ grows at least as fast as $g(n)$],
    choice[$f(n) = g(n)$],
    choice[$f(n)$ and $g(n)$ are unrelated]
  )
  #explanation[Omega notation means f(n) is lower-bounded by g(n), so f grows at least as fast (possibly faster) than g.]
]

#question[
  Which is the correct ordering (slowest to fastest growth)?
  #choices(
    choice[$O(1) < O(n) < O(log n) < O(n^2)$],
    checkans[$O(1) < O(log n) < O(n) < O(n log n) < O(n^2)$],
    choice[$O(log n) < O(1) < O(n) < O(n^2)$],
    choice[$O(n) < O(log n) < O(n^2) < O(1)$]
  )
  #explanation[This is the standard hierarchy of common complexities from slowest to fastest growing.]
]

#question[
  For the recurrence $T(n) = T(n/2) + 1$, the solution is:
  #choices(
    choice[$Theta(n)$],
    checkans[$Theta(log n)$],
    choice[$Theta(n log n)$],
    choice[$Theta(1)$]
  )
  #explanation[This recurrence represents halving the problem with constant work, characteristic of binary search, giving $Theta(log n)$.]
]

#question[
  $2^(n+1) = O(?)$
  #choices(
    choice[$O(n)$],
    choice[$O(n^2)$],
    checkans[$O(2^n)$],
    choice[$O(log n)$]
  )
  #explanation[$2^(n+1) = 2 dot 2^n = O(2^n)$ since we drop constant factors in Big-O notation.]
]

#question[
  Which function grows faster: $n^(100)$ or $2^n$?
  #choices(
    choice[$n^(100)$],
    choice[They grow at the same rate],
    checkans[$2^n$],
    choice[Depends on the value of n]
  )
  #explanation[Any exponential function eventually dominates any polynomial, no matter how large the polynomial's degree. For large enough n, $2^n > n^(100)$.]
]

#question[
  If an algorithm runs in $O(n)$ time, it must also run in:
  #choices(
    choice[$O(log n)$ time],
    choice[$Theta(n)$ time],
    checkans[$O(n^2)$ time],
    choice[$Omega(n^2)$ time]
  )
  #explanation[Big-O is an upper bound. If something is O(n), it's also O($n^2$), O($n^3$), etc. - these are just looser bounds.]
]

#question[
  The complexity $O(n^(0.5))$ is the same as:
  #choices(
    choice[$O(log n)$],
    checkans[$O(sqrt(n))$],
    choice[$O(n/2)$],
    choice[$O(2n)$]
  )
  #explanation[$n^(0.5) = sqrt(n)$ by definition of fractional exponents. These are identical complexities.]
]

#question[
  For polynomials, the Big-O is determined by:
  #choices(
    choice[The constant term],
    choice[The sum of all terms],
    checkans[The term with the highest degree],
    choice[The coefficient of the highest degree term]
  )
  #explanation[In asymptotic analysis, the highest degree term dominates. Coefficients and lower-degree terms become insignificant for large n.]
]

#question[
  $n! = O(?)$
  #choices(
    choice[$O(2^n)$],
    choice[$O(n^n)$],
    checkans[$O(n^n)$ (More precisely, $n!$ grows between $O(2^n)$ and $O(n^n)$)],
    choice[$O(n^2)$]
  )
  #explanation[Factorial grows faster than exponential but slower than $n^n$. More precisely, $n! = Theta(sqrt(n)(n/e)^n)$ by Stirling's formula.]
]

// ========================================
// TOPIC 4: MERGE SORT (25 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 4: Divide and Conquer - Merge Sort]

#question[
  Merge Sort is based on which algorithmic paradigm?
  #choices(
    choice[Greedy],
    choice[Dynamic Programming],
    checkans[Divide and Conquer],
    choice[Backtracking]
  )
  #explanation[Merge Sort divides the array into halves, recursively sorts them, and conquers by merging - classic divide and conquer strategy.]
]

#question[
  What is the time complexity of Merge Sort in the worst case?
  #choices(
    choice[$O(n)$],
    choice[$O(n^2)$],
    checkans[$O(n log n)$],
    choice[$O(log n)$]
  )
  #explanation[Merge Sort always divides into halves ($log n$ levels) and does O(n) work per level, giving O(n log n) in all cases.]
]

#question[
  What is the time complexity of Merge Sort in the best case?
  #choices(
    choice[$O(n)$],
    choice[$O(n^2)$],
    checkans[$O(n log n)$],
    choice[$O(log n)$]
  )
  #explanation[Unlike Quick Sort, Merge Sort has consistent O(n log n) performance regardless of input arrangement.]
]

#question[
  What is the space complexity of Merge Sort?
  #choices(
    choice[$O(1)$],
    checkans[$O(n)$],
    choice[$O(log n)$],
    choice[$O(n^2)$]
  )
  #explanation[Merge Sort requires additional O(n) space for temporary arrays during the merge operation, making it not in-place.]
]

#question[
  Is Merge Sort a stable sorting algorithm?
  #choices(
    checkans[Yes],
    choice[No],
    choice[Depends on implementation],
    choice[Only for integers]
  )
  #explanation[Merge Sort maintains relative order of equal elements during merging, making it stable if implemented correctly.]
]

#question[
  The merge operation in Merge Sort takes:
  #choices(
    choice[$O(1)$ time],
    choice[$O(log n)$ time],
    checkans[$O(n)$ time],
    choice[$O(n^2)$ time]
  )
  #explanation[Merging two sorted arrays of total size n requires comparing and copying all n elements once, taking linear time.]
]

#question[
  How many levels are there in the recursion tree of Merge Sort for an array of size n?
  #choices(
    choice[$n$],
    checkans[$log n$],
    choice[$n log n$],
    choice[$sqrt(n)$]
  )
  #explanation[Each level halves the problem size, so we need $log_2 n$ divisions to reduce n elements to individual elements.]
]

#question[
  What is the recurrence relation for Merge Sort?
  #choices(
    choice[$T(n) = T(n-1) + n$],
    checkans[$T(n) = 2T(n/2) + n$],
    choice[$T(n) = T(n/2) + 1$],
    choice[$T(n) = 2T(n/2) + 1$]
  )
  #explanation[Two recursive calls on half-size arrays (2T(n/2)) plus linear time to merge (n) gives this recurrence.]
]

#question[
  The main disadvantage of Merge Sort is:
  #choices(
    choice[High time complexity],
    choice[Unstable sorting],
    checkans[Requires extra space],
    choice[Cannot sort large arrays]
  )
  #explanation[Merge Sort's O(n) auxiliary space requirement is its main drawback compared to in-place algorithms like Quick Sort or Heap Sort.]
]

#question[
  In Merge Sort, the array is divided into:
  #choices(
    choice[Three equal parts],
    checkans[Two halves],
    choice[Four quarters],
    choice[Based on pivot element]
  )
  #explanation[Merge Sort consistently divides the array into two approximately equal halves at each recursion level.]
]

#question[
  Which statement is TRUE about Merge Sort?
  #choices(
    choice[It is an in-place sorting algorithm],
    checkans[It has consistent performance across all cases],
    choice[It is faster than Quick Sort in all cases],
    choice[It uses a pivot element]
  )
  #explanation[Merge Sort's O(n log n) guarantee in all cases (best, average, worst) makes it predictable and reliable.]
]

#question[
  For an array of 16 elements, how many merge operations are performed?
  #choices(
    choice[4],
    choice[8],
    checkans[15],
    choice[16]
  )
  #explanation[A binary tree with 16 leaves has 15 internal nodes, each representing a merge operation (n-1 merges for n elements).]
]

#question[
  The best application of Merge Sort is:
  #choices(
    choice[Sorting small arrays],
    checkans[Sorting linked lists],
    choice[Sorting nearly sorted arrays],
    choice[When space is limited]
  )
  #explanation[Merge Sort works excellently with linked lists as it only requires sequential access and can be done in-place for lists.]
]

#question[
  What is the time complexity to merge two sorted arrays of sizes m and n?
  #choices(
    choice[$O(m dot n)$],
    choice[$O(max(m,n))$],
    checkans[$O(m + n)$],
    choice[$O(log(m + n))$]
  )
  #explanation[Merging requires one pass through both arrays, comparing and copying each element once, totaling m+n operations.]
]

#question[
  Merge Sort performs well when:
  #choices(
    choice[Array is already sorted],
    checkans[Consistent performance is needed regardless of input],
    choice[Memory is limited],
    choice[Only for small datasets]
  )
  #explanation[Merge Sort's guaranteed O(n log n) in all cases makes it ideal when predictable performance is critical.]
]

#question[
  In the merge step, how many comparisons are needed in the worst case to merge two arrays of size n/2 each?
  #choices(
    choice[$n/2$],
    choice[$n/4$],
    checkans[$n - 1$],
    choice[$n$]
  )
  #explanation[In the worst case (elements alternating), we need n-1 comparisons to merge n elements into sorted order.]
]

#question[
  Which of the following is NOT a characteristic of Merge Sort?
  #choices(
    choice[Stable],
    choice[Consistent time complexity],
    checkans[In-place sorting],
    choice[Divide and conquer]
  )
  #explanation[Merge Sort requires O(n) extra space for merging, so it is NOT an in-place algorithm.]
]

#question[
  For the array \[38, 27, 43, 3, 9, 82, 10\], after the first level of division in Merge Sort, we get:
  #choices(
    choice[\[38, 27, 43, 3\] and \[9, 82, 10\]],
    checkans[\[38, 27, 43, 3\] and \[9, 82, 10\] (split at middle)],
    choice[\[38\] and \[27, 43, 3, 9, 82, 10\]],
    choice[\[38, 27\] and \[43, 3, 9, 82, 10\]]
  )
  #explanation[Merge Sort divides at the middle index. For 7 elements, split at index 3 gives left\[0..3\] and right\[4..6\].]
]

#question[
  The average case time complexity of Merge Sort is:
  #choices(
    choice[$O(n)$],
    choice[$O(n^2)$],
    checkans[$O(n log n)$],
    choice[$O(n^3)$]
  )
  #explanation[Merge Sort has O(n log n) complexity in best, average, and worst cases - it's consistent across all inputs.]
]

#question[
  Compared to Quick Sort, Merge Sort:
  #choices(
    choice[Uses less space],
    choice[Has worse worst-case complexity],
    checkans[Has better worst-case complexity],
    choice[Is always faster]
  )
  #explanation[Merge Sort guarantees O(n log n) worst case, while Quick Sort can degrade to O($n^2$) in worst case.]
]

#question[
  In Merge Sort, the depth of recursion is:
  #choices(
    choice[$O(n)$],
    checkans[$O(log n)$],
    choice[$O(n log n)$],
    choice[$O(1)$]
  )
  #explanation[The recursion depth equals the height of the binary recursion tree, which is $log_2 n$ for dividing by 2 each time.]
]

#question[
  What is the total work done at each level of the Merge Sort recursion tree?
  #choices(
    choice[$O(1)$],
    choice[$O(log n)$],
    checkans[$O(n)$],
    choice[$O(n^2)$]
  )
  #explanation[At each level, we merge all n elements (distributed across multiple merge operations), totaling O(n) work per level.]
]

#question[
  The auxiliary space used by Merge Sort is primarily for:
  #choices(
    choice[Recursion stack only],
    choice[Temporary variables],
    checkans[Temporary arrays for merging],
    choice[No auxiliary space needed]
  )
  #explanation[The main space overhead comes from temporary arrays needed to merge sorted subarrays.]
]

#question[
  Which property makes Merge Sort preferred for external sorting?
  #choices(
    choice[In-place nature],
    checkans[Sequential data access pattern],
    choice[Low space complexity],
    choice[Adaptive nature]
  )
  #explanation[Merge Sort accesses data sequentially, which is efficient for external storage (tape, disk) where random access is slow.]
]

#question[
  If we use Merge Sort on a linked list, what is the space complexity?
  #choices(
    choice[$O(n)$],
    checkans[$O(log n)$ (only recursion stack)],
    choice[$O(1)$],
    choice[$O(n log n)$]
  )
  #explanation[For linked lists, merging can be done in-place by rearranging pointers, so only recursion stack O(log n) space is needed.]
]

// ========================================
// TOPIC 5: QUICK SORT (25 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 5: Divide and Conquer - Quick Sort]

#question[
  Quick Sort is based on which paradigm?
  #choices(
    choice[Greedy],
    checkans[Divide and Conquer],
    choice[Dynamic Programming],
    choice[Branch and Bound]
  )
  #explanation[Quick Sort divides array around pivot, recursively sorts partitions, and conquers by combining (no merge needed).]
]

#question[
  What is the worst-case time complexity of Quick Sort?
  #choices(
    choice[$O(n log n)$],
    checkans[$O(n^2)$],
    choice[$O(n)$],
    choice[$O(log n)$]
  )
  #explanation[Worst case occurs with poor pivot selection (always smallest/largest), leading to unbalanced partitions of sizes 0 and n-1.]
]

#question[
  What is the average-case time complexity of Quick Sort?
  #choices(
    choice[$O(n)$],
    choice[$O(n^2)$],
    checkans[$O(n log n)$],
    choice[$O(log n)$]
  )
  #explanation[With random pivot selection or good heuristics, partitions are reasonably balanced on average, giving O(n log n).]
]

#question[
  What is the best-case time complexity of Quick Sort?
  #choices(
    choice[$O(n)$],
    choice[$O(n^2)$],
    checkans[$O(n log n)$],
    choice[$O(log n)$]
  )
  #explanation[Best case occurs when pivot consistently divides array into equal halves, similar to Merge Sort's performance.]
]

#question[
  The worst case of Quick Sort occurs when:
  #choices(
    choice[Array is randomly arranged],
    checkans[Array is already sorted or reverse sorted (with naive pivot selection)],
    choice[Array has duplicate elements],
    choice[Array size is power of 2]
  )
  #explanation[Choosing first/last element as pivot on sorted arrays creates maximally unbalanced partitions, leading to O($n^2$).]
]

#question[
  What is the space complexity of Quick Sort (with in-place partitioning)?
  #choices(
    choice[$O(1)$],
    checkans[$O(log n)$ average, $O(n)$ worst],
    choice[$O(n)$],
    choice[$O(n log n)$]
  )
  #explanation[Space is needed for recursion stack. Average depth is O(log n), but worst case (unbalanced) can be O(n).]
]

#question[
  The key operation in Quick Sort is:
  #choices(
    choice[Merging],
    checkans[Partitioning],
    choice[Heapifying],
    choice[Swapping]
  )
  #explanation[Partitioning rearranges elements so those ≤ pivot are on left, those > pivot on right, enabling recursive sorting.]
]

#question[
  Is Quick Sort a stable sorting algorithm?
  #choices(
    choice[Yes, always],
    checkans[No, typically not stable],
    choice[Depends on pivot selection],
    choice[Only for primitive types]
  )
  #explanation[Standard Quick Sort implementations swap non-adjacent elements, which can change the relative order of equal elements.]
]

#question[
  The partition function in Quick Sort:
  #choices(
    choice[Merges two subarrays],
    checkans[Places pivot in correct position and partitions array],
    choice[Selects the pivot element],
    choice[Sorts the entire array]
  )
  #explanation[Partition rearranges array so pivot is in final position with smaller elements left and larger right.]
]

#question[
  Which pivot selection strategy gives best average performance?
  #choices(
    choice[Always first element],
    choice[Always last element],
    checkans[Random or median-of-three],
    choice[Middle element]
  )
  #explanation[Random or median-of-three pivot selection helps avoid worst-case scenarios and achieves balanced partitions on average.]
]

#question[
  The recurrence relation for average case Quick Sort is:
  #choices(
    choice[$T(n) = T(n-1) + n$],
    checkans[$T(n) = 2T(n/2) + n$],
    choice[$T(n) = T(n/2) + 1$],
    choice[$T(n) = T(n-1) + 1$]
  )
  #explanation[On average, pivot divides array roughly in half, giving two subproblems of size n/2 plus O(n) partitioning work.]
]

#question[
  Quick Sort is preferred over Merge Sort when:
  #choices(
    choice[Space is not a constraint],
    choice[Stability is required],
    checkans[Space efficiency is important],
    choice[External sorting is needed]
  )
  #explanation[Quick Sort sorts in-place with O(log n) stack space, while Merge Sort requires O(n) auxiliary space.]
]

#question[
  How many recursive calls are made in Quick Sort for partitioning?
  #choices(
    choice[One],
    checkans[Two (for left and right subarrays)],
    choice[Three],
    choice[Depends on array size]
  )
  #explanation[After partitioning, Quick Sort recursively sorts the left partition and the right partition separately.]
]

#question[
  What is the primary advantage of Quick Sort?
  #choices(
    choice[Stable sorting],
    checkans[Good cache performance and in-place sorting],
    choice[Consistent worst-case performance],
    choice[Low space complexity in all cases]
  )
  #explanation[Quick Sort has excellent cache locality (accesses adjacent elements) and sorts in-place, making it very fast in practice.]
]

#question[
  For the array \[3, 7, 8, 5, 2, 1, 9, 6\] with last element as pivot, after first partition with pivot 6:
  #choices(
    choice[\[3, 5, 2, 1, 6, 7, 8, 9\]],
    checkans[\[3, 5, 2, 1, 6, 8, 9, 7\] (elements ≤6 on left, >6 on right)],
    choice[\[1, 2, 3, 5, 6, 7, 8, 9\]],
    choice[\[3, 7, 8, 5, 2, 1, 6, 9\]]
  )
  #explanation[Partition places pivot (6) in correct position with all smaller elements before it and larger after (exact order may vary by implementation).]
]

#question[
  The time complexity of the partition operation is:
  #choices(
    choice[$O(1)$],
    choice[$O(log n)$],
    checkans[$O(n)$],
    choice[$O(n^2)$]
  )
  #explanation[Partition scans through all n elements once to compare with pivot and rearrange, taking linear time.]
]

#question[
  Quick Sort is considered:
  #choices(
    choice[External sorting algorithm],
    checkans[Internal sorting algorithm],
    choice[Stable sorting algorithm],
    choice[Non-comparison based sort]
  )
  #explanation[Quick Sort is an internal (in-memory) comparison-based sorting algorithm, ideal for RAM-resident data.]
]

#question[
  What happens when all elements are equal in Quick Sort?
  #choices(
    choice[Best case performance],
    checkans[Can lead to worst case $O(n^2)$ with naive implementation],
    choice[Average case performance],
    choice[Algorithm fails]
  )
  #explanation[With all equal elements, naive implementations create unbalanced partitions. 3-way partitioning handles this efficiently.]
]

#question[
  The 3-way Quick Sort (Dutch National Flag) is useful when:
  #choices(
    choice[Array is sorted],
    checkans[Array has many duplicate elements],
    choice[Array is reverse sorted],
    choice[Array is very large]
  )
  #explanation[3-way partitioning creates three sections (< pivot, = pivot, > pivot), efficiently handling duplicates in O(n log k) where k is distinct elements.]
]

#question[
  In the best case, the pivot divides the array into:
  #choices(
    choice[One empty and one full part],
    checkans[Two equal halves],
    choice[Three equal parts],
    choice[Unequal parts]
  )
  #explanation[Best case occurs when pivot is median, creating two balanced subproblems of size n/2, leading to O(n log n) performance.]
]

#question[
  What is the recursion depth in the worst case of Quick Sort?
  #choices(
    choice[$O(log n)$],
    checkans[$O(n)$],
    choice[$O(n log n)$],
    choice[$O(1)$]
  )
  #explanation[Worst case creates maximally unbalanced recursion (sizes n-1, n-2, ..., 1), resulting in O(n) depth and stack space.]
]

#question[
  Which optimization can improve Quick Sort's worst case?
  #choices(
    choice[Using bubble sort for small subarrays],
    checkans[Using randomized pivot or median-of-three],
    choice[Increasing recursion depth],
    choice[Using more memory]
  )
  #explanation[Random pivot or median-of-three heuristic makes worst case extremely unlikely, ensuring O(n log n) expected time.]
]

#question[
  Compared to Merge Sort, Quick Sort:
  #choices(
    choice[Always uses less time],
    checkans[Uses less space on average],
    choice[Is more stable],
    choice[Has better worst-case guarantee]
  )
  #explanation[Quick Sort typically uses O(log n) space vs Merge Sort's O(n), making it more space-efficient despite worse worst-case time.]
]

#question[
  The pivot element after partition is:
  #choices(
    choice[At the beginning],
    choice[At the end],
    checkans[In its final sorted position],
    choice[Removed from array]
  )
  #explanation[After partitioning, the pivot is in its correct final position, with all sorting work remaining in the left and right subarrays.]
]

#question[
  For nearly sorted arrays, Quick Sort with first element as pivot:
  #choices(
    choice[Performs optimally],
    checkans[Degrades to $O(n^2)$],
    choice[Performs in $O(n)$],
    choice[Cannot be used]
  )
  #explanation[On nearly sorted data, first-element pivot creates highly unbalanced partitions, triggering worst-case O($n^2$) behavior.]
]

// ========================================
// TOPIC 6: HEAP SORT (30 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 6: Heap Sort]

#question[
  A Max Heap is a complete binary tree where:
  #choices(
    choice[Every node is smaller than its children],
    checkans[Every node is greater than or equal to its children],
    choice[Nodes are in sorted order],
    choice[Left child is always greater than right child]
  )
  #explanation[Max Heap property requires parent nodes to be greater than or equal to their children, ensuring maximum element at root.]
]

#question[
  In a Min Heap, the minimum element is located at:
  #choices(
    choice[Any leaf node],
    choice[Last position],
    checkans[Root (index 0)],
    choice[Middle of array]
  )
  #explanation[Min Heap property guarantees that the root contains the minimum element, as it must be smaller than all its descendants.]
]

#question[
  For a node at index i in array representation, its left child is at:
  #choices(
    choice[$i + 1$],
    checkans[$2i + 1$],
    choice[$2i$],
    choice[$i/2$]
  )
  #explanation[In 0-indexed array representation, left child of node i is at position 2i+1 (for 1-indexed, it would be 2i).]
]

#question[
  For a node at index i, its right child is at:
  #choices(
    choice[$2i + 1$],
    checkans[$2i + 2$],
    choice[$i + 2$],
    choice[$i/2 + 1$]
  )
  #explanation[Right child follows left child, so it's at 2i+2 in 0-indexed arrays.]
]

#question[
  For a node at index i, its parent is at:
  #choices(
    choice[$2i$],
    choice[$i - 1$],
    checkans[$floor((i-1)/2)$],
    choice[$i/2$]
  )
  #explanation[Parent relationship is inverse of child: if child is at 2i+1 or 2i+2, parent is at floor((i-1)/2).]
]

#question[
  What is the time complexity of Heap Sort in worst case?
  #choices(
    choice[$O(n)$],
    choice[$O(n^2)$],
    checkans[$O(n log n)$],
    choice[$O(log n)$]
  )
  #explanation[Building heap takes O(n), then n extractions each taking O(log n) gives O(n) + O(n log n) = O(n log n).]
]

#question[
  What is the time complexity of building a heap from an unsorted array?
  #choices(
    checkans[$O(n)$],
    choice[$O(n log n)$],
    choice[$O(n^2)$],
    choice[$O(log n)$]
  )
  #explanation[Bottom-up heapify starts from last non-leaf and works up. Mathematical analysis shows this is O(n), not O(n log n).]
]

#question[
  What is the time complexity of heapify operation?
  #choices(
    choice[$O(1)$],
    checkans[$O(log n)$],
    choice[$O(n)$],
    choice[$O(n log n)$]
  )
  #explanation[Heapify may need to trickle an element down the height of the tree, which is O(log n) for a heap with n elements.]
]

#question[
  What is the space complexity of Heap Sort?
  #choices(
    checkans[$O(1)$],
    choice[$O(n)$],
    choice[$O(log n)$],
    choice[$O(n log n)$]
  )
  #explanation[Heap Sort sorts in-place using the array itself as the heap structure, requiring only O(1) auxiliary space.]
]

#question[
  Is Heap Sort a stable sorting algorithm?
  #choices(
    choice[Yes],
    checkans[No],
    choice[Depends on implementation],
    choice[Only for Max Heap]
  )
  #explanation[Heap operations can swap non-adjacent equal elements, potentially changing their relative order, making it unstable.]
]

#question[
  The height of a complete binary tree with n nodes is:
  #choices(
    choice[$O(n)$],
    checkans[$O(log n)$],
    choice[$O(n log n)$],
    choice[$O(sqrt(n))$]
  )
  #explanation[A complete binary tree with n nodes has height floor(log₂ n), as each level (except last) is completely filled.]
]

#question[
  In Max Heap Sort, after building the heap, we repeatedly:
  #choices(
    choice[Remove the minimum element],
    checkans[Swap root with last element and heapify],
    choice[Insert elements one by one],
    choice[Sort the array using merge]
  )
  #explanation[Extract maximum by swapping root with last unsorted element, reduce heap size, and restore heap property by heapifying.]
]

#question[
  How many nodes are there at most at height h in a heap?
  #choices(
    choice[$h$],
    choice[$2^h$],
    checkans[$ceil(n/2^(h+1))$],
    choice[$log h$]
  )
  #explanation[At height h from bottom, there are at most ceiling(n/2^(h+1)) nodes in a complete binary tree.]
]

#question[
  Insertion in a Max Heap takes:
  #choices(
    choice[$O(1)$],
    checkans[$O(log n)$],
    choice[$O(n)$],
    choice[$O(n log n)$]
  )
  #explanation[Insert at end and bubble up to restore heap property, potentially traversing the height O(log n).]
]

#question[
  Deletion of maximum element from Max Heap takes:
  #choices(
    choice[$O(1)$],
    checkans[$O(log n)$],
    choice[$O(n)$],
    choice[$O(n log n)$]
  )
  #explanation[Remove root, replace with last element, and heapify down, which takes O(log n) time.]
]

#question[
  Finding maximum in a Max Heap takes:
  #choices(
    checkans[$O(1)$],
    choice[$O(log n)$],
    choice[$O(n)$],
    choice[$O(n log n)$]
  )
  #explanation[Maximum is always at the root (index 0), so finding it is constant time without removal.]
]

#question[
  A heap of height h has at most how many elements?
  #choices(
    choice[$h$],
    choice[$2h$],
    checkans[$2^(h+1) - 1$],
    choice[$h^2$]
  )
  #explanation[A complete binary tree of height h has at most 1+2+4+...+2^h = 2^(h+1)-1 nodes.]
]

#question[
  Given array \[4, 10, 3, 5, 1\], is this a valid Max Heap?
  #choices(
    choice[Yes],
    checkans[No (10 > 4, violates heap property)],
    choice[Only if rearranged],
    choice[Cannot determine]
  )
  #explanation[Node at index 1 has value 10, which is greater than its parent at index 0 (value 4), violating max heap property.]
]

#question[
  The best case time complexity of Heap Sort is:
  #choices(
    choice[$O(n)$],
    checkans[$O(n log n)$],
    choice[$O(n^2)$],
    choice[$O(1)$]
  )
  #explanation[Unlike Quick Sort, Heap Sort has consistent O(n log n) performance regardless of input distribution.]
]

#question[
  Heap Sort is preferred when:
  #choices(
    choice[Stability is required],
    checkans[Space is limited and consistent $O(n log n)$ is needed],
    choice[Best case performance matters most],
    choice[External sorting is needed]
  )
  #explanation[Heap Sort combines in-place sorting O(1) space with guaranteed O(n log n) time, ideal when both are important.]
]

#question[
  In a complete binary tree stored as an array, the leaf nodes start from index:
  #choices(
    choice[$0$],
    choice[$n/4$],
    checkans[$floor(n/2)$],
    choice[$n - 1$]
  )
  #explanation[In a complete binary tree with n nodes, nodes from index floor(n/2) to n-1 are leaves (have no children).]
]

#question[
  Which operation is NOT efficiently supported by heaps?
  #choices(
    choice[Insert],
    choice[Extract max/min],
    checkans[Searching for arbitrary element],
    choice[Find max/min]
  )
  #explanation[Heaps don't maintain global order, so searching for arbitrary elements requires O(n) linear scan.]
]

#question[
  To build a Max Heap, we start heapifying from:
  #choices(
    choice[Root node],
    choice[First element],
    checkans[Last non-leaf node],
    choice[Last element]
  )
  #explanation[Bottom-up heapify starts from last non-leaf (index floor(n/2)-1) and works backwards for optimal O(n) complexity.]
]

#question[
  After extracting the maximum from a Max Heap, we:
  #choices(
    choice[Remove root and done],
    checkans[Replace root with last element and heapify down],
    choice[Sort the remaining elements],
    choice[Rebuild entire heap]
  )
  #explanation[Move last element to root position, reduce heap size by 1, then restore heap property by heapifying down.]
]

#question[
  The array \[90, 85, 80, 70, 75, 60, 65\] represents:
  #choices(
    choice[Min Heap],
    checkans[Max Heap],
    choice[Neither],
    choice[Both]
  )
  #explanation[Check each parent-child pair: 90>85,80; 85>70,75; 80>60,65. All satisfy max heap property.]
]

#question[
  For sorting in ascending order, we should use:
  #choices(
    choice[Min Heap],
    checkans[Max Heap],
    choice[Either],
    choice[Neither]
  )
  #explanation[Max Heap repeatedly extracts maximum to end of array, building sorted array from right to left in ascending order.]
]

#question[
  Priority Queue is efficiently implemented using:
  #choices(
    choice[Array],
    choice[Linked List],
    checkans[Heap],
    choice[Stack]
  )
  #explanation[Heaps provide O(1) access to highest/lowest priority element and O(log n) insertion/deletion, perfect for priority queues.]
]

#question[
  What is the time complexity to find the kth largest element using a heap?
  #choices(
    choice[$O(n)$],
    checkans[$O(n + k log n)$ or $O(k log n)$ if heap exists],
    choice[$O(k)$],
    choice[$O(log n)$]
  )
  #explanation[Build max heap in O(n), then extract maximum k times, each taking O(log n), giving O(n + k log n) total.]
]

#question[
  Compared to Quick Sort, Heap Sort:
  #choices(
    choice[Has better average case],
    checkans[Has better worst-case guarantee],
    choice[Uses more space],
    choice[Is stable]
  )
  #explanation[Heap Sort guarantees O(n log n) worst case, while Quick Sort can degrade to O(n²); both use O(1) auxiliary space.]
]

#question[
  The main advantage of Heap Sort over Merge Sort is:
  #choices(
    choice[Better time complexity],
    choice[Stability],
    checkans[Space complexity (in-place)],
    choice[Simplicity]
  )
  #explanation[Heap Sort uses O(1) space vs Merge Sort's O(n), both having same O(n log n) time but different space trade-offs.]
]

// ========================================
// TOPIC 7: GRAPH ALGORITHMS (30 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 7: Graph Algorithms - BFS and DFS]

#question[
  BFS stands for:
  #choices(
    choice[Binary First Search],
    choice[Best First Search],
    checkans[Breadth First Search],
    choice[Branch First Search]
  )
  #explanation[BFS explores graph level by level, visiting all neighbors before moving to next level (breadth-wise exploration).]
]

#question[
  DFS stands for:
  #choices(
    choice[Direct First Search],
    checkans[Depth First Search],
    choice[Diagonal First Search],
    choice[Distance First Search]
  )
  #explanation[DFS explores as deep as possible along each branch before backtracking (depth-wise exploration).]
]

#question[
  Which data structure is used for BFS?
  #choices(
    choice[Stack],
    checkans[Queue],
    choice[Heap],
    choice[Tree]
  )
  #explanation[BFS uses FIFO queue to process nodes level by level, ensuring nodes are visited in order of their distance from source.]
]

#question[
  Which data structure is used for DFS?
  #choices(
    choice[Queue],
    checkans[Stack (or recursion)],
    choice[Heap],
    choice[Array]
  )
  #explanation[DFS uses LIFO stack (explicit or implicit via recursion) to explore deeply before backtracking.]
]

#question[
  What is the time complexity of BFS for a graph with V vertices and E edges (adjacency list)?
  #choices(
    choice[$O(V)$],
    choice[$O(E)$],
    checkans[$O(V + E)$],
    choice[$O(V times E)$]
  )
  #explanation[BFS visits each vertex once O(V) and explores each edge once O(E), giving O(V+E) total.]
]

#question[
  What is the time complexity of DFS for a graph with V vertices and E edges (adjacency list)?
  #choices(
    choice[$O(V)$],
    choice[$O(E)$],
    checkans[$O(V + E)$],
    choice[$O(V^2)$]
  )
  #explanation[DFS also visits each vertex once and each edge once, resulting in O(V+E) complexity.]
]

#question[
  What is the space complexity of BFS?
  #choices(
    choice[$O(1)$],
    choice[$O(E)$],
    checkans[$O(V)$],
    choice[$O(V + E)$]
  )
  #explanation[BFS queue can hold up to O(V) vertices in worst case (all vertices at one level), plus visited array O(V).]
]

#question[
  BFS explores nodes:
  #choices(
    choice[Randomly],
    choice[In sorted order],
    checkans[Level by level],
    choice[Depth by depth before backtracking]
  )
  #explanation[BFS visits all nodes at distance k before visiting any node at distance k+1, processing level by level.]
]

#question[
  DFS explores nodes:
  #choices(
    choice[Level by level],
    checkans[As deep as possible before backtracking],
    choice[Randomly],
    choice[In sorted order]
  )
  #explanation[DFS follows a path as far as possible, only backtracking when it reaches a dead end or visited node.]
]

#question[
  Which algorithm is better for finding shortest path in unweighted graph?
  #choices(
    choice[DFS],
    checkans[BFS],
    choice[Both are equal],
    choice[Neither can find shortest path]
  )
  #explanation[BFS naturally finds shortest path in unweighted graphs as it explores by distance, while DFS doesn't guarantee shortest path.]
]

#question[
  BFS can be used to:
  #choices(
    choice[Topological sorting],
    checkans[Finding shortest path in unweighted graphs],
    choice[Strongly connected components],
    choice[Cycle detection only]
  )
  #explanation[BFS's level-by-level exploration makes it ideal for shortest path in unweighted graphs, also useful for level order traversal.]
]

#question[
  DFS can be used to:
  #choices(
    choice[Finding shortest path],
    checkans[Topological sorting and cycle detection],
    choice[Level order traversal],
    choice[Finding minimum spanning tree only]
  )
  #explanation[DFS is perfect for topological sort (using finish times), cycle detection (back edges), and finding connected components.]
]

#question[
  In BFS traversal of the following graph starting from A:
  ```
      A --- B
      |     |
      C --- D
  ```
  A possible BFS traversal is:
  #choices(
    choice[A, C, B, D],
    checkans[A, B, C, D (or A, C, B, D both valid)],
    choice[A, D, B, C],
    choice[A, B, D, C]
  )
  #explanation[From A, both B and C are at distance 1 (can be visited in either order), then D at distance 2.]
]

#question[
  For cycle detection in an undirected graph, we can use:
  #choices(
    choice[Only BFS],
    choice[Only DFS],
    checkans[Both BFS and DFS],
    choice[Neither]
  )
  #explanation[Both can detect cycles: DFS finds back edges, BFS detects if a visited non-parent neighbor exists.]
]

#question[
  For cycle detection in a directed graph, which is more straightforward?
  #choices(
    choice[BFS],
    checkans[DFS (using recursion stack)],
    choice[Both equally easy],
    choice[Neither works]
  )
  #explanation[DFS with recursion stack easily detects cycles by finding back edges to ancestors in current path.]
]

#question[
  The space complexity of DFS using recursion is:
  #choices(
    choice[$O(1)$],
    checkans[$O(h)$ where h is max depth],
    choice[$O(V^2)$],
    choice[$O(E)$]
  )
  #explanation[Recursive DFS uses call stack space proportional to maximum depth of recursion, which is O(V) worst case.]
]

#question[
  Which traversal can detect bipartite graphs?
  #choices(
    choice[Only DFS],
    choice[Only BFS],
    checkans[Both BFS and DFS],
    choice[Neither]
  )
  #explanation[Both can 2-color a graph: alternate colors while traversing. If conflict occurs, graph isn't bipartite.]
]

#question[
  BFS guarantees shortest path in:
  #choices(
    choice[Weighted graphs],
    checkans[Unweighted graphs],
    choice[Directed graphs only],
    choice[All graphs]
  )
  #explanation[BFS finds shortest path only when all edges have equal weight (or are unweighted). For weighted graphs, use Dijkstra's algorithm.]
]

#question[
  For finding connected components in an undirected graph:
  #choices(
    choice[Only BFS works],
    choice[Only DFS works],
    checkans[Both BFS and DFS work],
    choice[Neither works]
  )
  #explanation[Both can find connected components by repeatedly traversing from unvisited vertices until all are visited.]
]

#question[
  Topological sorting can be done using:
  #choices(
    choice[BFS only],
    checkans[DFS or modified BFS (Kahn's algorithm)],
    choice[Neither],
    choice[Only for undirected graphs]
  )
  #explanation[DFS uses finish times, Kahn's algorithm uses BFS with in-degree tracking. Both work on DAGs only.]
]

#question[
  In DFS, when do we mark a node as visited?
  #choices(
    choice[When we finish processing it],
    checkans[When we first encounter it],
    choice[When all neighbors are visited],
    choice[Never mark explicitly]
  )
  #explanation[Mark as visited immediately upon discovery to prevent revisiting and infinite loops.]
]

#question[
  For a complete graph with n vertices, how many edges are there?
  #choices(
    choice[$n$],
    choice[$2n$],
    checkans[$n(n-1)/2$],
    choice[$n^2$]
  )
  #explanation[Each of n vertices connects to n-1 others, giving n(n-1)/2 undirected edges (divide by 2 to avoid double counting).]
]

#question[
  Which application is suitable for DFS?
  #choices(
    choice[Finding shortest path],
    choice[Level order traversal],
    checkans[Solving mazes and puzzles],
    choice[Broadcasting in networks]
  )
  #explanation[DFS's deep exploration makes it ideal for puzzles, mazes, game trees, and any exhaustive search scenario.]
]

#question[
  Which application is suitable for BFS?
  #choices(
    choice[Topological sort],
    checkans[Finding shortest path in unweighted graphs],
    choice[Strongly connected components],
    choice[Maze solving with optimality]
  )
  #explanation[BFS guarantees shortest path in unweighted graphs and is used in social networks (degrees of separation), web crawling.]
]

#question[
  Time complexity of BFS/DFS for adjacency matrix representation is:
  #choices(
    choice[$O(V + E)$],
    checkans[$O(V^2)$],
    choice[$O(V)$],
    choice[$O(E)$]
  )
  #explanation[With adjacency matrix, checking all neighbors for each vertex requires scanning entire row, giving V×V = O(V²).]
]

#question[
  For finding all vertices at distance k from source in unweighted graph:
  #choices(
    choice[DFS is better],
    checkans[BFS is better],
    choice[Both are equal],
    choice[Neither can do this]
  )
  #explanation[BFS naturally tracks distance levels, making it trivial to identify all vertices at exactly distance k.]
]

#question[
  In DFS traversal of a tree, three orderings are:
  #choices(
    choice[Level, Queue, Stack],
    checkans[Preorder, Inorder, Postorder],
    choice[BFS, DFS, Hybrid],
    choice[Top, Middle, Bottom]
  )
  #explanation[DFS on trees gives three traversals based on when we process root: before children (pre), between (in), or after (post).]
]

#question[
  For printing all paths between two vertices:
  #choices(
    choice[BFS is preferred],
    checkans[DFS is preferred],
    choice[Both are equally efficient],
    choice[Not possible with graph traversal]
  )
  #explanation[DFS with backtracking naturally explores all paths, while BFS focuses on shortest path and doesn't easily enumerate all paths.]
]

#question[
  What is a back edge in DFS?
  #choices(
    choice[Edge to parent],
    checkans[Edge to an ancestor in DFS tree (indicates cycle)],
    choice[Edge to sibling],
    choice[Edge to descendant]
  )
  #explanation[Back edge connects to an ancestor in DFS traversal tree, creating a cycle in directed graphs.]
]

#question[
  Which statement is TRUE?
  #choices(
    choice[BFS uses less memory than DFS],
    choice[DFS always finds shortest path],
    checkans[BFS explores vertices in increasing order of distance],
    choice[DFS cannot detect cycles]
  )
  #explanation[BFS's queue-based approach ensures vertices are visited in non-decreasing order of their distance from source.]
]

// ========================================
// TOPIC 8: GREEDY ALGORITHMS (20 questions)
// ========================================

#heading(level: 1, numbering: none)[Topic 8: Greedy Algorithms]

#question[
  The Greedy approach:
  #choices(
    choice[Always gives optimal solution],
    checkans[Makes locally optimal choice at each step],
    choice[Considers all possible solutions],
    choice[Uses dynamic programming]
  )
  #explanation[Greedy algorithms make the best immediate choice without reconsidering, hoping local optimality leads to global optimality.]
]

#question[
  Which of the following always gives optimal solution with greedy approach?
  #choices(
    choice[0/1 Knapsack],
    checkans[Fractional Knapsack],
    choice[Traveling Salesman Problem],
    choice[Longest Path Problem]
  )
  #explanation[Fractional Knapsack has greedy choice property (take highest value/weight ratio), while 0/1 Knapsack requires dynamic programming.]
]

#question[
  In the Activity Selection Problem, activities are sorted by:
  #choices(
    choice[Start time],
    checkans[Finish time],
    choice[Duration],
    choice[Profit]
  )
  #explanation[Sorting by finish time and greedily selecting earliest-finishing compatible activity guarantees maximum number of activities.]
]

#question[
  What is the time complexity of Activity Selection Problem (with pre-sorted activities)?
  #choices(
    checkans[$O(n)$],
    choice[$O(n log n)$],
    choice[$O(n^2)$],
    choice[$O(2^n)$]
  )
  #explanation[With pre-sorted activities, one pass through the list selecting compatible activities takes O(n) time.]
]

#question[
  In Fractional Knapsack, items are selected based on:
  #choices(
    choice[Weight],
    choice[Value],
    checkans[Value/Weight ratio],
    choice[Alphabetical order]
  )
  #explanation[Greedy strategy: sort by value/weight ratio and take items with highest ratio first to maximize value per unit weight.]
]

#question[
  What is the time complexity of Fractional Knapsack (after sorting)?
  #choices(
    choice[$O(n)$],
    checkans[$O(n)$ for selection, $O(n log n)$ overall with sorting],
    choice[$O(n^2)$],
    choice[$O(2^n)$]
  )
  #explanation[Sorting takes O(n log n), then greedy selection takes O(n), giving O(n log n) total.]
]

#question[
  The greedy choice property means:
  #choices(
    choice[We must try all choices],
    checkans[A globally optimal solution can be arrived at by making locally optimal choices],
    choice[We always get optimal solution],
    choice[We use dynamic programming]
  )
  #explanation[Greedy choice property guarantees that local optimal choices lead to global optimum without reconsidering past decisions.]
]

#question[
  Which problem does NOT have optimal substructure?
  #choices(
    choice[Activity Selection],
    choice[Fractional Knapsack],
    checkans[0/1 Knapsack (needs DP, not greedy)],
    choice[Minimum Spanning Tree]
  )
  #explanation[0/1 Knapsack lacks greedy choice property - taking highest value/weight item first doesn't guarantee global optimum.]
]

#question[
  For Activity Selection, if we have activities:
  ```
  A1: [1, 3], A2: [2, 5], A3: [4, 7], A4: [6, 9]
  (start, finish times)
  ```
  The greedy solution selects:
  #choices(
    choice[A1, A2, A3, A4],
    checkans[A1, A3, A4],
    choice[A1, A2, A4],
    choice[A2, A3, A4]
  )
  #explanation[Select A1 (finishes at 3), then A3 (starts at 4≥3, finishes at 7). A4 starts at 6 which is before A3 finishes at 7, so it conflicts.]
]

#question[
  In Fractional Knapsack with capacity 50:
  ```
  Item 1: value=60, weight=10
  Item 2: value=100, weight=20
  Item 3: value=120, weight=30
  ```
  The optimal value is:
  #choices(
    choice[220],
    checkans[240],
    choice[280],
    choice[180]
  )
  #explanation[Ratios: I1=6, I2=5, I3=4. Take all I1(60), all I2(100), 20/30 of I3(80) = 60+100+80 = 240.]
]

#question[
  Greedy algorithms are generally:
  #choices(
    choice[Slower than dynamic programming],
    checkans[Faster and simpler than dynamic programming],
    choice[More complex to implement],
    choice[Always optimal]
  )
  #explanation[Greedy algorithms make single pass decisions without backtracking, making them faster and simpler than DP when applicable.]
]

#question[
  The main disadvantage of greedy algorithms is:
  #choices(
    choice[High time complexity],
    choice[High space complexity],
    checkans[They don't always give optimal solution],
    choice[Difficult to implement]
  )
  #explanation[Greedy approach only works when greedy choice property holds; otherwise, it may produce suboptimal solutions.]
]

#question[
  Which characteristic is essential for greedy algorithm to work optimally?
  #choices(
    choice[Overlapping subproblems],
    checkans[Greedy choice property and optimal substructure],
    choice[Memoization],
    choice[Recursion]
  )
  #explanation[Need both: greedy choice property (local optimum leads to global) and optimal substructure (optimal solution contains optimal subsolutions).]
]

#question[
  In Activity Selection, if two activities have same finish time, we select:
  #choices(
    choice[The one with earlier start time],
    choice[The one with later start time],
    checkans[Either (both are equivalent)],
    choice[Neither]
  )
  #explanation[Same finish time means both are equally good for greedy strategy; either choice maintains optimality.]
]

#question[
  For Fractional Knapsack, if all items have same value/weight ratio:
  #choices(
    choice[Problem cannot be solved],
    checkans[Any combination filling the knapsack is optimal],
    choice[Select smallest items],
    choice[Select largest items]
  )
  #explanation[Equal ratios mean all items contribute equally per unit weight, so any selection gives same total value.]
]

#question[
  The Activity Selection Problem is equivalent to:
  #choices(
    choice[Knapsack problem],
    checkans[Interval scheduling maximization],
    choice[Traveling salesman],
    choice[Subset sum]
  )
  #explanation[Both seek to maximize number of non-overlapping intervals/activities - same problem with different terminology.]
]

#question[
  Greedy algorithm for Fractional Knapsack:
  #choices(
    choice[Always fails],
    checkans[Always gives optimal solution],
    choice[Sometimes gives optimal solution],
    choice[Never terminates]
  )
  #explanation[Fractional Knapsack satisfies greedy choice property - selecting highest value/weight ratio items always yields optimum.]
]

#question[
  Greedy algorithm for 0/1 Knapsack:
  #choices(
    choice[Always gives optimal solution],
    checkans[Does not always give optimal solution],
    choice[Is better than dynamic programming],
    choice[Cannot be applied]
  )
  #explanation[0/1 Knapsack lacks greedy choice property - taking items by highest value/weight ratio doesn't guarantee optimal solution for discrete items.]
]

#question[
  Time complexity of Activity Selection without pre-sorting is:
  #choices(
    choice[$O(n)$],
    checkans[$O(n log n)$],
    choice[$O(n^2)$],
    choice[$O(2^n)$]
  )
  #explanation[Need to sort by finish time O(n log n), then select activities O(n), giving O(n log n) total.]
]

#question[
  Which statement about greedy algorithms is FALSE?
  #choices(
    choice[They make locally optimal choices],
    choice[They are generally efficient],
    choice[They work well for some optimization problems],
    checkans[They always require backtracking]
  )
  #explanation[Greedy algorithms explicitly avoid backtracking - they make irrevocable decisions and never reconsider.]
]
