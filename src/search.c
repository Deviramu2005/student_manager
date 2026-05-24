#include<stdio.h>
#include "../include/student.h"

void searchStudent()
{
    Student s;
    int id;

    FILE *fp=fopen("students.txt","r");

    printf("Enter ID: ");
    scanf("%d",&id);

    while(fscanf(fp,"%d%s",&s.id,s.name)!=EOF)
    {
        if(s.id==id)
        {
            printf("Found : %d %s\n",
                    s.id,
                    s.name);

            fclose(fp);
            return;
        }
    }

    printf("Student not found\n");

    fclose(fp);
}
