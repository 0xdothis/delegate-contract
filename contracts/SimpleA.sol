// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

// Uncomment this line to use console.log
// import "hardhat/console.sol";

contract SimpleA {
    // A contract to pratice call and delegate call;

    address caller;

    uint256 calculatedResult;

    event AddWithDelegateCall(uint256 a, uint256 b, address indexed add, bool success);
    event AddWithCall(uint256 a, uint256 b, address indexed add, bool success);

    function addNumberWithDelegateCall(address contractAddress, uint256 _a, uint256 _b)
        external
        payable
        returns (uint256)
    {
        (bool success, bytes memory result) =
            contractAddress.delegatecall(abi.encodeWithSignature("add(uint256,uint256)", _a, _b));

        if (!success) {
            revert("DelegateCall failed");
        }

        emit AddWithDelegateCall(_a, _b, msg.sender, success);

        return (abi.decode(result, (uint256)));
    }

    function addNumberWithCall(address contractAddress, uint256 _a, uint256 _b) external payable returns (uint256) {
        (bool success, bytes memory result) =
            contractAddress.call(abi.encodeWithSignature("add(uint256,uint256)", _a, _b));

        if (!success) {
            revert("Call failed");
        }

        emit AddWithCall(_a, _b, msg.sender, success);

        return (abi.decode(result, (uint256)));
    }

    receive() external payable {}

    fallback() external payable {}
}
