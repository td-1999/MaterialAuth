MaterialAuth

MaterialAuth is a decentralized IP protection smart contract built on Clarity that enables mechanical designers, engineers, and innovators to timestamp and immutably store design files, CAD models, and engineering specifications with cryptographic proof of creation.

 Features

 Immutable Design Registration: Store design metadata with automatic timestamp verification using block height
 IPFS Integration Ready: Support for IPFS hash storage to link onchain records with decentralized file storage
 Creator Authentication: Verify design ownership and establish prior art claims
 Timestamp Proof: Cryptographic proof of when a design was created and registered
 Secure Error Handling: Comprehensive error constants and validation
 ReadOnly Verification: Public functions to retrieve and verify design records without modification

 Smart Contract Functions

 Public Functions

registerdesign(title, ipfshash, filetype, description)
 Registers a new design with metadata and creates timestamp proof
 Returns design ID on success
 Input validation ensures all required fields are nonempty
 Timestamp set to current block height for immutable record

 ReadOnly Functions

getdesign(designid)
 Retrieves complete design record by ID
 Returns creator, title, IPFS hash, file type, timestamp, description, and verification status

iscreator(designid, user)
 Verifies if a principal is the creator of a specific design
 Returns boolean for ownership verification

getdesigncount()
 Returns total number of registered designs
 Useful for UI pagination and analytics

getdesigntimestamp(designid)
 Retrieves the registration timestamp (block height) of a design
 Establishes proof of creation date

 Error Codes

 u1001: Unauthorized access
 u1002: Design not found
 u1003: Invalid input (empty fields)

 Data Structure

Each design record contains:

{
  creator: principal,          // Design creator's wallet address
  title: stringutf8 256,      // Design title
  ipfshash: stringutf8 256,  // IPFS hash for file storage
  filetype: stringutf8 64,   // File type (CAD, PDF, etc.)
  timestamp: uint,             // Block height proof of creation
  description: stringutf8 512,// Detailed design description
  verified: bool               // Verification status
}


 Getting Started

 Prerequisites
 Clarinet CLI installed
 Clarity development environment set up

 Installation

bash
clarinet new MaterialAuth
cd MaterialAuth
 Copy the contract code to contracts/MaterialAuth.clar
clarinet check


 Running Tests

bash
clarinet test


 Deployment

For local testing:
bash
clarinet integrate


For mainnet/testnet deployment, use the Clarinet deployment tools.

 Usage Example

 Register a Design
clarity
(contractcall? .MaterialAuth 
  registerdesign
  u"My CAD Model"
  u"QmXxxx..."
  u"STEP"
  u"Complete engineering specification for mechanical component"
)


 Retrieve Design Information
clarity
(contractcall? .MaterialAuth getdesign u0)


 Verify Creator
clarity
(contractcall? .MaterialAuth iscreator u0 'SP2XJFX8MSMT1M2YQZ8FQXQ9JZV1V3Z7Z7Z')


 Security Considerations

 All designs are immutable once registered
 Creator identity is cryptographically verified via transaction sender
 IPFS hashes should be validated before relying on external file content
 Timestamp proof is based on block height, ensuring networkwide consensus
 UTF8 string length limits prevent overflow attacks

 Use Cases

 Prior Art Documentation: Establish proof of creation date for patent applications
 Design Licensing: Create transparent record of intellectual property ownership
 Inventor Attribution: Maintain immutable credits for multiparty design collaborations
 Design Archiving: Permanent record of engineering specifications and iterations
 Compliance & Audit: Meet regulatory requirements for design documentation

 License

Licensed by MIT 

 Contributing

Contributions welcome. Please ensure all changes pass clarinet check and include comprehensive tests.

 Support

For issues or feature requests, open an issue in the repository
