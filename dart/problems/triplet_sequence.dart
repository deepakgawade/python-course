// You are given an integer array nums.

// Return true if there exists a triple of indices (i, j, k) such that i < j < k and nums[i] < nums[j] < nums[k]. If no such indices exists, return false.

 

// Example 1:

// Input: nums = [1,2,3,4,5]
// Output: true
// Explanation: Any triplet where i < j < k is valid.
// Example 2:

// Input: nums = [5,4,3,2,1]
// Output: false
// Explanation: No triplet exists.
// Example 3:

// Input: nums = [2,1,5,0,4,6]
// Output: true
// Explanation: One of the valid triplet is (1, 4, 5), because nums[1] == 1 < nums[4] == 4 < nums[5] == 6.


bool increasingTriplet(List<int> nums){
  int k=0;
  for(int i=0; i<nums.length-1;i++){
     if(nums[i]<nums[i+1]){
      k++;
     }else{
      k=0;
     }

     if (k==2){
      print(i);
      return true;
     }
  } 
  return false;
}

void main(){
  List<int> nums1 = [1,2,3,4,5];
  List<int> nums2 = [5,4,3,2,1];
  List<int> nums3 = [2,1,5,0,4,6];

  print(increasingTriplet(nums1)); // Output: true
  print(increasingTriplet(nums2)); // Output: false
  print(increasingTriplet(nums3)); // Output: true
}