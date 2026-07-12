-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "DutySession" (
    "id" SERIAL NOT NULL,
    "userId" TEXT NOT NULL,
    "startTime" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endTime" TIMESTAMP(3),
    "guildId" TEXT NOT NULL,
    "alarmSent" BOOLEAN NOT NULL DEFAULT false,
    "reminderSent" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "DutySession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GuildSettings" (
    "id" SERIAL NOT NULL,
    "guildId" TEXT NOT NULL,
    "dutyRoleId" TEXT,
    "alarmEnabled" BOOLEAN NOT NULL DEFAULT false,
    "alarmThresholdHours" INTEGER NOT NULL DEFAULT 3,
    "alarmChannelId" TEXT,
    "reminderEnabled" BOOLEAN NOT NULL DEFAULT false,
    "reminderThresholdHours" INTEGER NOT NULL DEFAULT 2,
    "onDutyRoleId" TEXT,
    "requiredHoursMonthly" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "requiredHoursWeekly" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "requirementsChannelId" TEXT,
    "requirementsEnabled" BOOLEAN NOT NULL DEFAULT false,
    "dutyLogChannelId" TEXT,
    "dutyNotificationsChannelId" TEXT,

    CONSTRAINT "GuildSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Shift" (
    "id" SERIAL NOT NULL,
    "guildId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "startTime" TIMESTAMP(3) NOT NULL,
    "endTime" TIMESTAMP(3) NOT NULL,
    "maxUsers" INTEGER NOT NULL DEFAULT 1,
    "createdBy" TEXT NOT NULL,

    CONSTRAINT "Shift_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Signup" (
    "id" SERIAL NOT NULL,
    "userId" TEXT NOT NULL,
    "shiftId" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Signup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AutoReportSchedule" (
    "id" SERIAL NOT NULL,
    "guildId" TEXT NOT NULL,
    "channelId" TEXT NOT NULL,
    "reportType" TEXT NOT NULL,
    "frequency" TEXT NOT NULL,
    "timeOfDay" TEXT NOT NULL,
    "nextRun" TIMESTAMP(3) NOT NULL,
    "lastRun" TIMESTAMP(3),
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AutoReportSchedule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DutyProfile" (
    "id" SERIAL NOT NULL,
    "userId" TEXT NOT NULL,
    "guildId" TEXT NOT NULL,
    "fullName" TEXT NOT NULL,
    "codename" TEXT,
    "badgeNumber" TEXT,
    "phoneNumber" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DutyProfile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserUnavailability" (
    "id" SERIAL NOT NULL,
    "userId" TEXT NOT NULL,
    "guildId" TEXT NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "reason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "UserUnavailability_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "DutySession_userId_guildId_idx" ON "DutySession"("userId", "guildId");

-- CreateIndex
CREATE UNIQUE INDEX "GuildSettings_guildId_key" ON "GuildSettings"("guildId");

-- CreateIndex
CREATE UNIQUE INDEX "Signup_userId_shiftId_key" ON "Signup"("userId", "shiftId");

-- CreateIndex
CREATE INDEX "AutoReportSchedule_guildId_idx" ON "AutoReportSchedule"("guildId");

-- CreateIndex
CREATE INDEX "AutoReportSchedule_channelId_idx" ON "AutoReportSchedule"("channelId");

-- CreateIndex
CREATE UNIQUE INDEX "DutyProfile_userId_key" ON "DutyProfile"("userId");

-- CreateIndex
CREATE INDEX "DutyProfile_userId_guildId_idx" ON "DutyProfile"("userId", "guildId");

-- CreateIndex
CREATE INDEX "UserUnavailability_userId_guildId_idx" ON "UserUnavailability"("userId", "guildId");

-- AddForeignKey
ALTER TABLE "Signup" ADD CONSTRAINT "Signup_shiftId_fkey" FOREIGN KEY ("shiftId") REFERENCES "Shift"("id") ON DELETE CASCADE ON UPDATE CASCADE;
