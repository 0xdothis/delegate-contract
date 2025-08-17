// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

// Uncomment this line to use console.log
// import "hardhat/console.sol";

contract SimpleB {
    // A contract to pratice call and delegate call;
    address caller;

    uint256 calculatedResult;

    event AddValue(uint256 a, uint256 b, address caller);

    function add(uint256 _a, uint256 _b) external returns (uint256) {
        calculatedResult = _a + _b;

        caller = msg.sender;

        emit AddValue(_a, _b, msg.sender);

        return calculatedResult;
    }

    function get_caller() external view returns (address _addy) {
        _addy = caller;
    }

    function get_result() external view returns (uint256 _result) {
        _result = calculatedResult;
    }
}
