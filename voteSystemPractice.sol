// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

contract Vote{
    uint256 poolCount;

    mapping(uint256 => Pool) pools;
    mapping(uint256 => mapping(address => bool)) hasVoted;
    mapping(string => bool) titleIsExist;
    mapping(uint256 => mapping(string => bool)) candidateIsExist;
    mapping(uint256 => bool) poolIsExist;

    struct Candidate{
        string name;
        uint256 votes;
    }

    struct Pool {
        address creator;
        string title;
        uint256 endTime;
        Candidate[] candidates;
    }
    //투표 풀 생성
    function createPool(string calldata _title, uint256 _duration) external returns(uint256) {
        //존재하는 풀 이름인지 확인
        require(!titleIsExist[_title], "This title is already creadted");
        poolCount++;
        titleIsExist[_title] = true;
        poolIsExist[poolCount] = true;

        Pool storage p = pools[poolCount];
        p.title = _title;
        p.endTime = block.timestamp + _duration;
        p.creator = msg.sender;

        return poolCount;
    }
    //후보자 등록 함수
    function addCandidate(uint256 _poolId, string calldata _name) external returns(uint256) {
        //이미 등록된 후보인지 확인
        require(poolIsExist[_poolId], "The pool is nowhere");
        require(!candidateIsExist[_poolId][_name], "The candidate is already exist");
        Pool storage p = pools[_poolId];
        p.candidates.push(
            Candidate({
                name: _name,
                votes: 0
            })
        );
        candidateIsExist[_poolId][_name] = true;

        return p.candidates.length - 1;
    }
    //투표 함수
    function vote(uint256 _poolId, uint256 _candidateId) external {
        require(!hasVoted[_poolId][msg.sender], "You are already voted");
        
        Pool storage p = pools[_poolId];
        p.candidates[_candidateId].votes++;
        hasVoted[_poolId][msg.sender] = true;
    }
    //투표 풀 조회 함수
    function getPool(uint256 _poolId) view external returns (
        address creator,
        string memory title,
        uint256 endTime, 
        Candidate[] memory candidates
    ) {
        //조회하려는 풀이 존재하는 풀인지 확인
        require(poolIsExist[_poolId], "The pool is nowhere");
        Pool storage p = pools[_poolId];

        creator = p.creator;
        title = p.title;
        endTime = p.endTime;
        candidates = p.candidates;

    }
}