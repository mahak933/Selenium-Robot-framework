# print("hello")
#
# a=3
# print(a)


b, c, d = 5, 6.4, "hello"

#to concatenate diff datatype
print("{} {}".format("Value is", b))


''' data types in python
1. Numeric(int, long, float, complex)
2. String("" ,'')
3. List ( [1,2,"mahak", 4.4] )---->modifiable-mutable
4. Tuple ( (1,2,"great") )---->not modifiable-immutable
5. Dictionary( {key:value} )'''


#add data in dictionary

dict={}

dict["firstname"] = "Mahak"
dict["lastname"] = "Agrawal"

print(dict)



#in python, function is a group of related statements that perform a specific task.

def GreetMe(name):
    print("Good Morning"+" "+name)


GreetMe("Mahak Agrawal")


print("Hello Mahak")




#[robot .] (execute all the robot files present in the folder one by one)

#[pabot .] (execute all the test cases of all the robot files present in the folder ib one go)

#[pabat --testlevelsplit robotfilename.robot] (execute all the testcases parallel that are present in the robot file)


#Execute all tests in the folder---> robot .
#Excute Specific test--->robot <testfilename>.robot
#Execute Testcases bt test name---> robot --t <testname> .
#Execute Testcases bt tags in any file---> robot --include <tagname> .
#Execute Testcases bt Multiple tags--->robot --include <tagname1>AND<tagname1> , robot --include <tagname1>OR<tagname1>
#Exclude the tests by tag---> robot --exclude <tagname>
#Execute tests by suite name---> robot --suite <foldername>
#Execute only failed tests---> robot --rerunfailed output.xml .
#Change the value of variable dynamically--> robot --variable browser_name:Chrome  <tyestfilename.robot>

#jenkins configuration cmd---> java -jar jenkins.war -httpPort-9090