// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

contract todolist{
    string[] public todos;
    string[] public todosComplete;

    mapping(string => bool) public completes;
    mapping(string => bool) public exist;

    function todoAdd(string calldata add) external {
        require(!exist[add], "already added item");

        todos.push(add);
        exist[add] = true;
    }

    function viewAll() external view returns(string[] memory){
        return todos;
    }

    function viewComplete() external view returns(string[] memory){
        return todosComplete;
    }

    function todoComplete(string calldata complete) external{
        require(exist[complete], "no match item");

        completes[complete] = true;
        todosComplete.push(complete);
    }
}