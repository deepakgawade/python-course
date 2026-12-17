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



