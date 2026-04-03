%{
  configs: [
    %{
      name: "default",
      strict: true,
      files: %{
        included: ["config/", "lib/", "test/", "mix.exs"],
        excluded: [~r"/_build/", ~r"/deps/"]
      },
      requires: [],
      plugins: [],
      color: true,
      checks: [
        {Credo.Check.Consistency.ExceptionNames, []},
        {Credo.Check.Consistency.LineEndings, []},
        {Credo.Check.Consistency.ParameterPatternMatching, []},
        {Credo.Check.Design.AliasUsage, false},
        {Credo.Check.Readability.AliasOrder, false},
        {Credo.Check.Readability.ModuleAttributeNames, []},
        {Credo.Check.Readability.SinglePipe, []},
        {Credo.Check.Refactor.CyclomaticComplexity, max_complexity: 10},
        {Credo.Check.Refactor.Nesting, max_nesting: 2},
        {Credo.Check.Warning.IExPry, []},
        {Credo.Check.Warning.LazyLogging, false},
        {Credo.Check.Warning.OperationOnSameValues, []},
        {Credo.Check.Warning.UnsafeToAtom, []}
      ]
    }
  ]
}
