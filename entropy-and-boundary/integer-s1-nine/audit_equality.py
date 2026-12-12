"""Check coverage of all normalized full-support singleton-free edgeful size-84 ties."""
import json
from audit_certificate import lineage


def main():
    output = {}
    remaining, output['orders'] = lineage(
        ['cert_84_84_40000_tie', 'cert_tie_retry', 'cert_tie_deep'], 84, 84, 'orders')
    assert remaining == {0}
    remaining, output['antichain'] = lineage(
        ['pairs_tie', 'pairs_tie_retry', 'pairs_tie_deep'], 84, 84, 'pairs', 1180488)
    assert not remaining
    remaining, output['independent one-comparison check'] = lineage(
        ['joint_tie', 'joint_tie_retry'], 84, 84, 'joint', 42486)
    assert not remaining
    print(json.dumps(output, indent=1))


if __name__ == '__main__':
    main()
