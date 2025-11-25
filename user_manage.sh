#! /bin/bash


add_user()
{
	if [ ! -e users.dat ];then
		touch users.dat
	fi
	read -p "Enter First Name:" fname
	read -p "Enter Last Name:" lname
	read -p "Enter User Id:" uid

	#count=$(grep $uid users.dat | wc -l)
	count=$(cat users.dat | cut -d ":" -f 1 | grep -w $uid | wc -l )

	if [ $count -ne 0 ];then
		echo "User Id:$uid already exists,We cannot add user"
		return 1
	fi

	read -sp "Password" pwds
	echo
	read -p "Retype Password" cpwd

	if [ $pwds != $cpwd ];then
		echo "Password are not matching, We cannot add user"
		return 2
	fi

	read -p "Enter Zipcode:" zipcode

	echo "$uid:$pwds:$fname:$lname:$zipcode" >> users.dat
	echo "User Added Successfully"
	echo
	echo

}

search_user(){
	read -p "Enter user id:" uid
	count=$(cat users.dat | cut -d ":" -f 1 | grep $uid | wc -l)
	if [ $count -eq 0 ];then
		echo "User doesnt exists"
		echo
		echo
		return 3
	fi

		

	read -p "Enter user password" pwds
	count=$(cat users.dat | cut -d ":" -f 2 | grep $pwds | wc -l)
	if [ $count -eq 0 ];then
		echo "Password is invalid"
		echo
		echo
		return 4
	fi

	while read line
	do
		fuid=$(echo $line | cut -d ":" -f 1)
		
		
		fpwd=$(echo $line | cut -d ":" -f 2)
		#available="no"

		if [ $fuid = $uid -a $fpwd = $pwds ];then
			available="yes"
			echo "The complete information of the user is:"	
			echo "User Id:$(echo $line | cut -d ":" -f 1)"
			echo "Password:$(echo $line | cut -d ":" -f 2)"
			echo "First Na me:$(echo $line | cut -d ":" -f 3)"
			echo "Last Name:$(echo $line | cut -d ":" -f 4)"
			echo "Zip Code:$(echo $line | cut -d ":" -f 5)" 
			echo
			echo
			break
		fi
	done < users.dat
	#if [ $available = "no" ];then
	#	echo "User is not availble or passowrd not matched"
	#	echo 
	#	echo
	#	return 3
	#fi

}

change_password(){
	read -p "Enter user id:" uid
	count=$(cat users.dat | cut -d ":" -f 1 | grep $uid | wc -l)
	if [ $count -eq 0 ];then
		echo "User doesnt exists,cant change password"
		echo
		echo
		return 5
	fi

		

	read -p "Enter user password" pwds
	count=$(cat users.dat | cut -d ":" -f 2 | grep $pwds | wc -l)
	if [ $count -eq 0 ];then
		echo "Password is invalid,cant change password"
		echo
		echo
		return 6
	fi
	while read line
	do
		fuid=$(echo $line | cut -d ":" -f 1)
		
		
		fpwd=$(echo $line | cut -d ":" -f 2)
		#available="no"

		if [ $fuid = $uid -a $fpwd = $pwds ];then
			grep -v $line users.dat > temp.dat
			record=$line
			break
		fi
	done < users.dat
	mv temp.dat users.dat
	read -p "Enter new password" npwd
	uid=$(echo $record | cut -d ":" -f 1)
	fname=$(echo $record | cut -d ":" -f 3)
	lname=$(echo $record | cut -d ":" -f 4)
	zipcode=$(echo $record | cut -d ":" -f 5)
	
	echo "$uid:$npwd:$fname:$lname:$zipcode" >> users.dat
	echo
	echo
}

delete_user(){
	read -p "Enter user id:" uid
	count=$(cat users.dat | cut -d ":" -f 1 | grep $uid | wc -l)
	if [ $count -eq 0 ];then
		echo "User doesnt exists,cant delete user"
		echo
		echo
		return 7

	fi

		

	read -p "Enter user password" pwds
	count=$(cat users.dat | cut -d ":" -f 2 | grep $pwds | wc -l)
	if [ $count -eq 0 ];then
		echo "Password is invalid,cant delete user"
		echo
		echo
		return 8
	fi
	while read line
	do
		fuid=$(echo $line | cut -d ":" -f 1)
		
		
		fpwd=$(echo $line | cut -d ":" -f 2)
		#available="no"

		if [ $fuid = $uid -a $fpwd = $pwds ];then
			grep -v $line users.dat > temp.dat
			break
		fi
	done < users.dat
	mv temp.dat users.dat
	echo "User Deleted Successfully...."	
	echo
	echo


}

show_all_users(){
	echo "All users Infomation:"
	echo "----------------------------"
	cat users.dat
	echo
	echo
}

user_count(){
	count=$(cat users.dat | wc -l)	
	echo "The total number of users:$count"	
	echo
	echo
}

echo -e "\tWelcome to User Management Application"
echo "###########################################################"

while [ true ]
do
	echo "1. Add User"
	echo "2. Search User"
	echo "3. Change Password"
	echo "4. Delete User"
	echo "5. Show All Users"
	echo "6. Users Count"
	echo "7. Exit"
	read -p "Enter your choice [1|2|3|4|5|6|7]:" choice

	case $choice in
		1)
			add_user
			;;
		2)
			search_user
			;;
		3)
			change_password
			;;
		4)
			delete_user
			;;
		5) 
			show_all_users
			;;
		6)
			user_count
			;;
		7)
			echo "Thanks for using Application"
			exit 0
			;;
		*)
			echo "Wrong Choice Try Again"

	esac
done
