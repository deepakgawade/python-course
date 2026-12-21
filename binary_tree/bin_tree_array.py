from collections import deque

class Node:
    def __init__(self, value, left=None, right=None):
        self.value = value
        self.left = left
        self.right = right  


def build_tree_from_array(arr, i=0, depth=0):
    print(" " * depth + f"i={i}")
    if i >= len(arr) or arr[i] is None:
        print(" "* depth + "->None")
        return None
    return Node(arr[i], build_tree_from_array(arr, 2*i+1, depth+1), build_tree_from_array(arr, 2*i+2, depth+1))



def all_traversal(root):
    pre, ino, post =[],[],[]

    stack = [[root, 1]]

    while stack:
        top = stack[-1]
        node, state =  top
        if state == 1:
            pre.append(node.value)
            top[1] = 2
            if node.left: stack.append([node.left, 1])
        elif state == 2:
            ino.append(node.value)
            top[1] = 3 
            if node.right: stack.append([node.right, 1])
        else:
            post.append(node.value)
            stack.pop()
    print(f"preorder: ", pre)
    print(f"inorder: ", ino)
    print(f"postorder: ", post)

def level_order(root):
    if not root:
        return []
    res, q = [], deque([root])
    while q:
        level = []
        for _ in range(len(q)):
            n = q.popleft()
            level.append(n.value)
            if n.left:q.append(n.left)
            if n.right:q.append(n.right)
        res.append(level)

    return res 

def inorder(root, out):
    if not root:
        return 
    inorder(root.left, out)
    out.append(root.value)
    inorder(root.right, out)

def postorder(root, out):
    if not root:
        return
    postorder(root.left,out)
    postorder(root.right, out)
    out.append(root.value)


def preorder(root, out):
    if not root:
        return
    out.append(root.value)
    preorder(root.left, out)
    preorder(root.right,out)

def insert(root, value):
    if not root:
        return Node(value)
    if value < root.value:
        root.left = insert(root.left, value)
    else:
        root.right = insert(root.right, value)
    return root


def build_bst(arr):
    root = None
    for v in arr:
        root = insert(root, v)
    return root

def kth_smallest(root, k):
    out=[]
    inorder(root, out)
    return out[k-1]
#instead of running through whole tree we can stop as soon we find the index

def kth__smallest(root, k):
    stack, curr = [], root

    while curr or stack:
        while curr:
            stack.append(curr)
            curr = curr.left
        curr = stack.pop()
        k-=1
        if k==0:
            return curr.value
        curr = curr.right

# max depth of a tree
# when we need to find first about children we can use postorder using recursion.

def max_depth(root):
    if not root:
        return 0

    left = max_depth(root.left)
    right = max_depth(root.right)

    return  1 + max(left,right)


def max_depth_iterative(root):
    if not root:
        return 0
    q = deque([root])
    depth = 0
    while q:
        for _ in range(len(q)):
            node = q.popleft()
            if node.left : q.append(node.left)
            if node.right: q.append(node.right)
        depth +=1
    return depth
        

#check if the two tree are same or not:
def is_same_tree(root1, root2):
    if not root1 and not root2:
        return True
    if not root1 or not root2:
        return False
    if root1.value != root2.value:
        return False
    return is_same_tree(root1.left, root2.left) and is_same_tree(root1.right, root2.right)

#same problem can be solved using iterative approach as well using stack or queue.

def is_same_tree_iterative(root1, root2):
    stack =  [[root1,root2]]
    while stack:
        node1, node2 = stack.pop()
        if not node1 and not node2:
            continue
        if not node1 or not node2:
            return False
        if node1.value != node2.value:
            return False
        stack.append([node1.left, node2.left])
        stack.append([node1.right, node2.right]) 
    return True




if __name__ == "__main__":
    arr = [1,2,3,4,5,6,7,8,9]
    
    root = build_tree_from_array(arr)
    print(level_order(root))  # Output: [[1], [2, 3], [4, 5, 6]]
    out = []
    inorder(root, out)
    print(f"inorder trvaersal result:", out)
    out =[]
    preorder(root, out)
    print(f"preorder traversal result:", out)
    out = []
    postorder(root, out)
    print(f"postorder traversal result:", out)

    all_traversal(root)

    arr1 = [5,3,7,2,4,6,8]

    root_bst = build_bst(arr1)

    out =[]
    inorder(root_bst, out)
    print(f"bst inorder trvaersal result:", out)
    k=4
    # number = kth_smallest(root_bst,k)
    # print(f"{k}th  result:", number)

    number = kth__smallest(root_bst,k)
    print(f"{k}th  result:", number)

    arr2 = [5,3,7,2,4,6,8]
    root2=build_tree_from_array(arr2)

    arr3 = [5,3,7,2,4,6,8, 10]
    root3=build_tree_from_array(arr3)

    print(f"root2 and root3 are same:", is_same_tree(root2, root3))


    print(f"root2 and root3 are same:", is_same_tree_iterative(root2, root3))
    print (f"max depth of tree:", max_depth(root3))



