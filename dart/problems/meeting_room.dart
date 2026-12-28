

// The Meeting Rooms I problem asks whether a single person can attend all given meetings without any time conflicts.

// Problem Statement

// Given an array of meeting time intervals where intervals[i] = [start_i, end_i], determine if a person could attend all meetings.
// • Overlap rule: Two meetings overlap if one starts strictly before the other ends (next_start < current_end).
// • Boundary case: If one meeting ends at the exact same time another starts (e.g., [0, 8] and [8, 10]), they do not conflict.


// Examples

// • Example 1:
// 	• Input: intervals = [[0, 30], [5, 10], [15, 20]]
// 	• Output: false
// 	• Explanation: [0, 30] overlaps with both [5, 10] and [15, 20].
// • Example 2:
// 	• Input: intervals = [[7, 10], [2, 4]]
// 	• Output: true
// 	• Explanation: The meetings do not overlap.

bool canAttendAllMeetings(List<List<int>> intervals){
  
  intervals.sort((a,b) => a[0].compareTo(b[0]));

  for (int i=0; i<intervals.length-1; i++){
    if (intervals[i][1] > intervals[i+1][0]){
      return false;
    }
  }
  return true;
}

// Meeting Rooms II (LeetCode 253) asks for the minimum number of conference rooms required to schedule a given list of meeting time intervals without any conflicts.

// Problem Statement

// Given an array of meeting time intervals intervals where intervals[i] = [start_i, end_i], return the minimum number of conference rooms required.
// • Non-overlapping boundary: If one meeting ends at time t and another starts at time t (e.g., [0, 8] and [8, 10]), they do not conflict and can share the same room.
// • Goal: Find the maximum number of meetings happening at the exact same time.

int minMeetingRooms(List<List<int>> intervals){
  
  intervals.sort((a,b) => a[0].compareTo(b[0]));


int rooms = 1;
  for (int i=0; i<intervals.length-1; i++){
    if (intervals[i][1] >intervals[i+1][0]){
      rooms++;
    }
  }
  return rooms;
}




void main(){
  List<List<int>> intervals1 = [[0, 30], [5, 10], [15, 20]];
  List<List<int>> intervals2 = [[7, 10], [2, 4], [2, 3]];
  List<List<int>> intervals3 = [[0, 8], [8, 10]];

  print(canAttendAllMeetings(intervals1)); // Output: false
  print(canAttendAllMeetings(intervals2)); // Output: true
  print(canAttendAllMeetings(intervals3)); // Output: true

  print(minMeetingRooms(intervals1)); // Output: 2
  print(minMeetingRooms(intervals2)); // Output: 1
  print(minMeetingRooms(intervals3)); // Output: 1
}