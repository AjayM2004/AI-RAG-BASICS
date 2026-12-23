-- Top Tree and Graph interview problems
-- h = tree height, V = vertices, E = edges, m x n = grid size, L = word length

DROP TABLE IF EXISTS problems;

CREATE TABLE problems (
    id               INTEGER PRIMARY KEY,
    category         VARCHAR(10)  NOT NULL,
    pattern          VARCHAR(40)  NOT NULL,
    title            VARCHAR(100) NOT NULL,
    leetcode_number  INTEGER      NOT NULL,
    difficulty       VARCHAR(10)  NOT NULL,
    description      VARCHAR(255) NOT NULL,
    approach         VARCHAR(255) NOT NULL,
    time_complexity  VARCHAR(40)  NOT NULL,
    space_complexity VARCHAR(40)  NOT NULL
);

INSERT INTO problems (id, category, pattern, title, leetcode_number, difficulty, description, approach, time_complexity, space_complexity) VALUES
(1, 'Tree', 'Traversal', 'Binary Tree Inorder Traversal', 94, 'Easy', 'Return values in left, root, right order', 'Stack or recursion', 'O(n)', 'O(h)'),
(2, 'Tree', 'Traversal', 'Binary Tree Level Order Traversal', 102, 'Medium', 'Return node values level by level', 'BFS with queue', 'O(n)', 'O(n)'),
(3, 'Tree', 'Traversal', 'Binary Tree Zigzag Level Order', 103, 'Medium', 'Level order with alternating direction', 'BFS, reverse alternate levels', 'O(n)', 'O(n)'),
(4, 'Tree', 'Traversal', 'Binary Tree Right Side View', 199, 'Medium', 'Nodes visible from the right', 'BFS, take last per level', 'O(n)', 'O(n)'),
(5, 'Tree', 'DFS / Depth', 'Maximum Depth of Binary Tree', 104, 'Easy', 'Find the height of the tree', '1 + max of child depths', 'O(n)', 'O(h)'),
(6, 'Tree', 'DFS / Depth', 'Invert Binary Tree', 226, 'Easy', 'Mirror the tree', 'Swap children recursively', 'O(n)', 'O(h)'),
(7, 'Tree', 'DFS / Depth', 'Same Tree', 100, 'Easy', 'Check two trees are identical', 'Parallel DFS', 'O(n)', 'O(h)'),
(8, 'Tree', 'DFS / Depth', 'Balanced Binary Tree', 110, 'Easy', 'Child heights differ by at most 1', 'Postorder height, -1 if unbalanced', 'O(n)', 'O(h)'),
(9, 'Tree', 'Path', 'Path Sum II', 113, 'Medium', 'All root to leaf paths with target sum', 'DFS with backtracking', 'O(n^2)', 'O(h) excl. output'),
(10, 'Tree', 'Path', 'Path Sum III', 437, 'Medium', 'Count downward paths with target sum', 'Prefix sum hash map', 'O(n)', 'O(n)'),
(11, 'Tree', 'Path', 'Binary Tree Maximum Path Sum', 124, 'Hard', 'Largest sum over any path', 'Postorder gain', 'O(n)', 'O(h)'),
(12, 'Tree', 'Lowest Common Ancestor', 'LCA of a Binary Tree', 236, 'Medium', 'Lowest node having both targets below it', 'Postorder search', 'O(n)', 'O(h)'),
(13, 'Tree', 'BST', 'Validate Binary Search Tree', 98, 'Medium', 'Check BST ordering', 'DFS with low and high bounds', 'O(n)', 'O(h)'),
(14, 'Tree', 'BST', 'Kth Smallest Element in a BST', 230, 'Medium', 'Find kth smallest value', 'Iterative inorder', 'O(h+k)', 'O(h)'),
(15, 'Tree', 'BST', 'LCA of a BST', 235, 'Medium', 'Common ancestor using BST order', 'Walk down until values split', 'O(h)', 'O(1)'),
(16, 'Tree', 'BST', 'Delete Node in a BST', 450, 'Medium', 'Remove a key and keep BST valid', 'Replace with inorder successor', 'O(h)', 'O(h)'),
(17, 'Tree', 'Construction', 'Construct Tree from Preorder and Inorder', 105, 'Medium', 'Rebuild a tree with unique values', 'Root from preorder, index map of inorder', 'O(n)', 'O(n)'),
(18, 'Tree', 'Construction', 'Serialize and Deserialize Binary Tree', 297, 'Hard', 'Convert tree to string and back', 'Preorder with null markers', 'O(n)', 'O(n)'),
(19, 'Tree', 'Trie', 'Implement Trie', 208, 'Medium', 'Insert, search, prefix check', 'Child map per node', 'O(L) per op', 'O(total chars)'),
(20, 'Tree', 'Trie', 'Word Search II', 212, 'Hard', 'Find all dictionary words in a grid', 'Trie plus backtracking', 'O(m*n*4*3^(L-1))', 'O(total chars)'),
(21, 'Graph', 'DFS / BFS', 'Number of Islands', 200, 'Medium', 'Count connected land regions in a grid', 'Flood fill', 'O(m*n)', 'O(m*n)'),
(22, 'Graph', 'DFS / BFS', 'Clone Graph', 133, 'Medium', 'Deep copy a connected graph', 'DFS with old to new map', 'O(V+E)', 'O(V)'),
(23, 'Graph', 'DFS / BFS', 'Pacific Atlantic Water Flow', 417, 'Medium', 'Cells that drain to both oceans', 'Reverse DFS from borders', 'O(m*n)', 'O(m*n)'),
(24, 'Graph', 'DFS / BFS', 'Surrounded Regions', 130, 'Medium', 'Capture regions not touching the border', 'Mark border-connected cells first', 'O(m*n)', 'O(m*n)'),
(25, 'Graph', 'Multi-source BFS', 'Rotting Oranges', 994, 'Medium', 'Minutes until all oranges rot', 'BFS from all rotten cells', 'O(m*n)', 'O(m*n)'),
(26, 'Graph', 'Multi-source BFS', '01 Matrix', 542, 'Medium', 'Distance to nearest zero per cell', 'BFS from all zeros', 'O(m*n)', 'O(m*n)'),
(27, 'Graph', 'BFS Shortest Path', 'Word Ladder', 127, 'Hard', 'Fewest one-letter transformations', 'BFS with wildcard patterns', 'O(N*L^2)', 'O(N*L^2)'),
(28, 'Graph', 'Topological Sort', 'Course Schedule', 207, 'Medium', 'Can all courses be finished', 'Kahn algorithm, detect cycle', 'O(V+E)', 'O(V+E)'),
(29, 'Graph', 'Topological Sort', 'Course Schedule II', 210, 'Medium', 'Return a valid course order', 'Kahn algorithm', 'O(V+E)', 'O(V+E)'),
(30, 'Graph', 'Topological Sort', 'Alien Dictionary', 269, 'Hard', 'Derive letter order from sorted words (Premium)', 'Edges from adjacent words, check prefix case', 'O(C)', 'O(1) for 26 letters'),
(31, 'Graph', 'Union Find', 'Number of Provinces', 547, 'Medium', 'Count components from adjacency matrix', 'DSU', 'O(n^2 * alpha(n))', 'O(n)'),
(32, 'Graph', 'Union Find', 'Redundant Connection', 684, 'Medium', 'Find the edge that creates a cycle', 'DSU', 'O(n * alpha(n))', 'O(n)'),
(33, 'Graph', 'Union Find', 'Accounts Merge', 721, 'Medium', 'Merge accounts sharing an email', 'DSU on emails, then sort', 'O(N log N)', 'O(N)'),
(34, 'Graph', 'Bipartite', 'Is Graph Bipartite', 785, 'Medium', 'Can nodes be two-coloured', 'BFS or DFS colouring', 'O(V+E)', 'O(V)'),
(35, 'Graph', 'Shortest Path', 'Network Delay Time', 743, 'Medium', 'Time for a signal to reach all nodes', 'Dijkstra with heap', 'O(E log V)', 'O(V+E)'),
(36, 'Graph', 'Shortest Path', 'Path With Minimum Effort', 1631, 'Medium', 'Minimise the largest height step', 'Dijkstra on max edge', 'O(m*n log(m*n))', 'O(m*n)'),
(37, 'Graph', 'Shortest Path', 'Cheapest Flights Within K Stops', 787, 'Medium', 'Cheapest route with at most k stops', 'Bellman-Ford, k+1 rounds', 'O(k*E)', 'O(V)'),
(38, 'Graph', 'Shortest Path', 'Find the City With Fewest Reachable Neighbors', 1334, 'Medium', 'City reaching fewest others within a limit', 'Floyd-Warshall', 'O(n^3)', 'O(n^2)'),
(39, 'Graph', 'Minimum Spanning Tree', 'Min Cost to Connect All Points', 1584, 'Medium', 'Connect points at minimum Manhattan cost', 'Prim with array', 'O(n^2)', 'O(n)'),
(40, 'Graph', 'Advanced', 'Critical Connections in a Network', 1192, 'Hard', 'Find all bridges', 'Tarjan low-link', 'O(V+E)', 'O(V+E)'),
(41, 'Graph', 'Advanced', 'Reconstruct Itinerary', 332, 'Hard', 'Use every ticket once, smallest order', 'Hierholzer Euler path', 'O(E log E)', 'O(E)');

-- Example queries
-- SELECT * FROM problems WHERE category = 'Tree';
-- SELECT * FROM problems WHERE category = 'Graph' AND difficulty = 'Medium';
-- SELECT category, pattern, COUNT(*) AS total FROM problems GROUP BY category, pattern;
