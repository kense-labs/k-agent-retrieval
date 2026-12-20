import std;
import agent_retrieval from "..";

fn main() {
    let sc = [0.2, 0.9, 0.6];
    let tk = [10, 30, 20];
    let r = agent_retrieval::assemble_context(sc[..], tk[..], 50);
    assert(r.ok && r.selected_count == 2 && r.used_tokens == 50 && r.top_chunk == 1);

    let bad = agent_retrieval::assemble_context(sc[..], tk[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(agent_retrieval::retrieval_diagnostic(bad.rc) == "invalid retrieval chunks (1..16) or max_tokens budget");
    print("E2E OK");
}
