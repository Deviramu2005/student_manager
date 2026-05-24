#include<stdio.h>
#include "../include/student.h"

void displayStudent()
{
    Student s;

    FILE *fp=fopen("students.txt","r");

    while(fscanf(fp,"%d%s",&s.id,s.name)!=EOF)
    {
        printf("%d %s\n",
                s.id,
                s.name);
    }

    fclose(fp);
}
