pragma solidity 0.8.4;

import "../../ValidatorSet.sol";
import "../interface/IPledgeAgentMock.sol";

contract ValidatorSetMock is ValidatorSet {
    function updateTurnLength(uint256 newTurnLength) external onlyInit {
        require(newTurnLength > 0 && newTurnLength <= 9, "new turn length out of bounds");
        turnLength = newTurnLength;
    }
}
