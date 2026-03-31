-- CreateTable
CREATE TABLE "MarketSnapshot" (
    "id" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "indices" JSONB NOT NULL,
    "gainers" JSONB NOT NULL,
    "losers" JSONB NOT NULL,
    "Sectors" JSONB NOT NULL,
    "totalVolume" DOUBLE PRECISION NOT NULL,
    "instFlow" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MarketSnapshot_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BlogPost" (
    "id" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "slug" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "summary" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "tags" TEXT[],
    "netChange" DOUBLE PRECISION NOT NULL,
    "totalVol" TEXT NOT NULL,
    "sentiment" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "BlogPost_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "MarketSnapshot_date_key" ON "MarketSnapshot"("date");

-- CreateIndex
CREATE UNIQUE INDEX "BlogPost_date_key" ON "BlogPost"("date");
