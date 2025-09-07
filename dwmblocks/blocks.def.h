//Modify this file to change what commands output to your statusbar, and recompile using the make command.
static const Block blocks[] = {
    {"/scripts/battery.sh", 5, 0},
    {"/scripts/volume.sh", 5, 0},
    {"/scripts/datetime.sh", 60, 0},
};

static char delim[] = " | ";
static unsigned int delimLen = 5;

