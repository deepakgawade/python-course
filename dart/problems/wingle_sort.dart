// The Wiggle Sort problem asks you to reorder an unsorted array of integers in-place so that the elements alternate in a wave-like pattern of peaks and valleys.
// There are two common versions of this coding interview question on LeetCode:

// 1. Wiggle Sort I (Non-Strict Inequalities)

// Problem Statement:
// Given an integer array nums, reorder it in-place such that nums[0] <= nums[1] >= nums[2] <= nums[3].... You may assume the input array always has a valid answer.
// • Example:
// 	• Input: nums = [3, 5, 2, 1, 6, 4]
// 	• Output: [3, 5, 1, 6, 2, 4] (Because 3 <= 5 >= 1 <= 6 >= 2 <= 4)
//this problem can have multiple solutions, based on the order we plan to sort the array, we can have different outputs.

void wiggleSort(List<int> nums) {
  for (int i=0; i<nums.length-1; i++){
    if (i%2==0){
      if (nums[i]> nums[i+1]){
        final temp = nums[i];
        nums[i]=nums[i+1];
        nums[i+1]=temp;
      }
    }else{
        if (nums[i]<nums[i+1]){
          final temp = nums[i+1];
          nums[i+1]=nums[i];
          nums[i]=temp;
        }
      }
  }
  print(nums);
}

void wingleSortStrict(List<int> nums){
  nums.sort();

  List<int> smallhalf = nums.sublist(0, (nums.length+1)~/2);
  List<int> largehalf = nums.sublist((nums.length+1)~/2);

  //reverse so that duplicates are moved from their places and we can get a strict inequality
  smallhalf = smallhalf.reversed.toList();
  largehalf = largehalf.reversed.toList();

  // Interleave the two halves
  for (int i = 0; i<largehalf.length; i++){
    nums[2*i] = smallhalf[i];
    nums[2*i + 1] = largehalf[i];
  }

  print(nums);
}

void main(){
  List<int> nums1 = [3, 5, 2, 1, 6, 4];
  List<int> nums2 = [1, 3, 2, 2, 3, 1];

  wiggleSort(nums1); // Output: [3, 5, 1, 6, 2, 4]
  wiggleSort(nums2); // Output: [1, 3, 2, 3, 1, 2]
  wingleSortStrict(nums2); // Output: [1, 2, 3, 4, 5, 6]
}