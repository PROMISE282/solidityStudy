// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

contract Auction{
    address public immutable owner;
    address public highestBidder;
    address public previousBidder;

    bool public closed;

    event NewBidder(address indexed newBidder, uint256 newBid);
    event AuctionClosed(address winner, uint winAmount);

    uint256 public highestBidAmount;
    uint256 public previousBidAmount;

    modifier onlyOwner(){
        require(msg.sender == owner, "You do not have admin.");
        _;
    }

    modifier isClosed(){
        require(!closed, "The auction has already closed.");
        _;
    }
    
    constructor(){
        owner=msg.sender;
    }

    function bid() external payable isClosed{
        require(msg.value > highestBidAmount, "Bid too low");

        require(msg.sender != highestBidder, "You are already the highestBidder now.");

        previousBidder = highestBidder;
        previousBidAmount = highestBidAmount;

        highestBidAmount = msg.value;
        highestBidder = msg.sender;

        if(highestBidAmount != 0){
            (bool success, ) = payable(highestBidder).call{value:highestBidAmount}("");

            require(success, "Refund failed");
        }

        emit NewBidder(highestBidder, highestBidAmount);
    }

    function closeAuction() external onlyOwner isClosed{
        closed = true;

        emit AuctionClosed(highestBidder, highestBidAmount);
    }
}