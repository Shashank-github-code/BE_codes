// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.0; 
 
contract StudentData { 
 
    struct Student { 
        uint256 rollNo; 
        string name; 
        uint8 age; 
        string course; 
    } 
 
    Student[] public students; 
 
    event FallbackCalled(address sender, uint256 value, string message); 
 
    function addStudent(uint256 _rollNo, string memory _name, uint8 _age, string memory 
_course) public { 
        students.push(Student(_rollNo, _name, _age, _course)); 
    } 
 
    function getStudentCount() public view returns (uint256) { 
        return students.length; 
    } 
 
    function getStudent(uint256 index) public view returns (uint256, string memory, uint8, string 
memory) { 
        require(index < students.length, "Invalid index"); 
        Student memory s = students[index]; 
        return (s.rollNo, s.name, s.age, s.course); 
    } 
 
    fallback() external payable { 
        emit FallbackCalled(msg.sender, msg.value, "Fallback function triggered"); 
    } 
 
    receive() external payable {} 
}