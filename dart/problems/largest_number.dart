// 179. Largest Number
// Medium
// Topics
// premium lock icon
// Companies
// Given a list of non-negative integers nums, arrange them such that they form the largest number and return it.

// Since the result may be very large, so you need to return a string instead of an integer.

 

// Example 1:

// Input: nums = [10,2]
// Output: "210"
// Example 2:

// Input: nums = [3,30,34,5,9]
// Output: "9534330"

bool isBigger(String a, String b){
  for(int i=0; i<a.length; i++){
    if(a.codeUnitAt(i) != b.codeUnitAt(i)){
      return a.codeUnitAt(i)> b.codeUnitAt(i);
    }
  }
  return false;
}
//we need to use buble sort sort to sort the array in descending order
String largestNumber(List<int> nums){

  final strs = nums.map((e) => e.toString()).toList();

  for (int i=0; i<strs.length; i++){
    for(int j=0; j<strs.length-1-i;j++){

      final a = strs[j];
      final b = strs[j+1];

      if (isBigger(b+a, a+b)){
        strs[j]=b;
        strs[j+1]=a;
      }
    }
  }
  return strs.join('');

}

void main(){
  List<int> nums1 = [10,2];
  List<int> nums2 = [3,30,34,5,9];

  print(largestNumber(nums1)); // Output: "210"
  print(largestNumber(nums2)); // Output: "9534330"
}