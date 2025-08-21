// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BuyMeBenz{
    // Message to receive
    event NewMemo(
        address indexed from,
        uint256 timestamp,
        string name,
        string message
    );

    // Message structure or Model
    struct Memo {
        address from;
        uint256 timestamp;
        string name;
        string message;
    }

    // ADDRESS OF CONTRACT OWNER
    address payable owner;

    // LIST OF MEMO RECIEVED
    Memo[] memos;

    constructor() {
        owner = payable(msg.sender);
    }

    function getMemos() public view returns(Memo[] memory) {
        return memos;
    }

    function buyBenz( string memory _name, string memory _message ) public payable {
        require(msg.value > 0, "You need to pay more than 0 WEI.");

        // TRANSFER MONEY TO OWNER
        owner.transfer(msg.value);

        // STORE MEMO {POST}
        memos.push(Memo(
            msg.sender,
            block.timestamp,
            _name,
            _message
        ));


        // EMIT MEMO EVENT
        emit NewMemo(
            msg.sender,
            block.timestamp,
            _name,
            _message
        );
    }
}