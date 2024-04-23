require("@nomiclabs/hardhat-ethers");
require("@nomicfoundation/hardhat-chai-matchers");

/**
 * @type import('hardhat/config').HardhatUserConfig
 */
module.exports = {
  solidity: {
    version: "0.8.19",
    settings: {
      optimizer: {
        enabled: true,
        runs: 10000000,
        details: {
          // Yul-specific optimizations
          yul: true,
          yulDetails: {
            stackAllocation: true,
          },
        },
      },
    },
  },
};
