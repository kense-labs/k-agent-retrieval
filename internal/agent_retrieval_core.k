namespace agent_retrieval_core;

import std;

inline fn sort_by_score_desc(scores: const f64[16]&, order: i64[16]&, n: i64) {
    for i in 0..n { order[i & 15] = i; }
    for i in 1..n {
        let key = order[i & 15];
        let ks = scores[key & 15];
        var j = i - 1;
        while j >= 0 && scores[order[j & 15] & 15] < ks { order[(j + 1) & 15] = order[j & 15]; j -= 1; }
        order[(j + 1) & 15] = key;
    }
}
