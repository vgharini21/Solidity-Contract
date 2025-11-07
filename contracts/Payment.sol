// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// 🧩 Assignment: Payment Smart Contract Deployment
// -------------------------------------------------------------
// Implement and deploy the following smart contract on the
// **Sepolia Testnet** using Remix or Brownie.
//
// ✅ Instructions:
//   1. Complete the `pay()` function as described in comments.
//   2. Deploy your contract on the **Sepolia network**.
//   3. Verify your contract on **Sepolia Etherscan**.
//   4. Submit only your **verified contract address**.
//
// =============================================================
// 🧑‍💻 Student Info
// Name: Harini Vinu
// Email: hv2179 [at] nyu.edu
// verified contract address on Sepolia: vgharini02@gmail.com
// =============================================================

contract Payment {
    /// @notice Custom errors for gas-efficient reverts
    error InvalidAddress();
    error InvalidAmount();
    error TransferFailed();

    /// @notice Emitted when ETH is sent successfully
    event Paid(address indexed to, address indexed from, uint256 amount);

    /**
     * @notice Transfer ETH to the recipient
     * @param to The address receiving ETH
     *
     * Requirements:
     *  - `to` cannot be the zero address
     *  - `msg.value` must be greater than zero
     *  - Transfer must succeed, else revert
     *
     * Steps:
     *  1. Validate recipient and amount.
     *  2. Use `call{value: msg.value}("")` to send ETH.
     *  3. Revert if transfer fails.
     *  4. Emit the `Paid` event.
     */
    function pay(address to) external payable {
        if (to == address(0)) revert InvalidAddress();
        if (msg.value == 0) revert InvalidAmount();

        (bool success, ) = payable(to).call{value: msg.value}("");
        if (!success) revert TransferFailed();

        emit Paid(to, msg.sender, msg.value);
    }
}
