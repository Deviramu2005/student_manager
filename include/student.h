#ifndef STUDENT_H
#define STUDENT_H

typedef struct
{
    int id;
    char name[50];

} Student;

void addStudent();
void searchStudent();
void displayStudent();

#endif
