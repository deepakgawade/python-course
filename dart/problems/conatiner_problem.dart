

// You are given an integer array height of length n. There are n vertical lines drawn such that the two endpoints of the ith line are (i, 0) and (i, height[i]).

// Find two lines that together with the x-axis form a container, such that the container contains the most water.

// Return the maximum amount of water a container can store.

// Notice that you may not slant the container.

// Input: height = [1,8,6,2,5,4,8,3,7]
// Output: 49
// Explanation: The above vertical lines are represented by array [1,8,6,2,5,4,8,3,7]. In this case, the max area of water (blue section) the container can contain is 49.
// Example 2:

// Input: height = [1,1]
// Output: 1
import "dart:math";
void main(){

  List<int> height1 = [1,8,6,2,5,4,8,3,7];
  List<int> height2 = [1,1];
  List<int> height3 = [4,3,2,1,4];
  List<int> height4 = [1,2,1];

  print(maxArea(height1)); // Output: 49
  print(maxArea(height2)); // Output: 1
  print(maxArea(height3)); // Output: 16
  print(maxArea(height4)); // Output: 2

}
int maxArea(List<int> height){

  int area = 0;
  int left = 0;
  int right = height.length-1;
  

  while(left<right){
    int minHeight = min (height[left], height[right]);
    int width = right -left;

    area = max(area, minHeight* width);

    if (height[left]<height[right]){
      left++;
    }else{
      right--;
    }


  }

  print("area: ${area}, left: ${left}, right: ${right}");
  return area;
}

