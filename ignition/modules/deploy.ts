// This setup uses Hardhat Ignition to manage smart contract deployments.
// Learn more about it at https://hardhat.org/ignition

import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const DeployModule = buildModule("DeployModule", (m) => {
  const simpleA = m.contract("SimpleA");
  const simpleB = m.contract("SimpleB");

  return { simpleA, simpleB };
});

export default DeployModule;
