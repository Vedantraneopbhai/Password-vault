// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title PasswordVault
 * @dev A simple password vault using Ethereum blockchain.
 *      Stores only password hashes, never plain-text passwords.
 *      Demonstrates one-way hashing and secure authentication.
 */
contract PasswordVault {
    // Mapping from user address to password hash
    mapping(address => bytes32) private passwordHashes;

    /**
     * @dev Registers a new user with a password hash.
     * @param passwordHash The hash of the user's password (bytes32).
     * Requirements:
     * - User must not be already registered.
     * - Only the user can register themselves.
     */
    function registerUser(bytes32 passwordHash) external {
        require(passwordHashes[msg.sender] == 0, "Already registered");
        passwordHashes[msg.sender] = passwordHash;
        // Note: Only the hash is stored, not the actual password.
    }

    /**
     * @dev Verifies if the input password is correct for the sender.
     * @param inputPassword The password entered by the user (plain text).
     * @return success True if password is correct, false otherwise.
     * Security:
     * - The input password is hashed and compared to the stored hash.
     * - No password is ever stored or revealed.
     */
    function verifyPassword(string memory inputPassword) external view returns (bool success) {
        // Hash the input password using keccak256 (Ethereum's standard hash function)
        bytes32 inputHash = keccak256(abi.encodePacked(inputPassword));
        // Compare with stored hash
        return (passwordHashes[msg.sender] == inputHash);
    }

    /**
     * @dev Checks if a user is registered.
     * @param user The address to check.
     * @return registered True if user is registered.
     */
    function isRegistered(address user) external view returns (bool registered) {
        return (passwordHashes[user] != 0);
    }
}
