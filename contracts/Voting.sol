// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract Voting {
    struct Proposal {
        address author;
        string name;
        uint256 votecount;
        uint256 timestamp;
    }
    Proposal[] public proposals;

    mapping(address => bool) public hasVoted;

    event ProposalCreated(uint256 proposalId, string name, address author);
    event Voted(uint256 proposalId, address voter);

    function createProposal(string memory _name) public {
        require(bytes(_name).length > 0, "Nama tidak bisa kosong");
        proposals.push(
            Proposal({
                author: msg.sender,
                name: _name,
                votecount: 0,
                timestamp: block.timestamp
            })
        );
        emit ProposalCreated(proposals.length - 1, _name, msg.sender);
    }

    function vote(uint256 _proposalId) public {
        require(_proposalId < proposals.length, "Proposal Tidak Valid");
        require(!hasVoted[msg.sender], "Anda sudah memilih!");
        proposals[_proposalId].votecount += 1;
        hasVoted[msg.sender] = true;
        emit Voted(_proposalId, msg.sender);
    }

    function getProposals() public view returns (Proposal[] memory) {
        return proposals;
    }
}
