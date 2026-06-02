// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

contract Vote{
    string[] public people;

    mapping(string => uint) public votes;
    mapping(string => bool) public exsiter;

    event Voted(address indexed voter, string to);

    function getRegister(string calldata person) external{
        require(!exsiter[person], "there is person");

        exsiter[person] = true;
        people.push(person);
    }

    function vote_to(string calldata to) external{
        require(exsiter[to], "no match person");

        votes[to] += 1;

        emit Voted(msg.sender, to);
    }

    function vote_view(string calldata who) external view returns(uint){
        require(exsiter[who], "no match person");

        return votes[who];
    }

    function get_all() external view returns(string[] memory){
        return people;
    }
    
    function get_top() external view returns(string memory){
        require(people.length > 0, "no person");

        string memory first = people[0];

        for(uint i=1; i < people.length; i++){
            if(votes[people[i]] > votes[first]){
                first = people[i];
            }
        }

        return first;
    }
}