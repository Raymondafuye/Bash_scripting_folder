#!/bin/bash

#stop execution if any error occurs
set -e 

#setting up variable for colour identification

SUCCESS="\e[32m"
ERROR="\e[31m"
RESET="\e[0m"
INFO="\e[33m"
WARNING="\e[34m"


#creating virtual environment and activating the environment

environmentsetup () {
#directory check for .venv
echo "checking if .venv exist in the envirnment" >> setup.log
if [ -d ".venv" ]; then
	echo -e "${INFO}Environment already exist${RESET}"
	echo "activating the already existing .venv environment" >> setup.log
	echo -e "${INFO}Activating the .venv environment${RESET}"
	source .venv/bin/activate
	if [ $? -eq 0 ] ; then
		echo -e "${SUCCESS}Successfully activated the environment${RESET}"
		echo "$(date)Done activating the existing .venv environmnent">> setup.log
	else
		echo -e "${ERROR}Not able to activate environment due to $response ${RESET}"
		echo  "Error recorded when  activating existing virtual environment">> setup.log
	fi
else

	echo -e "${INFO} Creating a new virtual environment ${RESET}"
	echo "Creating a new virtual environment" >> setup.log
	response_new="$(python3 -m venv .venv)"
	if [ $? -eq 0 ]; then
	 	echo -e "${SUCCESS} Successfully created  the new .venv  envirnment${RESET}"
		echo "${date} Successfully created the new virtual environment" >> setup.log 
		echo -e "${INFO} Activating the new .venv environment${RESET}"
		echo "${date} Activating the new .venv envirment" >> setup.log
		source .venv/bin/activate
		if [ $? -eq 0 ]; then
			echo -e "${SUCCESS} Successfully activated the new .venv environment ${RESET}"
		else
                	echo -e "${ERROR}Not able to activate the new environment${RESET}"
			echo  "Error recorded when  activating new virtual environment" >> setup.log
		fi
	else
          	echo  "Error recorded when creating virtual environment $response_new " >> setup.log
	fi		
fi
}

#upgrading  the pip in the virtual environment and also installing some new few python packages
#stop execution if any error occurs
set -e 

pip_install () { 
echo "$(date) upgrading the pip to the latest version" >> setup.log
echo -e "${INFO}upgrading the pip in the virtual environment ${RESET}"
python3 -m pip install --upgrade pip
if [ $? -eq 0 ]; then
	 echo -e "${SUCCESS}Successfully upgraded the pip in the envirnment${RESET}"
	 echo "${date} Successfully upgraded the new virtual environment" >> setup.log 
	 echo -e "${INFO} Installing some packages in the environment${RESET}"
	 echo "${date} Installing some packages in the envirment" >> setup.log
	 python3 -m pip install pandas requests 
	 if [ $? -eq 0 ]; then
			echo -e	"${SUCCESS} Successfully install packages environment ${RESET}"
	 else
        	echo -e "${ERROR}Not able to install the packages in the new environment${RESET}"
			echo  "Not able to install the packages in the new environment" >> setup.log
	 fi	
else
    echo -e "${ERROR}Not able to install the pip upgrade in the environment${RESET}" 
	echo  "Error recorded upgrading the pip in the virtual environment" >> setup.log	
fi
}

#creating the .gitignore file and adding some rules
gitignore_doc () {
echo "checking if .gitignore file exist in the envirnment" >> setup.log
echo -e "${INFO}Checking the .gitignore file in the virtual environment ${RESET}"
if [ -f ".gitignore" ]; then
	echo -e "${WARNING}Warning the .gitignore file is already existing in the virtual environment ${RESET}"
	echo "$(date).gitignore file already existing .venv environment" >> setup.log	
else
	echo -e "${INFO} Creating the .gitignore file in the virtual environment ${RESET}"
	echo "Creating the .gitignore file in the virtual environment " >> setup.log
	touch .gitignore
	if [ $? -eq 0 ]; then    
	 	echo -e "${SUCCESS} Successfully created the .gitignore file in the virtual environment${RESET}"
		echo "${date} Successfully created the .gitignore file in the virtual environment" >> setup.log 
		echo -e "${INFO}Adding some gitignore files${RESET}"
		echo "${date} Putting some files into .gitignore file" >> setup.log
		cat *.log >> .gitignore
		if [ $? -eq 0 ]; then
			echo -e "${SUCCESS} Successfully added files into the .gitignore ${RESET}"
		else
            echo -e "${ERROR}Not able to add into the .gitignore ${RESET}"
			echo  "Error recorded when  adding into the .gitignore" >> setup.log
		fi
	else
		echo -e "${ERROR}Not able to create the .gitignore ${RESET}"
          	echo  "Error recorded when creating .gitignore" >> setup.log
	fi	
fi	
}

#calling all the functions

main (){

	environmentsetup
	pip_install
	gitignore_doc

}

main
echo -e "${SUCCESS}Successfully setup the virtual environment${RESET}"
echo "$(date) successfully setup the virtual environment " >> setup.log
	

        

