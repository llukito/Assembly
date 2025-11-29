# typedef struct {  14 size
#     char *name;          0 offset
#     short freeCredits;   4 offset
#     short *grades;       6 offset
#     short (*addScores)(void *scores, int n);   10 offset
# } Student;

# typedef struct { 12 size
#     char *name;             0 offset
#     short credits;          4 offset
#     short studentsNumber;   6 offset
#     Student **students;     8 offset
# } Course;

# short studentScore(Course *course, int studentIndex, int defaultScore) {
#     int result = 0;
#     short scores[4];

#     if (((Student *)(course->students[studentIndex]->name))->addScores((void *)scores, 4) >= 40) {
#         result += scores[0] * course->credits;
#     } else {
#         result = defaultScore;
#     }

#     return result;
# }


.text

# int defaultScore   20 offset
# int studentIndex   16 offset
# Course* course     12 offset
studentScore:

addi sp, sp, -12 # for local variables
sw x0, 8(sp)

#((Student *)(course->students[studentIndex]->name))->addScores((void *)scores, 4) >= 40)

# (Student *)(course->students[studentIndex]->name)
lw a0, 12(sp) #course

lw a0, 8(a0) #course->students

lw a1, 16(sp) # studentIndex
li t0, 4
mul a1, a1, t0

addi a0, a0, a1 # pointer to course->students[studentIndex]

lw a2, 0(a0)

lw a0, 0(a2) # course->students[studentIndex]->name

lw a0, 10(a0) #((Student *)(course->students[studentIndex]->name))->addScores

mv a1, sp #(void *)scores

li a2, 4 # 4 in a2

addi sp, sp, -4
sw ra, 0(sp)

addi sp, sp, -8
sw a1, 0(sp)
sw a2, 4(sp)

jalr a0
lw ra, 8(sp)
addi sp, sp, 12

# have short result in a0
li a1, 40

bge a0, a1, condition

#         result = defaultScore;
lw t0, 20(sp) # defaultScore
sw t0, 8(sp) # result = defaultScore;

j end
 
# result += scores[0] * course->credits;
condition:

lh a0, 0(sp)

lw a1, 12(sp) # course

lh a1, 4(a1) # course->credits

mul a0, a0, a1 # scores[0] * course->credits;

lw a1, 8(sp) # get result
addi a0, a0, a1 # result + that number
sw a0, 8(sp) #saveresults

end:

lw a0, 8(sp)
addi sp, sp, 12
ret
