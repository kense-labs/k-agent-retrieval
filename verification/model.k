import std;
import agent_retrieval from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sc = [0.1, 0.9, 0.5];
    let tk = [2, 3, 3];
    for bud in 0..9 {
        let res = agent_retrieval::assemble_context(sc[..], tk[..], bud);
        let expected = bud >= 1;
        let post = if expected {
            res.rc == 0 && res.used_tokens <= bud && (bud < 3 || res.top_chunk == 1) && (bud != 6 || res.used_tokens == 6)
        } else {
            res.rc == 1
        };
        law(idx, expected, res.ok, post);
        idx += 1;
    }
}
