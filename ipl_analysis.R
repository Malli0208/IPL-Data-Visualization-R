options(device = "windows")

# Load dataset
ipl <- read.csv("matches.csv")

# View first rows
head(ipl)

# Check dimensions
dim(ipl)

# Column names
names(ipl)

# Structure of dataset
str(ipl)

# Summary statistics
summary(ipl)

# Count missing values
colSums(is.na(ipl))

ipl_clean <- na.omit(ipl)

colSums(is.na(ipl_clean))

ipl_clean <- ipl_clean[!duplicated(ipl_clean), ]

ipl_clean$winner <- as.factor(ipl_clean$winner)
ipl_clean$team1 <- as.factor(ipl_clean$team1)
ipl_clean$team2 <- as.factor(ipl_clean$team2)
ipl_clean$toss_winner <- as.factor(ipl_clean$toss_winner)
ipl_clean$venue <- as.factor(ipl_clean$venue)

str(ipl_clean)


# EDA GRAPHS
# 1. Winning teams
wins <- table(ipl_clean$winner)
barplot(wins, las=2, col="skyblue",
        main="Matches Won by Teams")

# 2. Toss winners
toss <- table(ipl_clean$toss_winner)
barplot(toss, las=2, col="orange",
        main="Toss Winners")

# 3. Top players
pom <- table(ipl_clean$player_of_match)
barplot(sort(pom, decreasing=TRUE), las=2,
        col="green", main="Player of Match")

# 4. Runs distribution
hist(ipl_clean$target_runs,
     col="red",
     main="Target Runs Distribution")

# 5. Wickets boxplot
boxplot(ipl_clean$result_margin,
        col="purple",
        main="Result Margin")