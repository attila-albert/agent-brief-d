/// Builds and checks a six-line brief for an AI coding agent.
module agent_brief;

import std.string : strip, split;
import std.array : join;

/// The six parts of a brief.
struct Brief
{
    string goal, context, doneWhen, outOfScope, files, checks;
}

private string orTodo(string s) { return s.strip.length ? s.strip : "<todo>"; }

/// Returns the brief as six labelled lines.
string build(Brief b)
{
    return [
        "Goal: " ~ orTodo(b.goal),
        "Context: " ~ orTodo(b.context),
        "Done when: " ~ orTodo(b.doneWhen),
        "Out of scope: " ~ orTodo(b.outOfScope),
        "Files: " ~ orTodo(b.files),
        "Checks: " ~ orTodo(b.checks)
    ].join("\n");
}

/// Returns a list of problems; an empty list means the brief is ready.
string[] check(Brief b)
{
    string[] problems;
    if (!b.goal.strip.length) problems ~= "Goal is empty";
    if (!b.context.strip.length) problems ~= "Context is empty";
    if (!b.doneWhen.strip.length) problems ~= "Done when is empty";
    else if (b.doneWhen.split.length < 4) problems ~= "Done when should describe something you can see or run";
    if (!b.outOfScope.strip.length) problems ~= "Out of scope is empty";
    if (!b.files.strip.length) problems ~= "Files is empty";
    if (!b.checks.strip.length) problems ~= "Checks is empty";
    return problems;
}

unittest
{
    assert(check(Brief("a", "b", "the page shows it", "d", "e", "f")).length == 0);
    assert(check(Brief()).length == 6);
}
