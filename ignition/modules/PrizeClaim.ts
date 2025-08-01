// This setup uses Hardhat Ignition to manage smart contract deployments.
// Learn more about it at https://hardhat.org/ignition

import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";
import { parseEther } from "ethers";

const PrizeClaimModule = buildModule("PrizeClaimModule", (m) => {
  const pointingAddress = m.getParameter("pointingContractAddress", "0x71f4c1d6a21De044f7017F8922F62bAF46653d22");

  const prizeClaim = m.contract("PrizeClaim", [pointingAddress], {
    value: parseEther("0.01"),
  });

  return { prizeClaim };
});

export default PrizeClaimModule;
