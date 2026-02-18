class 6 :
> , >> , 
tee tee -a(append)
 /dev/null
output redirection 
stdin - 0
stdout-1 
stderr - 2

bash stdout-stderr.sh 1>output.txt or /tmp/hello
bash stdout-stderr.sh 2>error.txt or /tmp/hello

bash stdout-stderr.sh > /tmp/hello 2>&1 

class 7 :
sed "66 s/.*PasswordAuthentication.*/PasswordAuthentication yes/
g" /etc/ssh/sshd_config | grep -i -n passwordAuthen 
change the whole no to yes by using sed editor 
