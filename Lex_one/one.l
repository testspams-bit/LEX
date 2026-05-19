%{
    #include <stdio.h>
    int count =  0;
%}


%%
[^ \t\n] {count++ ;}
. ;
%%

int yywrap(){
    return 1;
}

int main(){
    FILE *fptr = fopen("hello.txt","r");
    if(!fptr){
        printf("File not found");
    }
    yyin = fptr;
    yylex();
    printf("\tTotal number of words in the file are :%d\n",count);
    fclose(fptr);
    
}