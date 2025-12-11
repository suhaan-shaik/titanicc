use context dcic2024
include csv
import math as M
import statistics as S
import lists as L

url = "https://raw.githubusercontent.com/learningsanjith-cpu/titanic-data/refs/heads/main/train.csv"

# 1. Load the Titanic CSV
titanic = load-table:
  PassengerId,Survived,Pclass,Name,Sex,Age,SibSp,Parch,Ticket,Fare,Cabin,Embarked
  source: csv-table-url(url, default-options)
end

titanic

#2. Fixing age

fun fix_age(a :: String) -> String:
  doc: "to convert missing ages to 0"
  if a == "":
    "0"
  else:
    a
  end
end

titanic-fixed = titanic.transform-column("Age",fix_age)

titanic-fixed

#3. converting age to number

fun to-num(s):
  cases (Option) string-to-number(s):
    | some(n) => n
    | none => 0
  end
end

titanic-age = titanic-fixed.transform-column("Age", to-num)

titanic-age
  
#4. converting fare to number

titanic-fare = titanic-age.transform-column("Fare", to-num)

titanic-fare

#5. only male passengers ordered by age

fun is-male(row):
  row["Sex"] == "male"
end

titanic-male = titanic-fare.filter(is-male).order-by("Age", true)

titanic-male

#6. only female passengers ordered by age

fun is-female(row):
  row["Sex"] == "female"
end

titanic-female = titanic-fare.filter(is-female).order-by("Age", true)

titanic-female

#7. counting number of females
male_ids = titanic-male.get-column("PassengerId")
unique_male_ids = L.distinct(male_ids)
num-males = length(unique_male_ids)
print("Total males: " + num-to-string(num-males))

female_ids = titanic-female.get-column("PassengerId")
unique_female_ids = L.distinct(female_ids)
num-females = length(unique_female_ids)
print("Total females: " + num-to-string(num-females))

#8.  ber of male and female survivors and non-survivors
fun survived(row): row["Survived"] == "1" end
fun died(row): row["Survived"] == "0" end

male_survivors = length(L.distinct(titanic-male.filter(survived).get-column("PassengerId")))
male_nonsurvivors = length(L.distinct(titanic-male.filter(died).get-column("PassengerId")))

female_survivors = length(L.distinct(titanic-female.filter(survived).get-column("PassengerId")))
female_nonsurvivors = length(L.distinct(titanic-female.filter(died).get-column("PassengerId")))


print("Total male survivors: " + num-to-string(male_survivors) + " Total male non-survivors: " + num-to-string(male_nonsurvivors))

print("Total female survivors: " + num-to-string(female_survivors) + " Total female non-survivors: " + num-to-string(female_nonsurvivors))


#9. min,max and avg age of male survivors and non sruvivors
Msurvivor_age = titanic-male.filter(survived).get-column("Age")

print("Minimum age of male survivor: " + num-to-string(M.min(Msurvivor_age)) + " Maximum age of male survivor: " + num-to-string(M.max(Msurvivor_age)) + " Average age of male survivior: " + num-to-string(S.mean(Msurvivor_age)))

Mnonsurvivor_age = titanic-male.filter(died).get-column("Age")

print("Minimum age of male non-survivor: " + num-to-string(M.min(Mnonsurvivor_age)) + " Maximum age of male non-survivor: " + num-to-string(M.max(Mnonsurvivor_age)) + " Average age of male non-survivior: " + num-to-string(S.mean(Mnonsurvivor_age)))

#10. min,max and avg age of female survivors and non sruvivors
Fsurvivor_age = titanic-female.filter(survived).get-column("Age")

print("Minimum age of female survivor: " + num-to-string(M.min(Fsurvivor_age)) + " Maximum age of female survivor: " + num-to-string(M.max(Fsurvivor_age)) + " Average age of female survivior: " + num-to-string(S.mean(Fsurvivor_age)))

Fnonsurvivor_age = titanic-female.filter(died).get-column("Age")

print("Minimum age of female non-survivor: " + num-to-string(M.min(Fnonsurvivor_age)) + " Maximum age of female non-survivor: " + num-to-string(M.max(Fnonsurvivor_age)) + " Average age of female non-survivior: " + num-to-string(S.mean(Fnonsurvivor_age)))

#11. minimum, maximum and average fare of male and female survivors and non-survivors
Msurvivor_fare = titanic-male.filter(survived).get-column("Fare")

print("Minimum fare of male survivor: " + num-to-string(M.min(Msurvivor_fare)) + " Maximum fare of male survivor: " + num-to-string(M.max(Msurvivor_fare)) + " Average fare of male survivior: " + num-to-string(S.mean(Msurvivor_fare)))

Mnonsurvivor_fare = titanic-male.filter(died).get-column("Fare")

print("Minimum fare of male non-survivor: " + num-to-string(M.min(Mnonsurvivor_fare)) + " Maximum fare of male non-survivor: " + num-to-string(M.max(Mnonsurvivor_fare)) + " Average fare of male non-survivior: " + num-to-string(S.mean(Mnonsurvivor_fare)))

Fsurvivor_fare = titanic-female.filter(survived).get-column("Fare")

print("Minimum fare of female survivor: " + num-to-string(M.min(Fsurvivor_fare)) + " Maximum fare of female survivor: " + num-to-string(M.max(Fsurvivor_fare)) + " Average fare of female survivior: " + num-to-string(S.mean(Fsurvivor_fare)))

Fnonsurvivor_fare = titanic-female.filter(died).get-column("Fare")

print("Minimum fare of female non-survivor: " + num-to-string(M.min(Fnonsurvivor_fare)) + " Maximum fare of female non-survivor: " + num-to-string(M.max(Fnonsurvivor_fare)) + " Average fare of female non-survivior: " + num-to-string(S.mean(Fnonsurvivor_fare)))
