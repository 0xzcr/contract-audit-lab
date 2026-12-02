# contract-audit-lab

Solidity from the basics up, one contract per concept. Read each one, then look for the bugs, gas waste and safer patterns an auditor would flag.

| # | Contract | Concept |
|---|---|---|
| 01 | [Basics](./tutorial/01_Basics.sol) | state variables, constructor, getters |
| 02 | [DataTypes](./tutorial/02_DataTypes.sol) | value and reference types |
| 03 | [Functions](./tutorial/03_Functions.sol) | visibility, `view` / `pure`, returns |
| 04 | [MappingsAndStructs](./tutorial/04_MappingsAndStructs.sol) | mappings, structs, storage vs memory |
| 05 | [ControlFlow](./tutorial/05_ControlFlow.sol) | conditionals and loops |
| 06 | [ModifiersAndErrors](./tutorial/06_ModifiersAndErrors.sol) | modifiers, `require`, custom errors |
| 07 | [Inheritance](./tutorial/07_Inheritance.sol) | `virtual` / `override`, base contracts |
| 08 | [Payable](./tutorial/08_Payable.sol) | receiving and withdrawing Ether |

## Compile

All eight compile with solc 0.8.28. With Docker, no local toolchain is needed:

```bash
cd tutorial && docker run --rm -v "$PWD":/src ethereum/solc:0.8.28 --bin $(ls *.sol | sed "s|^|/src/|")
```

The compiler's two warnings are a good first audit exercise: functions in 06 and 07 could be marked `view` or `pure`.
