#include <stddef.h>
typedef unsigned short wch;
int xrl_wcscpy_s(wch *d, size_t n, const wch *s){size_t i=0;if(!d||!n)return 22;for(;i+1<n&&s[i];i++)d[i]=s[i];d[i]=0;return s[i]?34:0;}
int xrl_wcscat_s(wch *d, size_t n, const wch *s){size_t l=0;if(!d||!n)return 22;while(l<n&&d[l])l++;if(l==n)return 22;return xrl_wcscpy_s(d+l,n-l,s);}
size_t strlen(const char*s){size_t n=0;while(s[n])n++;return n;}
int strcmp(const char*a,const char*b){while(*a&&*a==*b){a++;b++;}return (unsigned char)*a-(unsigned char)*b;}
int strncmp(const char*a,const char*b,size_t n){for(;n;n--,a++,b++){if(*a!=*b)return (unsigned char)*a-(unsigned char)*b;if(!*a)return 0;}return 0;}
char*strchr(const char*s,int c){for(;;s++){if(*s==(char)c)return (char*)s;if(!*s)return 0;}}
wch*wcsrchr(const wch*s,wch c){const wch*r=0;for(;;s++){if(*s==c)r=s;if(!*s)return (wch*)r;}}
void *__imp_xrl_wcscat_s = (void*)xrl_wcscat_s;
void *__imp_xrl_wcscpy_s = (void*)xrl_wcscpy_s;
