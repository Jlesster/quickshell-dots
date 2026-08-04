.pragma library

function fuzzyScore(query, target) {
    if (query.length === 0) return 0;

    const q = query.toLowerCase();
    const t = target.toLowerCase();

    let score = 0;
    let qi = 0;
    let lastMatchIndex = -1;
    let consecutiveBonus = 0;

    for (let ti = 0; ti < t.length && qi < q.length; ti++) {
        if (t[ti] !== q[qi]) continue;

        let bonus = 1;

        if (ti === 0) {
            bonus += 4; // matches right at the start are gold
        } else {
            const prevOrig = target[ti - 1];
            const isSeparatorBefore = (prevOrig === " " || prevOrig === "-" ||
                prevOrig === "_" || prevOrig === "/" || prevOrig === ".");
            const isCamelBoundary = (target[ti] !== t[ti] && prevOrig === prevOrig.toLowerCase());

            if (isSeparatorBefore || isCamelBoundary) bonus += 3;
        }

        if (ti === lastMatchIndex + 1) {
            consecutiveBonus += 2;
            bonus += consecutiveBonus;
        } else {
            consecutiveBonus = 0;
        }

        score += bonus;
        lastMatchIndex = ti;
        qi++;
    }

    if (qi < q.length) return -1; // not every query char was found in order

    score -= (t.length - q.length) * 0.05; // mild preference for tighter/shorter targets
    return score;
}

function fuzzyMatch(query, target) {
    const score = fuzzyScore(query, target);
    return score >= 0 ? score : null;
}
