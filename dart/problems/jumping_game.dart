// You are given an integer array nums. You start at the first index (0), and each element represents your maximum jump length at that position. Return true if you can reach the last index, or false otherwise.
// • Example 1: nums = [2, 3, 1, 1, 4] → true (Jump 1 step from index 0 to 1, then 3 steps to the last index).
// • Example 2: nums = [3, 2, 1, 0, 4] → false (You will always land on index 3, whose max jump is 0).
import 'dart:math';

int totalJumps( List<int> arr){

  int jumps = 0;
  int currentEnd = 0;
  int farthest = 0;

  for(int i =0; i< arr.length-1; i++){

    farthest = max(farthest , i + arr[i]);

    if(i==currentEnd){
        if (farthest == i) {
          return -1; // Cannot move forward
        }
        jumps++;

        currentEnd = farthest;

        if (currentEnd >= arr.length - 1){
          break;
        }
    }

  }

  return jumps;
}

void main(){

  List<int> nums1 = [2, 3, 1, 1, 4];
  List<int> nums2 = [3, 2, 1, 0, 4];
  List<int> nums3 = [4,4,2,1,4,4,1,2];
  List<int> nums4 = [2,4,1,3,2,1,1];
  List<int> nums5 = [3,2,1,0,4];

  print(totalJumps(nums1)); // Output: true
  print(totalJumps(nums2)); // Output: false
  print(totalJumps(nums3)); // Output: true
  print(totalJumps(nums4)); // Output: true
  print(totalJumps(nums5)); // Output: false

}