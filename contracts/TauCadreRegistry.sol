// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

/// @title Tau Cadre Registry
/// @notice Register Tau cadres with doctrine and role, and vote if they are efficient or wasteful.
/// @dev Pure text-only contract. No funds, no owner, no external calls.

contract TauCadreRegistry {

    uint256 public constant MAX_TEXT_SIZE = 1000;

    struct Cadre {
        string cadreName;       // Name of the cadre
        string septName;        // Tau sept of origin
        string doctrine;        // Combat doctrine
        string signatureUnit;   // Key unit or asset
        string greaterGoodRole; // Role in the Greater Good
        address creator;        // Who registered it
        uint256 createdAt;      // Timestamp
        uint256 efficientVotes; // Votes marking it as efficient
        uint256 wastefulVotes;  // Votes marking it as wasteful
    }

    Cadre[] public cadres;

    mapping(uint256 => mapping(address => bool)) public hasVoted;
    mapping(uint256 => mapping(address => bool)) public voteIsEfficient;

    event CadreRegistered(
        uint256 indexed cadreId,
        string cadreName,
        string septName,
        address indexed creator
    );

    event CadreVoted(
        uint256 indexed cadreId,
        address indexed voter,
        bool efficient,
        uint256 newEfficientVotes,
        uint256 newWastefulVotes
    );

    /// @notice Constructor creates cadre 0 as a clear example.
    constructor() {
        cadres.push(
            Cadre({
                cadreName: "Example Cadre (Fill your own below)",
                septName: "Example Sept",
                doctrine: "Short description of how your cadre fights.",
                signatureUnit: "Your key unit or asset.",
                greaterGoodRole: "Explain the cadre's role in the Greater Good.",
                creator: address(0),
                createdAt: block.timestamp,
                efficientVotes: 0,
                wastefulVotes: 0
            })
        );
    }

    /// @notice Register a new Tau cadre.
    function registerCadre(
        string calldata cadreName,
        string calldata septName,
        string calldata doctrine,
        string calldata signatureUnit,
        string calldata greaterGoodRole
    ) external {
        require(bytes(cadreName).length > 0, "Cadre name required");
        require(bytes(cadreName).length <= MAX_TEXT_SIZE, "Cadre name too large");
        require(bytes(septName).length <= MAX_TEXT_SIZE, "Sept name too large");
        require(bytes(doctrine).length <= MAX_TEXT_SIZE, "Doctrine too large");
        require(bytes(signatureUnit).length <= MAX_TEXT_SIZE, "Signature unit too large");
        require(bytes(greaterGoodRole).length <= MAX_TEXT_SIZE, "Role too large");

        cadres.push(
            Cadre({
                cadreName: cadreName,
                septName: septName,
                doctrine: doctrine,
                signatureUnit: signatureUnit,
                greaterGoodRole: greaterGoodRole,
                creator: msg.sender,
                createdAt: block.timestamp,
                efficientVotes: 0,
                wastefulVotes: 0
            })
        );

        uint256 id = cadres.length - 1;

        emit CadreRegistered(
            id,
            cadres[id].cadreName,
            cadres[id].septName,
            cadres[id].creator
        );
    }

    /// @notice Vote if a cadre is efficient (true) or wasteful (false).
    function voteCadre(uint256 cadreId, bool efficient) external {
        require(cadreId < cadres.length, "Invalid cadre");
        require(!hasVoted[cadreId][msg.sender], "Already voted");

        hasVoted[cadreId][msg.sender] = true;
        voteIsEfficient[cadreId][msg.sender] = efficient;

        Cadre storage c = cadres[cadreId];

        if (efficient) {
            c.efficientVotes += 1;
        } else {
            c.wastefulVotes += 1;
        }

        emit CadreVoted(
            cadreId,
            msg.sender,
            efficient,
            c.efficientVotes,
            c.wastefulVotes
        );
    }

    /// @notice Total number of cadres (including example at index 0).
    function totalCadres() external view returns (uint256) {
        return cadres.length;
    }
}
