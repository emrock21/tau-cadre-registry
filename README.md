# Tau Cadre Registry

On-chain registry for Tau battle cadres.  
Users register cadres with doctrine and role in the Greater Good, and others vote if they are **efficient** or **wasteful**.

This project is purely textual and non-financial.

---

## Contract

Deployed and verified on Base:

`0x17891f7740a8af1060ee916201f114d757e689d1`

Main file: `contracts/TauCadreRegistry.sol`

---

## Data model

Each `Cadre` has:

- `cadreName` – Cadre name  
- `septName` – Tau sept of origin  
- `doctrine` – How the cadre fights  
- `signatureUnit` – Key unit or asset  
- `greaterGoodRole` – Role in the Greater Good  
- `creator` – Address that registered it  
- `createdAt` – Timestamp  
- `efficientVotes` – Votes marking it as efficient  
- `wastefulVotes` – Votes marking it as wasteful  

Index **0** is a built-in example created in the constructor and serves as a template.

---

## Main functions

- `registerCadre(string cadreName, string septName, string doctrine, string signatureUnit, string greaterGoodRole)`  
- `voteCadre(uint256 cadreId, bool efficient)`  
- `totalCadres()`  
- `cadres(uint256)`  

`efficient = true` → Efficient  
`efficient = false` → Wasteful

---

## Example calls

Register:

```solidity
registerCadre(
  "Fire Cadre Ember",
  "T'au",
  "Focused fire.",
  "Fire Warriors.",
  "Hold the line."
);
