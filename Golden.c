#include <stdio.h>
#include <stdint.h>
#include "svdpi.h"

// Helper: MIPS Register File Mirror (optional, but good for tracking state)
uint32_t reg_mirror[32] = {0};

// Main DPI-C Function
// Arguments exactly match the Scoreboard import
int mips_golden_model(int inst, int pc, int qa, int qb, int mem_val) {
    
    // 1. Decode instruction parts 
    uint8_t  op   = (inst >> 26) & 0x3F;
    uint8_t  rs   = (inst >> 21) & 0x1F;
    uint8_t  rt   = (inst >> 16) & 0x1F;
    uint8_t  rd   = (inst >> 11) & 0x1F;
    uint8_t  sa   = (inst >> 6)  & 0x1F;
    uint8_t  func = inst & 0x3F;
    int16_t  imm  = inst & 0xFFFF; // Signed immediate
    uint32_t addr = inst & 0x3FFFFFF;

    uint32_t result = 0;

    // 2. Control Logic & ALU Simulation [cite: 9-31, 72-76]
    switch(op) {
        case 0x00: // R-TYPE Instructions [cite: 9-18]
            switch(func) {
                case 0x20: result = (uint32_t)qa + (uint32_t)qb; break; // ADD [cite: 11]
                case 0x22: result = (uint32_t)qa - (uint32_t)qb; break; // SUB [cite: 12]
                case 0x24: result = (uint32_t)qa & (uint32_t)qb; break; // AND [cite: 13]
                case 0x25: result = (uint32_t)qa | (uint32_t)qb; break; // OR  [cite: 14]
                case 0x26: result = (uint32_t)qa ^ (uint32_t)qb; break; // XOR [cite: 15]
                case 0x00: result = (uint32_t)qb << sa; break;          // SLL [cite: 16, 73]
                case 0x02: result = (uint32_t)qb >> sa; break;          // SRL [cite: 17, 75]
                case 0x03: result = (int32_t)qb >> sa;  break;          // SRA [cite: 18, 74]
                default:   result = 0;
            }
            break;

        case 0x08: // ADDI [cite: 19]
            result = (uint32_t)qa + (int32_t)imm; 
            break;

        case 0x0C: // ANDI [cite: 20]
            result = (uint32_t)qa & (uint16_t)imm; // Zero-extended imm
            break;

        case 0x0D: // ORI [cite: 21]
            result = (uint32_t)qa | (uint16_t)imm;
            break;

        case 0x0F: // LUI [cite: 29]
            result = (uint32_t)imm << 16;
            break;

        case 0x23: // LW (Load Word) [cite: 23]
            // Scoreboard ne humein 'mem_val' (dout_internal) bheja hai
            result = (uint32_t)mem_val; 
            break;
        
        case 0x03: // JAL [cite: 31]
            result = (uint32_t)pc + 4; // Return address [cite: 50]
            break;

        default:
            result = 0;
    }

    return (int)result;
}