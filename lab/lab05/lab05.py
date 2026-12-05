"""Lab 5: Trees."""


from __future__ import annotations
from tree import Tree, is_leaf


def sprout_leaves[T](t: Tree[T], leaves: list[T]) -> Tree[T]:
  """Sprout new leaves containing the labels in leaves at each leaf of
  the original tree t and return the resulting tree.

  >>> t = Tree(1, [Tree(2), Tree(3)])
  >>> print(t)
  1
    2
    3
  >>> print(sprout_leaves(t, [4, 5]))
  1
    2
      4
      5
    3
      4
      5

  >>> u = Tree(1, [Tree(2, [Tree(3)])])
  >>> print(u)
  1
    2
      3
  >>> print(sprout_leaves(u, [6, 1, 2]))
  1
    2
      3
        6
        1
        2
  """
  if is_leaf(t):
    return Tree(t.label, [Tree(leaf) for leaf in leaves])
  return Tree(t.label, [sprout_leaves(b, leaves) for b in t.branches])


def pathsum(t: Tree[int], n: int) -> bool:
  """Return whether there is a path from the root of t to a leaf whose
  labels sum to n.

  >>> t = Tree(2, [Tree(3, [Tree(5), Tree(7)]), Tree(4)])
  >>> pathsum(t, 12) # 2 -> 3 -> 7
  True
  >>> pathsum(t, 5)  # A path that doesn't reach a leaf such as 2 -> 3 doesn't count
  False
  """
  if is_leaf(t):
    return n - t.label == 0
  return any(pathsum(b, n - t.label) for b in t.branches)


def prune_leaves[T](t: Tree[T], vals: tuple[T, ...]) -> Tree[T] | None:
  """Return a version of t with all leaves that have a label
  that appears in vals removed.  Return None if the entire tree is
  pruned away.

  >>> t = Tree(2)
  >>> print(prune_leaves(t, (1, 2)))
  None
  >>> numbers = Tree(1, [Tree(2), Tree(3, [Tree(4), Tree(5)]), Tree(6, [Tree(7)])])
  >>> print(numbers)
  1
    2
    3
      4
      5
    6
      7
  >>> print(prune_leaves(numbers, (3, 4, 6, 7)))
  1
    2
    3
      5
    6
  """
  if is_leaf(t):
    return None if t.label in vals else t
  new_branches = []
  for b in t.branches:
    pruned = prune_leaves(b, vals)
    if pruned is not None:
      new_branches.append(pruned)
  return Tree(t.label, new_branches)

def sum_tree(t: Tree[int]) -> int:
  """Add all elements in a tree.

  >>> t = Tree(4, [Tree(2, [Tree(3)]), Tree(6)])
  >>> sum_tree(t)
  15
  """
  return t.label + sum([sum_tree(b) for b in t.branches])

def balanced(t: Tree[int]) -> bool:
  """Checks if each branch has same sum of all elements and
  if each branch is balanced.

  >>> t = Tree(1, [Tree(3), Tree(1, [Tree(2)]), Tree(1, [Tree(1), Tree(1)])])
  >>> balanced(t)
  True
  >>> u = Tree(1, [t, Tree(1)])
  >>> balanced(u)
  False
  >>> t = Tree(1, [Tree(4), Tree(1, [Tree(2), Tree(1)]), Tree(1, [Tree(3)])])
  >>> balanced(t)
  False
  """
  return all(sum_tree(b) == sum_tree(t.branches[0]) and balanced(b) for b in t.branches)
