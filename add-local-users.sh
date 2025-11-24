#!/bin/bash


# This script uses to create a new user account
# And will check he has already a account if he has already a account then it won't execute

# Check if he is a root user or not

if [[ "${UID}" -ne 0 ]]
then
   echo "Please run as sudo user to run this account"
   exit 1
fi

# Creating a new user 
read -p 'Enter the account name: ' USER_NAME

# Collecting the full name of user 
read -p 'Enter the full name of the account for: ' COMMENT

# Creating a new password
read -p 'Enter the password for the account for: ' PASSWORD


# Adding the user and creating a directory with his name 
useradd -c "${COMMENT}" -m "${USER_NAME}"


# Check if the above script is executed successfully or not
if [[ "${?}" -ne 0 ]]
then
   echo "Please enter your details as route user"
   exit 1
fi


# Set the password for the username
echo "${PASSWORD}" | passwd --stdin ${USER_NAME}


if [[ "${?}" -ne 0 ]]
then
   echo "Password wasn't changed for this account"
   exit 1
fi


# Force password change
passwd -e ${USER_NAME}

# Displaying the user's accountname, password and host

echo
echo "${USER_NAME}"

echo
echo "${PASSWORD}"

echo
echo "${HOSTNAME}"
