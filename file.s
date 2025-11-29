# struct cpu {  8 size
#   int id;             0 offset
#   short cores[2];     4 offset
# };

# struct serverRoom {  16 size
#   char *model;           0 offset
#   struct cpu node;       4 offset
#   struct cpu *next;      12 offset
# };

# typedef char* (*bootstrapScript)(struct cpu*);

# bootstrapScript GetSetupScript(char* model);
# struct cpu **SetupServers(struct cpu *server, bootstrapScript script);

# struct cpu **CreateComputerLab(short *roomNumber, struct serverRoom *servers)
# {
#   roomNumber[*roomNumber] = 0;
#   if (servers[2].node.id > 3)
#     servers += ((struct cpu *) (servers->next[0].cores))->id;
#   bootstrapScript localScript = GetSetupScript(servers[0].model);
#   return SetupServers((struct cpu *)&servers, localScript);
# }

.text


# struct serverRoom *servers    4 offset
# short *roomNumber             0 offset
CreateComputerLab:

# roomNumber[*roomNumber] = 0;
lw a0, 0(sp) # roomNumber 
lh a1, 0(a0) # *roomNumber 

li t0, 2
mul a1, a1, t0

add a0, a0, a1 #oomNumber[*roomNumber]
sh x0, 0(a0)

# if (servers[2].node.id > 3)

lw a0, 4(sp) # servers

addi a0, a0, 32 # servers[2]

addi a0, a0, 4 # servers[2].node

lw a1, 0(a0) # servers[2].node.id

li a2, 3

ble a1, a2, not_condition

#     servers += ((struct cpu *) (servers->next[0].cores))->id;
lw a0, 4(sp) # servers

lw a0, 12(a0) #servers->next (cpu* next)

addi a0, a0, 4 #(struct cpu *) (servers->next[0].cores)

lw a0, 0(a0) # ((struct cpu *) (servers->next[0].cores))->id;

lw a1, 4(sp) # servers

li t0, 16
mul a0, a0, t0

add a1, a1, a0

sw a1, 4(sp) # save that new value in server


not_condition:

#   bootstrapScript localScript = GetSetupScript(servers[0].model);

addi sp, sp, -4 # space for local pointer

lw a0, 8(sp) # server
lw a0, 0(a0) # servers[0].model

addi sp, sp, -4
sw ra, 0(sp)

addi sp, sp, -4
sw a0, 0(sp)

call GetSetupScript
lw ra, 4(sp)
addi sp, sp, 8

sw a0, 0(sp) # save it on local variable

#   return SetupServers((struct cpu *)&servers, localScript);

addi a1, sp, 8 # &servers
lw a2, 0(sp) # localscript

addi sp, sp, -4
sw ra, 0(sp)

addi sp, sp, -8
sw a1, 0(sp)
sw a2, 4(sp)

call SetupServers
lw ra, 8(sp)
addi sp, sp, 12

addi sp, sp, 4
ret

GetSetupScript:
ret

SetupServers:
ret