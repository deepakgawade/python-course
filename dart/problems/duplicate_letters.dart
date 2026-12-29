// Given a string s, remove duplicate letters so that every letter appears once and only once. The relative order of the letters that were not removed must be preserved. You must make sure your result is the smallest in lexicographical order among all possible results.

 

// Example 1:

// Input: s = "bcabc"
// Output: "abc"
// Example 2:

// Input: s = "cbacdcbc"
// Output: "acdb"
 

// Constraints:

// 1 <= s.length <= 104
// s consists of lowercase English letters.


String removeDuplicates(String s){
  Map<String, int> lastOccurance = {};
  
  for (int i=0; i<s.length; i++){
    lastOccurance[s[i]]=i;
  }
  print(lastOccurance);

  List<String> stack = [];

  for(int i=0; i<s.length; i++){

    String c=s[i];

    if(stack.contains(c)){
      continue;
    }

// stack.last.compareTo(c)>0 takes care of the lexicographical order and lastOccurance[stack.last]!>i takes care of the relative order of the letters that were not removed.

    while(stack.isNotEmpty && stack.last.compareTo(c)>0 && lastOccurance[stack.last]!>i){
      stack.removeLast();
    }

  stack.add(c);
  }

  return stack.join();
}

void main(){
  print(removeDuplicates("bcabc"));
  print(removeDuplicates("cbacdcbc"));
}