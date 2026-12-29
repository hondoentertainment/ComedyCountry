-- Brings a database built from migrations up to schema.prisma.
-- Earlier features added models with `prisma db push` and never wrote a migration,
-- so fresh databases were missing most tables (venues and schedule could not load).
-- Every statement is additive and safe to run where the objects already exist.

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "SubscriptionPlan" AS ENUM ('FAN_PRO', 'COMEDIAN_PRO', 'COMEDIAN_PREMIUM', 'VENUE_PRO', 'VENUE_PREMIUM');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "SubscriptionStatus" AS ENUM ('ACTIVE', 'PAST_DUE', 'CANCELED', 'TRIALING');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "PromotionType" AS ENUM ('VENUE_FEATURED', 'EVENT_FEATURED', 'COMEDIAN_SPOTLIGHT', 'SEARCH_BOOST', 'CITY_TAKEOVER');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "PromotionStatus" AS ENUM ('PENDING', 'ACTIVE', 'PAUSED', 'COMPLETED', 'REJECTED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "ClaimStatus" AS ENUM ('PENDING', 'APPROVED', 'REJECTED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "MerchLinkType" AS ENUM ('MERCH_STORE', 'TIP_JAR', 'PATREON', 'CAMEO', 'PODCAST_SUPPORT');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "TicketStatus" AS ENUM ('VALID', 'USED', 'REFUNDED', 'TRANSFERRED', 'CANCELLED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "BookingStatus" AS ENUM ('PENDING', 'ACCEPTED', 'DECLINED', 'NEGOTIATING', 'CONFIRMED', 'CANCELLED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "ClipStatus" AS ENUM ('PENDING', 'APPROVED', 'REJECTED', 'DMCA_REMOVED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "VerificationMethod" AS ENUM ('EMAIL', 'PHONE', 'ID_SCAN');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "WaitlistQueueStatus" AS ENUM ('WAITING', 'OFFERED', 'CLAIMED', 'EXPIRED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "ResaleListingStatus" AS ENUM ('PENDING', 'APPROVED', 'LISTED', 'SOLD', 'EXPIRED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "DiscoverySignalType" AS ENUM ('VIEW', 'CLICK', 'ATTEND', 'FOLLOW', 'CLIP_WATCH', 'SHARE', 'REVIEW', 'CHECKIN', 'PURCHASE');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "PersonalizedFeedType" AS ENUM ('FOR_YOU', 'HAPPENING_TONIGHT', 'TRENDING_NEAR_YOU', 'FRIENDS_ATTENDING');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "DiscoveryBoostType" AS ENUM ('NEW_COMEDIAN', 'RETURNING_FAVORITE', 'FRIEND_RECOMMENDED', 'TRENDING', 'EDITORIAL_PICK');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "CrowdReaction" AS ENUM ('SILENT', 'CHUCKLES', 'LAUGHING', 'ROARING', 'STANDING_OVATION');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "BenchmarkMetric" AS ENUM ('AVG_ATTENDANCE', 'AVG_SPEND', 'RETURN_RATE', 'SATISFACTION');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "PodcastPlatform" AS ENUM ('APPLE', 'SPOTIFY', 'YOUTUBE', 'RSS');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "AudioQuality" AS ENUM ('STANDARD', 'ENHANCED', 'STUDIO');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "LiveRecordingStatus" AS ENUM ('PLANNED', 'RECORDING', 'POST_PRODUCTION', 'PUBLISHED');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "RevenueSourceType" AS ENUM ('CLIP', 'PODCAST', 'SOCIAL', 'REFERRAL', 'ORGANIC');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "RevenueType" AS ENUM ('TICKET', 'MERCH', 'TIP', 'SUBSCRIPTION');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- CreateEnum
DO $$ BEGIN
  CREATE TYPE "AudiencePlatform" AS ENUM ('TIKTOK', 'INSTAGRAM', 'YOUTUBE', 'PODCAST', 'TICKET_BUYER', 'MERCH_BUYER');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AlterTable
ALTER TABLE "EventExperienceFeedback" ALTER COLUMN "updatedAt" DROP DEFAULT;

-- AlterTable
ALTER TABLE "SceneInsightSnapshot" ALTER COLUMN "updatedAt" DROP DEFAULT;

-- AlterTable
ALTER TABLE "SocialProof" ALTER COLUMN "updatedAt" DROP DEFAULT;

-- AlterTable
ALTER TABLE "TasteProfile" ALTER COLUMN "updatedAt" DROP DEFAULT;

-- AlterTable
ALTER TABLE "User" ADD COLUMN IF NOT EXISTS "role" TEXT NOT NULL DEFAULT 'user';

-- CreateTable
CREATE TABLE IF NOT EXISTS "AccessibilityTag" (
    "id" TEXT NOT NULL,
    "eventId" TEXT,
    "venueId" TEXT,
    "type" TEXT NOT NULL,
    "description" TEXT,
    "verifiedBy" TEXT,
    "verifiedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AccessibilityTag_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "Notification" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "eventId" TEXT,
    "venueId" TEXT,
    "comedianId" TEXT,
    "read" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Notification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "EventAttendance" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'going',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EventAttendance_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ComedyList" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "isPublic" BOOLEAN NOT NULL DEFAULT true,
    "coverUrl" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ComedyList_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ComedyListItem" (
    "id" TEXT NOT NULL,
    "listId" TEXT NOT NULL,
    "comedianId" TEXT,
    "eventId" TEXT,
    "venueId" TEXT,
    "note" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ComedyListItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ComedyListSave" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "listId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ComedyListSave_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueReview" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "rating" INTEGER NOT NULL,
    "comment" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VenueReview_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "SpecialRating" (
    "id" TEXT NOT NULL,
    "specialId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "rating" INTEGER NOT NULL,
    "comment" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SpecialRating_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ShowGroup" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "creatorId" TEXT NOT NULL,
    "name" TEXT,
    "code" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ShowGroup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ShowGroupMember" (
    "id" TEXT NOT NULL,
    "groupId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'invited',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ShowGroupMember_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "Subscription" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "plan" "SubscriptionPlan" NOT NULL,
    "status" "SubscriptionStatus" NOT NULL DEFAULT 'ACTIVE',
    "stripeSubId" TEXT,
    "stripeCustId" TEXT,
    "currentPeriodStart" TIMESTAMP(3) NOT NULL,
    "currentPeriodEnd" TIMESTAMP(3) NOT NULL,
    "cancelAtPeriodEnd" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Subscription_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PromotedListing" (
    "id" TEXT NOT NULL,
    "type" "PromotionType" NOT NULL,
    "venueId" TEXT,
    "eventId" TEXT,
    "comedianId" TEXT,
    "headline" TEXT,
    "budget" DECIMAL(10,2) NOT NULL,
    "spent" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "cpmRate" DECIMAL(10,4) NOT NULL,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicks" INTEGER NOT NULL DEFAULT 0,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "status" "PromotionStatus" NOT NULL DEFAULT 'PENDING',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PromotedListing_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TicketClick" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "userId" TEXT,
    "referrer" TEXT,
    "ticketUrl" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "TicketClick_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "AffiliatePartner" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "baseUrl" TEXT NOT NULL,
    "affiliateTag" TEXT NOT NULL,
    "commissionPct" DECIMAL(5,2) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AffiliatePartner_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ComedianClaim" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "status" "ClaimStatus" NOT NULL DEFAULT 'PENDING',
    "proofUrl" TEXT,
    "proofNote" TEXT,
    "reviewedBy" TEXT,
    "reviewedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ComedianClaim_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ComedianMerchLink" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "type" "MerchLinkType" NOT NULL,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ComedianMerchLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "AdPlacement" (
    "id" TEXT NOT NULL,
    "slot" TEXT NOT NULL,
    "advertiser" TEXT NOT NULL,
    "imageUrl" TEXT NOT NULL,
    "targetUrl" TEXT NOT NULL,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicks" INTEGER NOT NULL DEFAULT 0,
    "cpmRate" DECIMAL(10,4) NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AdPlacement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "AnalyticsEvent" (
    "id" TEXT NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT,
    "action" TEXT NOT NULL,
    "userId" TEXT,
    "sessionId" TEXT,
    "metadata" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AnalyticsEvent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PushSubscription" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "endpoint" TEXT NOT NULL,
    "p256dh" TEXT NOT NULL,
    "auth" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PushSubscription_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "UserFollow" (
    "id" TEXT NOT NULL,
    "followerId" TEXT NOT NULL,
    "followingId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "UserFollow_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ActivityFeedItem" (
    "id" TEXT NOT NULL,
    "actorId" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT NOT NULL,
    "metadata" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ActivityFeedItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "UploadedImage" (
    "id" TEXT NOT NULL,
    "userId" TEXT,
    "filename" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "mimeType" TEXT NOT NULL,
    "sizeBytes" INTEGER NOT NULL,
    "entityType" TEXT,
    "entityId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "UploadedImage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueClaim" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "status" "ClaimStatus" NOT NULL DEFAULT 'PENDING',
    "proofUrl" TEXT,
    "proofNote" TEXT,
    "reviewedBy" TEXT,
    "reviewedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "VenueClaim_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ReviewReaction" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "reviewType" TEXT NOT NULL,
    "reviewId" TEXT NOT NULL,
    "reactionType" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ReviewReaction_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "EventWaitlist" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "notified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EventWaitlist_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "UserBadge" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "badge" TEXT NOT NULL,
    "metadata" TEXT,
    "earnedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "UserBadge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "Ticket" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "ticketTypeId" TEXT NOT NULL,
    "status" "TicketStatus" NOT NULL DEFAULT 'VALID',
    "qrCode" TEXT NOT NULL,
    "purchasePrice" DECIMAL(10,2) NOT NULL,
    "stripePaymentId" TEXT,
    "transferredTo" TEXT,
    "giftMessage" TEXT,
    "scannedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Ticket_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TicketType" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" DECIMAL(10,2) NOT NULL,
    "capacity" INTEGER NOT NULL,
    "sold" INTEGER NOT NULL DEFAULT 0,
    "description" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "saleStart" TIMESTAMP(3),
    "saleEnd" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TicketType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PricingTier" (
    "id" TEXT NOT NULL,
    "ticketTypeId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" DECIMAL(10,2) NOT NULL,
    "startsAt" TIMESTAMP(3) NOT NULL,
    "endsAt" TIMESTAMP(3),
    "maxQuantity" INTEGER,
    "sold" INTEGER NOT NULL DEFAULT 0,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PricingTier_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "SeasonPass" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "totalShows" INTEGER NOT NULL,
    "usedShows" INTEGER NOT NULL DEFAULT 0,
    "price" DECIMAL(10,2) NOT NULL,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "stripePaymentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SeasonPass_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "RefundPolicy" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "refundDeadline" TIMESTAMP(3) NOT NULL,
    "refundPercent" INTEGER NOT NULL DEFAULT 100,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RefundPolicy_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TicketTransfer" (
    "id" TEXT NOT NULL,
    "ticketId" TEXT NOT NULL,
    "fromUserId" TEXT NOT NULL,
    "toEmail" TEXT NOT NULL,
    "toUserId" TEXT,
    "message" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "token" TEXT NOT NULL,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "acceptedAt" TIMESTAMP(3),

    CONSTRAINT "TicketTransfer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "LocationAlert" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "latitude" DOUBLE PRECISION NOT NULL,
    "longitude" DOUBLE PRECISION NOT NULL,
    "radiusMi" INTEGER NOT NULL DEFAULT 50,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "LocationAlert_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "CalendarSync" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "calendarId" TEXT,
    "accessToken" TEXT,
    "refreshToken" TEXT,
    "lastSyncAt" TIMESTAMP(3),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CalendarSync_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FriendConnection" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "friendId" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FriendConnection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ExclusiveContent" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "body" TEXT,
    "mediaUrl" TEXT,
    "mediaType" TEXT,
    "embedUrl" TEXT,
    "isGated" BOOLEAN NOT NULL DEFAULT false,
    "publishedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ExclusiveContent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FanTip" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "amount" DECIMAL(10,2) NOT NULL,
    "giftType" TEXT,
    "message" TEXT,
    "stripePaymentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FanTip_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "MerchItem" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "price" DECIMAL(10,2) NOT NULL,
    "imageUrl" TEXT,
    "externalUrl" TEXT,
    "inStock" BOOLEAN NOT NULL DEFAULT true,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MerchItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "BookingRequest" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "requesterId" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "showType" TEXT,
    "budget" DECIMAL(10,2),
    "message" TEXT,
    "status" "BookingStatus" NOT NULL DEFAULT 'PENDING',
    "responseNote" TEXT,
    "respondedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BookingRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TableLayout" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "rows" INTEGER NOT NULL,
    "columns" INTEGER NOT NULL,
    "seats" JSONB NOT NULL,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TableLayout_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DrinkMinimum" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "ticketType" TEXT NOT NULL,
    "minimumCount" INTEGER NOT NULL DEFAULT 2,
    "minimumSpend" DECIMAL(10,2),
    "enforceAt" TEXT NOT NULL DEFAULT 'door',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "DrinkMinimum_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "WalkUpSale" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "ticketType" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "amount" DOUBLE PRECISION NOT NULL,
    "paymentMethod" TEXT NOT NULL,
    "soldBy" TEXT,
    "customerName" TEXT,
    "customerEmail" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WalkUpSale_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "CompListEntry" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "guestName" TEXT NOT NULL,
    "guestEmail" TEXT,
    "tickets" INTEGER NOT NULL DEFAULT 2,
    "reason" TEXT,
    "approvedBy" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "checkedIn" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CompListEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "StaffShift" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "userId" TEXT,
    "staffName" TEXT NOT NULL,
    "role" TEXT NOT NULL,
    "eventId" TEXT,
    "startTime" TIMESTAMP(3) NOT NULL,
    "endTime" TIMESTAMP(3) NOT NULL,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "StaffShift_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "POSIntegration" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "apiKey" TEXT NOT NULL,
    "locationId" TEXT,
    "webhookUrl" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "lastSync" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "POSIntegration_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueCapacityLog" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "eventId" TEXT,
    "currentCount" INTEGER NOT NULL,
    "maxCapacity" INTEGER NOT NULL,
    "source" TEXT NOT NULL,
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "VenueCapacityLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "MenuItem" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "price" DOUBLE PRECISION NOT NULL,
    "isAvailable" BOOLEAN NOT NULL DEFAULT true,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "imageUrl" TEXT,
    "allergens" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "prepTimeMinutes" INTEGER,
    "isPreOrderable" BOOLEAN NOT NULL DEFAULT false,
    "categoryId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MenuItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PreOrder" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "userId" TEXT,
    "customerName" TEXT NOT NULL,
    "items" JSONB NOT NULL,
    "totalAmount" DOUBLE PRECISION NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "pickupTime" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PreOrder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "SetlistEntry" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "eventId" TEXT,
    "bitName" TEXT NOT NULL,
    "durationMin" DOUBLE PRECISION,
    "notes" TEXT,
    "crowdRating" INTEGER,
    "performedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SetlistEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DiscussionThread" (
    "id" TEXT NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "body" TEXT NOT NULL,
    "isPinned" BOOLEAN NOT NULL DEFAULT false,
    "isLocked" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DiscussionThread_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DiscussionReply" (
    "id" TEXT NOT NULL,
    "threadId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "body" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DiscussionReply_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueCheckIn" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "VenueCheckIn_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "UserClip" (
    "id" TEXT NOT NULL,
    "eventId" TEXT,
    "comedianId" TEXT,
    "venueId" TEXT,
    "userId" TEXT NOT NULL,
    "videoUrl" TEXT NOT NULL,
    "thumbnailUrl" TEXT,
    "caption" TEXT,
    "durationSec" INTEGER,
    "status" "ClipStatus" NOT NULL DEFAULT 'PENDING',
    "upvotes" INTEGER NOT NULL DEFAULT 0,
    "downvotes" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "UserClip_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ClipVote" (
    "id" TEXT NOT NULL,
    "clipId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "vote" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ClipVote_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "LiveChat" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "LiveChat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "LiveChatMessage" (
    "id" TEXT NOT NULL,
    "chatId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "LiveChatMessage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FanClub" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "coverUrl" TEXT,
    "creatorId" TEXT NOT NULL,
    "isPublic" BOOLEAN NOT NULL DEFAULT true,
    "inviteCode" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FanClub_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FanClubMember" (
    "id" TEXT NOT NULL,
    "clubId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "role" TEXT NOT NULL DEFAULT 'member',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FanClubMember_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "Poll" (
    "id" TEXT NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "options" TEXT NOT NULL,
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Poll_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PollVote" (
    "id" TEXT NOT NULL,
    "pollId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "optionIndex" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PollVote_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TalentListing" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "showType" TEXT NOT NULL,
    "genre" TEXT,
    "budgetMin" DECIMAL(10,2),
    "budgetMax" DECIMAL(10,2),
    "description" TEXT,
    "status" TEXT NOT NULL DEFAULT 'open',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TalentListing_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TalentApplication" (
    "id" TEXT NOT NULL,
    "listingId" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "message" TEXT,
    "askingFee" DECIMAL(10,2),
    "status" TEXT NOT NULL DEFAULT 'pending',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TalentApplication_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueCRM" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "visitCount" INTEGER NOT NULL DEFAULT 1,
    "totalSpend" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "lastVisit" TIMESTAMP(3) NOT NULL,
    "tags" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VenueCRM_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "EmailCampaign" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "subject" TEXT NOT NULL,
    "body" TEXT NOT NULL,
    "segment" TEXT,
    "sentCount" INTEGER NOT NULL DEFAULT 0,
    "openCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "status" TEXT NOT NULL DEFAULT 'draft',
    "scheduledAt" TIMESTAMP(3),
    "sentAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EmailCampaign_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "EmailPurchaseToken" (
    "id" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "ticketTypeId" TEXT NOT NULL,
    "recipientEmail" TEXT NOT NULL,
    "maxQuantity" INTEGER NOT NULL DEFAULT 2,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "used" BOOLEAN NOT NULL DEFAULT false,
    "usedAt" TIMESTAMP(3),
    "campaignId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EmailPurchaseToken_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "IndustryReport" (
    "id" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "state" TEXT NOT NULL,
    "quarter" TEXT NOT NULL,
    "year" INTEGER NOT NULL,
    "metrics" TEXT NOT NULL,
    "publishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "IndustryReport_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueGroup" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "ownerId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VenueGroup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueGroupMember" (
    "id" TEXT NOT NULL,
    "groupId" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "VenueGroupMember_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueGroupStaff" (
    "id" TEXT NOT NULL,
    "groupId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "role" TEXT NOT NULL DEFAULT 'staff',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "VenueGroupStaff_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "AgentRoster" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "commission" DECIMAL(5,2),
    "startDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endDate" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AgentRoster_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "Sponsorship" (
    "id" TEXT NOT NULL,
    "brandName" TEXT NOT NULL,
    "contactEmail" TEXT NOT NULL,
    "eventId" TEXT,
    "comedianId" TEXT,
    "venueId" TEXT,
    "package" TEXT NOT NULL,
    "amount" DECIMAL(10,2) NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'inquiry',
    "startDate" TIMESTAMP(3),
    "endDate" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Sponsorship_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ApiKey" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "tier" TEXT NOT NULL DEFAULT 'free',
    "rateLimit" INTEGER NOT NULL DEFAULT 100,
    "lastUsedAt" TIMESTAMP(3),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ApiKey_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "WebhookEndpoint" (
    "id" TEXT NOT NULL,
    "apiKeyId" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "events" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "secret" TEXT NOT NULL,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WebhookEndpoint_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "WebhookDelivery" (
    "id" TEXT NOT NULL,
    "endpointId" TEXT NOT NULL,
    "event" TEXT NOT NULL,
    "payload" TEXT NOT NULL,
    "statusCode" INTEGER,
    "responseBody" TEXT,
    "success" BOOLEAN NOT NULL DEFAULT false,
    "attempts" INTEGER NOT NULL DEFAULT 0,
    "lastAttemptAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WebhookDelivery_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "NewsArticle" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "excerpt" TEXT NOT NULL,
    "body" TEXT NOT NULL,
    "coverImage" TEXT,
    "category" TEXT NOT NULL,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "authorId" TEXT,
    "published" BOOLEAN NOT NULL DEFAULT false,
    "publishedAt" TIMESTAMP(3),
    "featured" BOOLEAN NOT NULL DEFAULT false,
    "sourceUrl" TEXT,
    "sourceName" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "NewsArticle_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TicketVerification" (
    "id" TEXT NOT NULL,
    "ticketId" TEXT NOT NULL,
    "verificationMethod" "VerificationMethod" NOT NULL,
    "verifiedAt" TIMESTAMP(3),
    "verifierData" JSONB,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TicketVerification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FairPricePolicy" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "showAllFees" BOOLEAN NOT NULL DEFAULT true,
    "maxMarkupPercent" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "allowResale" BOOLEAN NOT NULL DEFAULT false,
    "resaleMaxPercent" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "antiScalpingEnabled" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FairPricePolicy_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TicketWaitlistQueue" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "position" INTEGER NOT NULL,
    "joinedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "notifiedAt" TIMESTAMP(3),
    "claimedAt" TIMESTAMP(3),
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "status" "WaitlistQueueStatus" NOT NULL DEFAULT 'WAITING',

    CONSTRAINT "TicketWaitlistQueue_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PriceTransparencyLog" (
    "id" TEXT NOT NULL,
    "ticketTypeId" TEXT NOT NULL,
    "basePrice" DECIMAL(10,2) NOT NULL,
    "serviceFee" DECIMAL(10,2) NOT NULL,
    "processingFee" DECIMAL(10,2) NOT NULL,
    "totalPrice" DECIMAL(10,2) NOT NULL,
    "feePercentage" DOUBLE PRECISION NOT NULL,
    "shownAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PriceTransparencyLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ResaleListingRequest" (
    "id" TEXT NOT NULL,
    "ticketId" TEXT NOT NULL,
    "sellerId" TEXT NOT NULL,
    "maxPrice" DECIMAL(10,2) NOT NULL,
    "listingStatus" "ResaleListingStatus" NOT NULL DEFAULT 'PENDING',
    "buyerId" TEXT,
    "soldAt" TIMESTAMP(3),
    "artistRevShare" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ResaleListingRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DiscoverySignal" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "signalType" "DiscoverySignalType" NOT NULL,
    "entityType" "DiscoveryEntityType" NOT NULL,
    "entityId" TEXT NOT NULL,
    "weight" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "DiscoverySignal_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PersonalizedFeed" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "feedType" "PersonalizedFeedType" NOT NULL,
    "items" JSONB NOT NULL,
    "computedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PersonalizedFeed_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DiscoveryBoost" (
    "id" TEXT NOT NULL,
    "entityType" "DiscoveryEntityType" NOT NULL,
    "entityId" TEXT NOT NULL,
    "boostType" "DiscoveryBoostType" NOT NULL,
    "boostMultiplier" DOUBLE PRECISION NOT NULL,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "DiscoveryBoost_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PerformanceMetric" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "bitTitle" TEXT NOT NULL,
    "laughScore" INTEGER NOT NULL,
    "crowdReaction" "CrowdReaction" NOT NULL,
    "audienceSize" INTEGER NOT NULL,
    "city" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PerformanceMetric_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "AudienceHeatmap" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "country" TEXT NOT NULL DEFAULT 'US',
    "city" TEXT NOT NULL,
    "state" TEXT NOT NULL,
    "fanCount" INTEGER NOT NULL,
    "engagementScore" DOUBLE PRECISION NOT NULL,
    "lastUpdated" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AudienceHeatmap_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "RevenueForecast" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "predictedSales" INTEGER NOT NULL,
    "actualSales" INTEGER,
    "confidenceScore" DOUBLE PRECISION NOT NULL,
    "factors" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RevenueForecast_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "VenueBenchmark" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "metric" "BenchmarkMetric" NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "period" TEXT NOT NULL,
    "percentileRank" DOUBLE PRECISION NOT NULL,

    CONSTRAINT "VenueBenchmark_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ComedianAnalytics" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "totalShows" INTEGER NOT NULL,
    "totalAudience" INTEGER NOT NULL,
    "avgRating" DOUBLE PRECISION NOT NULL,
    "topCities" JSONB NOT NULL,
    "genreBreakdown" JSONB NOT NULL,
    "growthRate" DOUBLE PRECISION NOT NULL,
    "period" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ComedianAnalytics_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "IndustryTrend" (
    "id" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "metric" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "previousValue" DOUBLE PRECISION NOT NULL,
    "changePercent" DOUBLE PRECISION NOT NULL,
    "period" TEXT NOT NULL,
    "region" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "IndustryTrend_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PodcastShow" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "feedUrl" TEXT NOT NULL,
    "platform" "PodcastPlatform" NOT NULL,
    "subscriberCount" INTEGER NOT NULL DEFAULT 0,
    "lastEpisodeAt" TIMESTAMP(3),
    "synced" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PodcastShow_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PodcastEpisode" (
    "id" TEXT NOT NULL,
    "podcastId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "audioUrl" TEXT NOT NULL,
    "publishedAt" TIMESTAMP(3) NOT NULL,
    "durationSeconds" INTEGER NOT NULL DEFAULT 0,
    "guestComedianIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "listenerCount" INTEGER NOT NULL DEFAULT 0,
    "topCities" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PodcastEpisode_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PodcastTicketLink" (
    "id" TEXT NOT NULL,
    "episodeId" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "clipId" TEXT,
    "clicks" INTEGER NOT NULL DEFAULT 0,
    "purchases" INTEGER NOT NULL DEFAULT 0,
    "revenue" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PodcastTicketLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "LiveRecordingSession" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "podcastId" TEXT NOT NULL,
    "consentRequired" BOOLEAN NOT NULL DEFAULT true,
    "consentCollected" BOOLEAN NOT NULL DEFAULT false,
    "audioQuality" "AudioQuality" NOT NULL DEFAULT 'STANDARD',
    "distributionPlatforms" JSONB,
    "status" "LiveRecordingStatus" NOT NULL DEFAULT 'PLANNED',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "LiveRecordingSession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "RevenueAttribution" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "sourceType" "RevenueSourceType" NOT NULL,
    "sourceId" TEXT,
    "revenueType" "RevenueType" NOT NULL,
    "amount" DOUBLE PRECISION NOT NULL,
    "attributedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RevenueAttribution_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "AudienceUnification" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "platform" "AudiencePlatform" NOT NULL,
    "platformUserId" TEXT,
    "email" TEXT,
    "followerCount" INTEGER,
    "engagementRate" DOUBLE PRECISION,
    "lastSyncedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AudienceUnification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ContentDistribution" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "contentId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "platforms" JSONB NOT NULL,
    "scheduledAt" TIMESTAMP(3),
    "distributedAt" TIMESTAMP(3),
    "performanceByPlatform" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ContentDistribution_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "CareerMilestone" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "milestone" TEXT NOT NULL,
    "achievedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "metric" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "previousBest" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CareerMilestone_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FinancialSummary" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT NOT NULL,
    "period" TEXT NOT NULL,
    "ticketRevenue" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "merchRevenue" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "tipRevenue" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "subscriptionRevenue" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "totalRevenue" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "expenses" DOUBLE PRECISION,
    "netIncome" DOUBLE PRECISION,
    "taxEstimate" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FinancialSummary_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "StreamingConnection" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "platform" TEXT NOT NULL,
    "platformUserId" TEXT NOT NULL,
    "accessToken" TEXT NOT NULL,
    "refreshToken" TEXT,
    "connectedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSyncedAt" TIMESTAMP(3),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "StreamingConnection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "StreamingGenreSignal" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "platform" TEXT NOT NULL,
    "genre" TEXT NOT NULL,
    "weight" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "StreamingGenreSignal_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DirectConversation" (
    "id" TEXT NOT NULL,
    "participantAId" TEXT NOT NULL,
    "participantBId" TEXT NOT NULL,
    "lastMessageAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DirectConversation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DirectMessage" (
    "id" TEXT NOT NULL,
    "conversationId" TEXT NOT NULL,
    "senderId" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "readAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "DirectMessage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "WalletPass" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "ticketId" TEXT NOT NULL,
    "platform" TEXT NOT NULL,
    "passUrl" TEXT NOT NULL,
    "serialNumber" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'active',
    "lastUpdated" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WalletPass_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "StripeWebhookEvent" (
    "id" TEXT NOT NULL,
    "stripeEventId" TEXT NOT NULL,
    "eventType" TEXT NOT NULL,
    "processed" BOOLEAN NOT NULL DEFAULT false,
    "processedAt" TIMESTAMP(3),
    "retryCount" INTEGER NOT NULL DEFAULT 0,
    "lastError" TEXT,
    "payload" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "StripeWebhookEvent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TicketRefund" (
    "id" TEXT NOT NULL,
    "ticketId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "originalAmount" DECIMAL(10,2) NOT NULL,
    "refundAmount" DECIMAL(10,2) NOT NULL,
    "refundPercent" INTEGER NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "stripeRefundId" TEXT,
    "reason" TEXT,
    "policySnapshot" JSONB,
    "processedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TicketRefund_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PromoCode" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "discountType" TEXT NOT NULL,
    "discountValue" DECIMAL(10,2) NOT NULL,
    "maxUses" INTEGER,
    "currentUses" INTEGER NOT NULL DEFAULT 0,
    "expiresAt" TIMESTAMP(3),
    "minPurchase" DECIMAL(10,2),
    "applicableEventIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PromoCode_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PriceHistory" (
    "id" TEXT NOT NULL,
    "ticketTypeId" TEXT NOT NULL,
    "price" DECIMAL(10,2) NOT NULL,
    "tierName" TEXT,
    "demandMultiplier" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "sellThrough" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reason" TEXT,
    "recordedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PriceHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "SeasonPassRedemption" (
    "id" TEXT NOT NULL,
    "passId" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "showNumber" INTEGER NOT NULL,
    "redeemedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SeasonPassRedemption_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TicketOrder" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "subtotal" DECIMAL(10,2) NOT NULL,
    "serviceFee" DECIMAL(10,2) NOT NULL,
    "processingFee" DECIMAL(10,2) NOT NULL,
    "tax" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "discount" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "total" DECIMAL(10,2) NOT NULL,
    "promoCode" TEXT,
    "stripeSessionId" TEXT,
    "stripePaymentId" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "customerEmail" TEXT NOT NULL,
    "customerName" TEXT,
    "ticketIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TicketOrder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ShortClip" (
    "id" TEXT NOT NULL,
    "comedianId" TEXT,
    "userId" TEXT,
    "title" TEXT,
    "videoUrl" TEXT NOT NULL,
    "thumbnailUrl" TEXT,
    "duration" INTEGER NOT NULL,
    "description" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "status" TEXT NOT NULL DEFAULT 'active',
    "isPreview" BOOLEAN NOT NULL DEFAULT false,
    "eventId" TEXT,
    "parentClipId" TEXT,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "likeCount" INTEGER NOT NULL DEFAULT 0,
    "shareCount" INTEGER NOT NULL DEFAULT 0,
    "commentCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ShortClip_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ClipEngagement" (
    "id" TEXT NOT NULL,
    "clipId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ClipEngagement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TrendingBit" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "clipCount" INTEGER NOT NULL DEFAULT 0,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "score" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "peakDate" TIMESTAMP(3),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TrendingBit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ClipChallenge" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "promptText" TEXT NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "prize" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ClipChallenge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "SMSCampaign" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "segmentId" TEXT,
    "status" TEXT NOT NULL DEFAULT 'draft',
    "scheduledAt" TIMESTAMP(3),
    "sentAt" TIMESTAMP(3),
    "recipientCount" INTEGER NOT NULL DEFAULT 0,
    "deliveredCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "optOutCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SMSCampaign_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "SMSSubscriber" (
    "id" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "optedIn" BOOLEAN NOT NULL DEFAULT true,
    "optInDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "optOutDate" TIMESTAMP(3),
    "source" TEXT NOT NULL DEFAULT 'web',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SMSSubscriber_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "AudienceSegment" (
    "id" TEXT NOT NULL,
    "venueId" TEXT,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "criteria" JSONB NOT NULL,
    "isSystem" BOOLEAN NOT NULL DEFAULT false,
    "memberCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AudienceSegment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ReferralCode" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "referrerId" TEXT NOT NULL,
    "eventId" TEXT,
    "venueId" TEXT,
    "discountType" TEXT NOT NULL DEFAULT 'percentage',
    "discountValue" DOUBLE PRECISION NOT NULL DEFAULT 10,
    "maxUses" INTEGER NOT NULL DEFAULT 50,
    "useCount" INTEGER NOT NULL DEFAULT 0,
    "revenue" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ReferralCode_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ReferralRedemption" (
    "id" TEXT NOT NULL,
    "codeId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "orderId" TEXT,
    "discount" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ReferralRedemption_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "RetargetingPixel" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "pixelId" TEXT NOT NULL,
    "events" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RetargetingPixel_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FollowUpSequence" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "triggerEvent" TEXT NOT NULL,
    "steps" JSONB NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FollowUpSequence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ABTest" (
    "id" TEXT NOT NULL,
    "eventId" TEXT,
    "venueId" TEXT,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "variantA" JSONB NOT NULL,
    "variantB" JSONB NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'running',
    "winner" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ABTest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "InfluencerMatch" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "influencerName" TEXT NOT NULL,
    "platform" TEXT NOT NULL,
    "followerCount" INTEGER NOT NULL DEFAULT 0,
    "engagementRate" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "matchScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "comedyGenres" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "location" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "InfluencerMatch_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "CachedContent" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "contentType" TEXT NOT NULL,
    "contentId" TEXT NOT NULL,
    "data" JSONB NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CachedContent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "InternationalScene" (
    "id" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "countryCode" TEXT NOT NULL,
    "region" TEXT,
    "description" TEXT,
    "language" TEXT,
    "timezone" TEXT NOT NULL,
    "currency" TEXT,
    "venueCount" INTEGER NOT NULL DEFAULT 0,
    "comedianCount" INTEGER NOT NULL DEFAULT 0,
    "imageUrl" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "InternationalScene_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "FestivalCircuit" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "sceneId" TEXT,
    "city" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "countryCode" TEXT NOT NULL,
    "startDate" TIMESTAMP(3),
    "endDate" TIMESTAMP(3),
    "website" TEXT,
    "description" TEXT,
    "showCount" INTEGER,
    "attendeeCapacity" INTEGER,
    "category" TEXT,
    "isRecurring" BOOLEAN NOT NULL DEFAULT false,
    "recurringMonth" INTEGER,
    "imageUrl" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FestivalCircuit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "ComedyStyle" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "examples" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "relatedGenres" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ComedyStyle_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "CurrencyRate" (
    "id" TEXT NOT NULL,
    "fromCurrency" TEXT NOT NULL,
    "toCurrency" TEXT NOT NULL,
    "rate" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CurrencyRate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TouringInfo" (
    "id" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "countryCode" TEXT NOT NULL,
    "visaRequired" BOOLEAN NOT NULL DEFAULT false,
    "visaType" TEXT,
    "processingTime" TEXT,
    "workPermitRequired" BOOLEAN NOT NULL DEFAULT false,
    "taxInfo" TEXT,
    "tips" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "resources" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TouringInfo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "PromoterApplication" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "company" TEXT,
    "city" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "countryCode" TEXT NOT NULL,
    "website" TEXT,
    "venueCount" INTEGER,
    "experience" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PromoterApplication_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "TranslationKey" (
    "id" TEXT NOT NULL,
    "namespace" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "locale" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TranslationKey_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "MenuCategory" (
    "id" TEXT NOT NULL,
    "venueId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MenuCategory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "DrinkMinimumFulfillment" (
    "id" TEXT NOT NULL,
    "eventId" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "currentSpend" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "currentCount" INTEGER NOT NULL DEFAULT 0,
    "isFulfilled" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DrinkMinimumFulfillment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "POSMenuItem" (
    "id" TEXT NOT NULL,
    "integrationId" TEXT NOT NULL,
    "menuItemId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" DOUBLE PRECISION NOT NULL,
    "category" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "lastSyncAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "POSMenuItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE IF NOT EXISTS "POSTransaction" (
    "id" TEXT NOT NULL,
    "integrationId" TEXT NOT NULL,
    "externalId" TEXT NOT NULL,
    "amount" DOUBLE PRECISION NOT NULL,
    "currency" TEXT NOT NULL DEFAULT 'USD',
    "status" TEXT NOT NULL,
    "itemName" TEXT,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "timestamp" TIMESTAMP(3) NOT NULL,
    "paymentMethod" TEXT,
    "metadata" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "POSTransaction_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AccessibilityTag_eventId_idx" ON "AccessibilityTag"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AccessibilityTag_venueId_idx" ON "AccessibilityTag"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AccessibilityTag_type_idx" ON "AccessibilityTag"("type");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Notification_userId_read_idx" ON "Notification"("userId", "read");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Notification_userId_createdAt_idx" ON "Notification"("userId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "EventAttendance_eventId_idx" ON "EventAttendance"("eventId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "EventAttendance_userId_eventId_key" ON "EventAttendance"("userId", "eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ComedyList_userId_idx" ON "ComedyList"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ComedyList_isPublic_updatedAt_idx" ON "ComedyList"("isPublic", "updatedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ComedyListItem_listId_idx" ON "ComedyListItem"("listId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ComedyListSave_userId_listId_key" ON "ComedyListSave"("userId", "listId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueReview_venueId_idx" ON "VenueReview"("venueId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "VenueReview_venueId_userId_key" ON "VenueReview"("venueId", "userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SpecialRating_specialId_idx" ON "SpecialRating"("specialId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "SpecialRating_specialId_userId_key" ON "SpecialRating"("specialId", "userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ShowGroup_code_key" ON "ShowGroup"("code");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ShowGroup_eventId_idx" ON "ShowGroup"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ShowGroup_code_idx" ON "ShowGroup"("code");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ShowGroupMember_groupId_userId_key" ON "ShowGroupMember"("groupId", "userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "Subscription_userId_key" ON "Subscription"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "Subscription_stripeSubId_key" ON "Subscription"("stripeSubId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Subscription_userId_idx" ON "Subscription"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Subscription_status_idx" ON "Subscription"("status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PromotedListing_type_status_startDate_endDate_idx" ON "PromotedListing"("type", "status", "startDate", "endDate");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PromotedListing_venueId_idx" ON "PromotedListing"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PromotedListing_eventId_idx" ON "PromotedListing"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketClick_eventId_idx" ON "TicketClick"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketClick_createdAt_idx" ON "TicketClick"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "AffiliatePartner_slug_key" ON "AffiliatePartner"("slug");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ComedianClaim_status_idx" ON "ComedianClaim"("status");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ComedianClaim_userId_comedianId_key" ON "ComedianClaim"("userId", "comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ComedianMerchLink_comedianId_idx" ON "ComedianMerchLink"("comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AdPlacement_slot_isActive_startDate_endDate_idx" ON "AdPlacement"("slot", "isActive", "startDate", "endDate");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AnalyticsEvent_entityType_entityId_createdAt_idx" ON "AnalyticsEvent"("entityType", "entityId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AnalyticsEvent_action_createdAt_idx" ON "AnalyticsEvent"("action", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AnalyticsEvent_userId_createdAt_idx" ON "AnalyticsEvent"("userId", "createdAt");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "PushSubscription_endpoint_key" ON "PushSubscription"("endpoint");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PushSubscription_userId_idx" ON "PushSubscription"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "UserFollow_followerId_idx" ON "UserFollow"("followerId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "UserFollow_followingId_idx" ON "UserFollow"("followingId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "UserFollow_followerId_followingId_key" ON "UserFollow"("followerId", "followingId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ActivityFeedItem_actorId_createdAt_idx" ON "ActivityFeedItem"("actorId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ActivityFeedItem_createdAt_idx" ON "ActivityFeedItem"("createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "UploadedImage_entityType_entityId_idx" ON "UploadedImage"("entityType", "entityId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueClaim_status_idx" ON "VenueClaim"("status");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "VenueClaim_userId_venueId_key" ON "VenueClaim"("userId", "venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ReviewReaction_reviewType_reviewId_idx" ON "ReviewReaction"("reviewType", "reviewId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ReviewReaction_userId_reviewType_reviewId_key" ON "ReviewReaction"("userId", "reviewType", "reviewId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "EventWaitlist_eventId_notified_idx" ON "EventWaitlist"("eventId", "notified");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "EventWaitlist_userId_eventId_key" ON "EventWaitlist"("userId", "eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "UserBadge_userId_idx" ON "UserBadge"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "UserBadge_userId_badge_key" ON "UserBadge"("userId", "badge");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "Ticket_qrCode_key" ON "Ticket"("qrCode");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Ticket_eventId_idx" ON "Ticket"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Ticket_userId_idx" ON "Ticket"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Ticket_qrCode_idx" ON "Ticket"("qrCode");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketType_eventId_idx" ON "TicketType"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PricingTier_ticketTypeId_idx" ON "PricingTier"("ticketTypeId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SeasonPass_venueId_idx" ON "SeasonPass"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SeasonPass_userId_idx" ON "SeasonPass"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "RefundPolicy_eventId_key" ON "RefundPolicy"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "RefundPolicy_eventId_idx" ON "RefundPolicy"("eventId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "TicketTransfer_token_key" ON "TicketTransfer"("token");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketTransfer_ticketId_idx" ON "TicketTransfer"("ticketId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketTransfer_fromUserId_idx" ON "TicketTransfer"("fromUserId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketTransfer_toUserId_idx" ON "TicketTransfer"("toUserId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketTransfer_token_idx" ON "TicketTransfer"("token");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "LocationAlert_userId_idx" ON "LocationAlert"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "CalendarSync_userId_provider_key" ON "CalendarSync"("userId", "provider");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FriendConnection_userId_status_idx" ON "FriendConnection"("userId", "status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FriendConnection_friendId_status_idx" ON "FriendConnection"("friendId", "status");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "FriendConnection_userId_friendId_key" ON "FriendConnection"("userId", "friendId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ExclusiveContent_comedianId_publishedAt_idx" ON "ExclusiveContent"("comedianId", "publishedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FanTip_comedianId_createdAt_idx" ON "FanTip"("comedianId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FanTip_userId_idx" ON "FanTip"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "MerchItem_comedianId_idx" ON "MerchItem"("comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "BookingRequest_comedianId_status_idx" ON "BookingRequest"("comedianId", "status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "BookingRequest_venueId_idx" ON "BookingRequest"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TableLayout_venueId_idx" ON "TableLayout"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DrinkMinimum_eventId_idx" ON "DrinkMinimum"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "WalkUpSale_eventId_idx" ON "WalkUpSale"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "CompListEntry_eventId_idx" ON "CompListEntry"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StaffShift_venueId_idx" ON "StaffShift"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StaffShift_eventId_idx" ON "StaffShift"("eventId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "POSIntegration_venueId_provider_key" ON "POSIntegration"("venueId", "provider");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueCapacityLog_venueId_eventId_idx" ON "VenueCapacityLog"("venueId", "eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "MenuItem_venueId_category_idx" ON "MenuItem"("venueId", "category");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "MenuItem_categoryId_idx" ON "MenuItem"("categoryId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PreOrder_eventId_idx" ON "PreOrder"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SetlistEntry_comedianId_performedAt_idx" ON "SetlistEntry"("comedianId", "performedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscussionThread_entityType_entityId_createdAt_idx" ON "DiscussionThread"("entityType", "entityId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscussionThread_userId_idx" ON "DiscussionThread"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscussionReply_threadId_createdAt_idx" ON "DiscussionReply"("threadId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueCheckIn_venueId_createdAt_idx" ON "VenueCheckIn"("venueId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueCheckIn_userId_idx" ON "VenueCheckIn"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "UserClip_comedianId_status_idx" ON "UserClip"("comedianId", "status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "UserClip_venueId_idx" ON "UserClip"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "UserClip_userId_idx" ON "UserClip"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ClipVote_clipId_userId_key" ON "ClipVote"("clipId", "userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "LiveChat_eventId_key" ON "LiveChat"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "LiveChatMessage_chatId_createdAt_idx" ON "LiveChatMessage"("chatId", "createdAt");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "FanClub_inviteCode_key" ON "FanClub"("inviteCode");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FanClub_creatorId_idx" ON "FanClub"("creatorId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "FanClubMember_clubId_userId_key" ON "FanClubMember"("clubId", "userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Poll_entityType_entityId_idx" ON "Poll"("entityType", "entityId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "PollVote_pollId_userId_key" ON "PollVote"("pollId", "userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TalentListing_status_date_idx" ON "TalentListing"("status", "date");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TalentListing_venueId_idx" ON "TalentListing"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TalentApplication_comedianId_idx" ON "TalentApplication"("comedianId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "TalentApplication_listingId_comedianId_key" ON "TalentApplication"("listingId", "comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueCRM_venueId_idx" ON "VenueCRM"("venueId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "VenueCRM_venueId_userId_key" ON "VenueCRM"("venueId", "userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "EmailCampaign_venueId_idx" ON "EmailCampaign"("venueId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "EmailPurchaseToken_token_key" ON "EmailPurchaseToken"("token");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "EmailPurchaseToken_token_idx" ON "EmailPurchaseToken"("token");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "EmailPurchaseToken_campaignId_recipientEmail_idx" ON "EmailPurchaseToken"("campaignId", "recipientEmail");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "EmailPurchaseToken_eventId_idx" ON "EmailPurchaseToken"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "IndustryReport_year_quarter_idx" ON "IndustryReport"("year", "quarter");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "IndustryReport_city_state_quarter_key" ON "IndustryReport"("city", "state", "quarter");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "VenueGroupMember_groupId_venueId_key" ON "VenueGroupMember"("groupId", "venueId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "VenueGroupStaff_groupId_userId_key" ON "VenueGroupStaff"("groupId", "userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AgentRoster_userId_idx" ON "AgentRoster"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "AgentRoster_userId_comedianId_key" ON "AgentRoster"("userId", "comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Sponsorship_status_idx" ON "Sponsorship"("status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Sponsorship_eventId_idx" ON "Sponsorship"("eventId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ApiKey_key_key" ON "ApiKey"("key");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ApiKey_userId_idx" ON "ApiKey"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ApiKey_key_idx" ON "ApiKey"("key");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "WebhookEndpoint_apiKeyId_idx" ON "WebhookEndpoint"("apiKeyId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "WebhookDelivery_endpointId_idx" ON "WebhookDelivery"("endpointId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "NewsArticle_slug_key" ON "NewsArticle"("slug");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "NewsArticle_category_idx" ON "NewsArticle"("category");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "NewsArticle_published_publishedAt_idx" ON "NewsArticle"("published", "publishedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "NewsArticle_featured_idx" ON "NewsArticle"("featured");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketVerification_ticketId_idx" ON "TicketVerification"("ticketId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "FairPricePolicy_eventId_key" ON "FairPricePolicy"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FairPricePolicy_eventId_idx" ON "FairPricePolicy"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketWaitlistQueue_eventId_status_idx" ON "TicketWaitlistQueue"("eventId", "status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketWaitlistQueue_eventId_position_idx" ON "TicketWaitlistQueue"("eventId", "position");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "TicketWaitlistQueue_eventId_userId_key" ON "TicketWaitlistQueue"("eventId", "userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PriceTransparencyLog_ticketTypeId_idx" ON "PriceTransparencyLog"("ticketTypeId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ResaleListingRequest_ticketId_idx" ON "ResaleListingRequest"("ticketId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ResaleListingRequest_sellerId_idx" ON "ResaleListingRequest"("sellerId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ResaleListingRequest_listingStatus_idx" ON "ResaleListingRequest"("listingStatus");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscoverySignal_userId_idx" ON "DiscoverySignal"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscoverySignal_entityType_entityId_idx" ON "DiscoverySignal"("entityType", "entityId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscoverySignal_createdAt_idx" ON "DiscoverySignal"("createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscoverySignal_signalType_idx" ON "DiscoverySignal"("signalType");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PersonalizedFeed_expiresAt_idx" ON "PersonalizedFeed"("expiresAt");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "PersonalizedFeed_userId_feedType_key" ON "PersonalizedFeed"("userId", "feedType");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscoveryBoost_entityType_entityId_idx" ON "DiscoveryBoost"("entityType", "entityId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DiscoveryBoost_expiresAt_idx" ON "DiscoveryBoost"("expiresAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PerformanceMetric_comedianId_idx" ON "PerformanceMetric"("comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PerformanceMetric_eventId_idx" ON "PerformanceMetric"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PerformanceMetric_comedianId_date_idx" ON "PerformanceMetric"("comedianId", "date");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PerformanceMetric_city_idx" ON "PerformanceMetric"("city");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AudienceHeatmap_comedianId_idx" ON "AudienceHeatmap"("comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AudienceHeatmap_state_idx" ON "AudienceHeatmap"("state");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "AudienceHeatmap_comedianId_country_city_state_key" ON "AudienceHeatmap"("comedianId", "country", "city", "state");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "RevenueForecast_eventId_idx" ON "RevenueForecast"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueBenchmark_venueId_idx" ON "VenueBenchmark"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "VenueBenchmark_metric_period_idx" ON "VenueBenchmark"("metric", "period");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "VenueBenchmark_venueId_metric_period_key" ON "VenueBenchmark"("venueId", "metric", "period");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ComedianAnalytics_comedianId_idx" ON "ComedianAnalytics"("comedianId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ComedianAnalytics_comedianId_period_key" ON "ComedianAnalytics"("comedianId", "period");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "IndustryTrend_category_period_idx" ON "IndustryTrend"("category", "period");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "IndustryTrend_region_idx" ON "IndustryTrend"("region");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "IndustryTrend_category_metric_period_region_key" ON "IndustryTrend"("category", "metric", "period", "region");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PodcastShow_comedianId_idx" ON "PodcastShow"("comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PodcastEpisode_podcastId_publishedAt_idx" ON "PodcastEpisode"("podcastId", "publishedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PodcastTicketLink_episodeId_idx" ON "PodcastTicketLink"("episodeId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PodcastTicketLink_eventId_idx" ON "PodcastTicketLink"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "LiveRecordingSession_eventId_idx" ON "LiveRecordingSession"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "LiveRecordingSession_podcastId_idx" ON "LiveRecordingSession"("podcastId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "RevenueAttribution_comedianId_attributedAt_idx" ON "RevenueAttribution"("comedianId", "attributedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "RevenueAttribution_comedianId_sourceType_idx" ON "RevenueAttribution"("comedianId", "sourceType");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AudienceUnification_comedianId_platform_idx" ON "AudienceUnification"("comedianId", "platform");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AudienceUnification_email_idx" ON "AudienceUnification"("email");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ContentDistribution_comedianId_contentId_idx" ON "ContentDistribution"("comedianId", "contentId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ContentDistribution_comedianId_scheduledAt_idx" ON "ContentDistribution"("comedianId", "scheduledAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "CareerMilestone_comedianId_achievedAt_idx" ON "CareerMilestone"("comedianId", "achievedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FinancialSummary_comedianId_idx" ON "FinancialSummary"("comedianId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "FinancialSummary_comedianId_period_key" ON "FinancialSummary"("comedianId", "period");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StreamingConnection_userId_idx" ON "StreamingConnection"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "StreamingConnection_userId_platform_key" ON "StreamingConnection"("userId", "platform");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StreamingGenreSignal_userId_platform_idx" ON "StreamingGenreSignal"("userId", "platform");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StreamingGenreSignal_userId_genre_idx" ON "StreamingGenreSignal"("userId", "genre");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DirectConversation_participantAId_lastMessageAt_idx" ON "DirectConversation"("participantAId", "lastMessageAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DirectConversation_participantBId_lastMessageAt_idx" ON "DirectConversation"("participantBId", "lastMessageAt");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "DirectConversation_participantAId_participantBId_key" ON "DirectConversation"("participantAId", "participantBId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DirectMessage_conversationId_createdAt_idx" ON "DirectMessage"("conversationId", "createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DirectMessage_senderId_idx" ON "DirectMessage"("senderId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "WalletPass_serialNumber_key" ON "WalletPass"("serialNumber");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "WalletPass_userId_idx" ON "WalletPass"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "WalletPass_ticketId_idx" ON "WalletPass"("ticketId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "WalletPass_serialNumber_idx" ON "WalletPass"("serialNumber");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "StripeWebhookEvent_stripeEventId_key" ON "StripeWebhookEvent"("stripeEventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StripeWebhookEvent_stripeEventId_idx" ON "StripeWebhookEvent"("stripeEventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StripeWebhookEvent_eventType_processed_idx" ON "StripeWebhookEvent"("eventType", "processed");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "StripeWebhookEvent_createdAt_idx" ON "StripeWebhookEvent"("createdAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketRefund_ticketId_idx" ON "TicketRefund"("ticketId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketRefund_userId_idx" ON "TicketRefund"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketRefund_status_idx" ON "TicketRefund"("status");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "PromoCode_code_key" ON "PromoCode"("code");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PromoCode_code_idx" ON "PromoCode"("code");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PromoCode_isActive_idx" ON "PromoCode"("isActive");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PriceHistory_ticketTypeId_recordedAt_idx" ON "PriceHistory"("ticketTypeId", "recordedAt");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SeasonPassRedemption_passId_idx" ON "SeasonPassRedemption"("passId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SeasonPassRedemption_eventId_idx" ON "SeasonPassRedemption"("eventId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "SeasonPassRedemption_passId_eventId_key" ON "SeasonPassRedemption"("passId", "eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketOrder_userId_idx" ON "TicketOrder"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketOrder_eventId_idx" ON "TicketOrder"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketOrder_stripeSessionId_idx" ON "TicketOrder"("stripeSessionId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TicketOrder_status_idx" ON "TicketOrder"("status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ShortClip_comedianId_idx" ON "ShortClip"("comedianId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ShortClip_eventId_idx" ON "ShortClip"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ShortClip_status_idx" ON "ShortClip"("status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ShortClip_parentClipId_idx" ON "ShortClip"("parentClipId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ClipEngagement_clipId_idx" ON "ClipEngagement"("clipId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ClipEngagement_userId_idx" ON "ClipEngagement"("userId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ClipEngagement_clipId_userId_type_key" ON "ClipEngagement"("clipId", "userId", "type");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TrendingBit_isActive_score_idx" ON "TrendingBit"("isActive", "score");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ClipChallenge_isActive_endDate_idx" ON "ClipChallenge"("isActive", "endDate");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SMSCampaign_venueId_idx" ON "SMSCampaign"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SMSCampaign_status_idx" ON "SMSCampaign"("status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "SMSSubscriber_venueId_optedIn_idx" ON "SMSSubscriber"("venueId", "optedIn");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "SMSSubscriber_phone_venueId_key" ON "SMSSubscriber"("phone", "venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "AudienceSegment_venueId_idx" ON "AudienceSegment"("venueId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ReferralCode_code_key" ON "ReferralCode"("code");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ReferralCode_referrerId_idx" ON "ReferralCode"("referrerId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ReferralCode_venueId_idx" ON "ReferralCode"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ReferralRedemption_codeId_idx" ON "ReferralRedemption"("codeId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ReferralRedemption_userId_idx" ON "ReferralRedemption"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "RetargetingPixel_venueId_idx" ON "RetargetingPixel"("venueId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "RetargetingPixel_venueId_provider_key" ON "RetargetingPixel"("venueId", "provider");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FollowUpSequence_venueId_idx" ON "FollowUpSequence"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ABTest_venueId_idx" ON "ABTest"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ABTest_status_idx" ON "ABTest"("status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "InfluencerMatch_venueId_idx" ON "InfluencerMatch"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "InfluencerMatch_matchScore_idx" ON "InfluencerMatch"("matchScore");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "CachedContent_userId_idx" ON "CachedContent"("userId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "CachedContent_expiresAt_idx" ON "CachedContent"("expiresAt");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "CachedContent_userId_contentType_contentId_key" ON "CachedContent"("userId", "contentType", "contentId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "InternationalScene_country_idx" ON "InternationalScene"("country");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "InternationalScene_isActive_idx" ON "InternationalScene"("isActive");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "InternationalScene_city_country_key" ON "InternationalScene"("city", "country");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FestivalCircuit_country_idx" ON "FestivalCircuit"("country");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FestivalCircuit_startDate_idx" ON "FestivalCircuit"("startDate");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "FestivalCircuit_sceneId_idx" ON "FestivalCircuit"("sceneId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "ComedyStyle_name_key" ON "ComedyStyle"("name");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "ComedyStyle_country_idx" ON "ComedyStyle"("country");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "CurrencyRate_fromCurrency_idx" ON "CurrencyRate"("fromCurrency");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "CurrencyRate_fromCurrency_toCurrency_key" ON "CurrencyRate"("fromCurrency", "toCurrency");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "TouringInfo_country_key" ON "TouringInfo"("country");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PromoterApplication_status_idx" ON "PromoterApplication"("status");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "PromoterApplication_country_idx" ON "PromoterApplication"("country");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TranslationKey_namespace_locale_idx" ON "TranslationKey"("namespace", "locale");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "TranslationKey_locale_idx" ON "TranslationKey"("locale");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "TranslationKey_namespace_key_locale_key" ON "TranslationKey"("namespace", "key", "locale");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "MenuCategory_venueId_idx" ON "MenuCategory"("venueId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DrinkMinimumFulfillment_eventId_idx" ON "DrinkMinimumFulfillment"("eventId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "DrinkMinimumFulfillment_eventId_customerId_idx" ON "DrinkMinimumFulfillment"("eventId", "customerId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "POSMenuItem_integrationId_idx" ON "POSMenuItem"("integrationId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "POSMenuItem_integrationId_menuItemId_key" ON "POSMenuItem"("integrationId", "menuItemId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "POSTransaction_integrationId_idx" ON "POSTransaction"("integrationId");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "POSTransaction_timestamp_idx" ON "POSTransaction"("timestamp");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "POSTransaction_integrationId_externalId_key" ON "POSTransaction"("integrationId", "externalId");

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "AccessibilityTag" ADD CONSTRAINT "AccessibilityTag_eventId_fkey" FOREIGN KEY ("eventId") REFERENCES "Event"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "AccessibilityTag" ADD CONSTRAINT "AccessibilityTag_venueId_fkey" FOREIGN KEY ("venueId") REFERENCES "Venue"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "Notification" ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "EventAttendance" ADD CONSTRAINT "EventAttendance_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "EventAttendance" ADD CONSTRAINT "EventAttendance_eventId_fkey" FOREIGN KEY ("eventId") REFERENCES "Event"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ComedyList" ADD CONSTRAINT "ComedyList_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ComedyListItem" ADD CONSTRAINT "ComedyListItem_listId_fkey" FOREIGN KEY ("listId") REFERENCES "ComedyList"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ComedyListSave" ADD CONSTRAINT "ComedyListSave_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ComedyListSave" ADD CONSTRAINT "ComedyListSave_listId_fkey" FOREIGN KEY ("listId") REFERENCES "ComedyList"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "VenueReview" ADD CONSTRAINT "VenueReview_venueId_fkey" FOREIGN KEY ("venueId") REFERENCES "Venue"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "VenueReview" ADD CONSTRAINT "VenueReview_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "SpecialRating" ADD CONSTRAINT "SpecialRating_specialId_fkey" FOREIGN KEY ("specialId") REFERENCES "ComedianSpecial"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "SpecialRating" ADD CONSTRAINT "SpecialRating_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ShowGroup" ADD CONSTRAINT "ShowGroup_creatorId_fkey" FOREIGN KEY ("creatorId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ShowGroupMember" ADD CONSTRAINT "ShowGroupMember_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "ShowGroup"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ShowGroupMember" ADD CONSTRAINT "ShowGroupMember_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "Subscription" ADD CONSTRAINT "Subscription_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "PushSubscription" ADD CONSTRAINT "PushSubscription_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "UserFollow" ADD CONSTRAINT "UserFollow_followerId_fkey" FOREIGN KEY ("followerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "UserFollow" ADD CONSTRAINT "UserFollow_followingId_fkey" FOREIGN KEY ("followingId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ActivityFeedItem" ADD CONSTRAINT "ActivityFeedItem_actorId_fkey" FOREIGN KEY ("actorId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "Ticket" ADD CONSTRAINT "Ticket_eventId_fkey" FOREIGN KEY ("eventId") REFERENCES "Event"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "Ticket" ADD CONSTRAINT "Ticket_ticketTypeId_fkey" FOREIGN KEY ("ticketTypeId") REFERENCES "TicketType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "TicketType" ADD CONSTRAINT "TicketType_eventId_fkey" FOREIGN KEY ("eventId") REFERENCES "Event"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "PricingTier" ADD CONSTRAINT "PricingTier_ticketTypeId_fkey" FOREIGN KEY ("ticketTypeId") REFERENCES "TicketType"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "RefundPolicy" ADD CONSTRAINT "RefundPolicy_eventId_fkey" FOREIGN KEY ("eventId") REFERENCES "Event"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "TicketTransfer" ADD CONSTRAINT "TicketTransfer_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Ticket"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "TicketTransfer" ADD CONSTRAINT "TicketTransfer_fromUserId_fkey" FOREIGN KEY ("fromUserId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "TicketTransfer" ADD CONSTRAINT "TicketTransfer_toUserId_fkey" FOREIGN KEY ("toUserId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ExclusiveContent" ADD CONSTRAINT "ExclusiveContent_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "FanTip" ADD CONSTRAINT "FanTip_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "MerchItem" ADD CONSTRAINT "MerchItem_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "BookingRequest" ADD CONSTRAINT "BookingRequest_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "MenuItem" ADD CONSTRAINT "MenuItem_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "MenuCategory"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "SetlistEntry" ADD CONSTRAINT "SetlistEntry_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "DiscussionReply" ADD CONSTRAINT "DiscussionReply_threadId_fkey" FOREIGN KEY ("threadId") REFERENCES "DiscussionThread"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ClipVote" ADD CONSTRAINT "ClipVote_clipId_fkey" FOREIGN KEY ("clipId") REFERENCES "UserClip"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "LiveChatMessage" ADD CONSTRAINT "LiveChatMessage_chatId_fkey" FOREIGN KEY ("chatId") REFERENCES "LiveChat"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "FanClubMember" ADD CONSTRAINT "FanClubMember_clubId_fkey" FOREIGN KEY ("clubId") REFERENCES "FanClub"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "PollVote" ADD CONSTRAINT "PollVote_pollId_fkey" FOREIGN KEY ("pollId") REFERENCES "Poll"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "TalentApplication" ADD CONSTRAINT "TalentApplication_listingId_fkey" FOREIGN KEY ("listingId") REFERENCES "TalentListing"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "EmailPurchaseToken" ADD CONSTRAINT "EmailPurchaseToken_ticketTypeId_fkey" FOREIGN KEY ("ticketTypeId") REFERENCES "TicketType"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "EmailPurchaseToken" ADD CONSTRAINT "EmailPurchaseToken_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "EmailCampaign"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "VenueGroupMember" ADD CONSTRAINT "VenueGroupMember_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "VenueGroup"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "VenueGroupStaff" ADD CONSTRAINT "VenueGroupStaff_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "VenueGroup"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "AgentRoster" ADD CONSTRAINT "AgentRoster_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "WebhookEndpoint" ADD CONSTRAINT "WebhookEndpoint_apiKeyId_fkey" FOREIGN KEY ("apiKeyId") REFERENCES "ApiKey"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "WebhookDelivery" ADD CONSTRAINT "WebhookDelivery_endpointId_fkey" FOREIGN KEY ("endpointId") REFERENCES "WebhookEndpoint"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "NewsArticle" ADD CONSTRAINT "NewsArticle_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "TicketVerification" ADD CONSTRAINT "TicketVerification_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Ticket"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "FairPricePolicy" ADD CONSTRAINT "FairPricePolicy_eventId_fkey" FOREIGN KEY ("eventId") REFERENCES "Event"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ResaleListingRequest" ADD CONSTRAINT "ResaleListingRequest_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Ticket"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "PodcastShow" ADD CONSTRAINT "PodcastShow_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "PodcastEpisode" ADD CONSTRAINT "PodcastEpisode_podcastId_fkey" FOREIGN KEY ("podcastId") REFERENCES "PodcastShow"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "PodcastTicketLink" ADD CONSTRAINT "PodcastTicketLink_episodeId_fkey" FOREIGN KEY ("episodeId") REFERENCES "PodcastEpisode"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "LiveRecordingSession" ADD CONSTRAINT "LiveRecordingSession_podcastId_fkey" FOREIGN KEY ("podcastId") REFERENCES "PodcastShow"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "RevenueAttribution" ADD CONSTRAINT "RevenueAttribution_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "AudienceUnification" ADD CONSTRAINT "AudienceUnification_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ContentDistribution" ADD CONSTRAINT "ContentDistribution_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "CareerMilestone" ADD CONSTRAINT "CareerMilestone_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "FinancialSummary" ADD CONSTRAINT "FinancialSummary_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "StreamingConnection" ADD CONSTRAINT "StreamingConnection_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "StreamingGenreSignal" ADD CONSTRAINT "StreamingGenreSignal_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "DirectConversation" ADD CONSTRAINT "DirectConversation_participantAId_fkey" FOREIGN KEY ("participantAId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "DirectConversation" ADD CONSTRAINT "DirectConversation_participantBId_fkey" FOREIGN KEY ("participantBId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "DirectMessage" ADD CONSTRAINT "DirectMessage_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "DirectConversation"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "DirectMessage" ADD CONSTRAINT "DirectMessage_senderId_fkey" FOREIGN KEY ("senderId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "SeasonPassRedemption" ADD CONSTRAINT "SeasonPassRedemption_passId_fkey" FOREIGN KEY ("passId") REFERENCES "SeasonPass"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ShortClip" ADD CONSTRAINT "ShortClip_comedianId_fkey" FOREIGN KEY ("comedianId") REFERENCES "Comedian"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ShortClip" ADD CONSTRAINT "ShortClip_eventId_fkey" FOREIGN KEY ("eventId") REFERENCES "Event"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ShortClip" ADD CONSTRAINT "ShortClip_parentClipId_fkey" FOREIGN KEY ("parentClipId") REFERENCES "ShortClip"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ClipEngagement" ADD CONSTRAINT "ClipEngagement_clipId_fkey" FOREIGN KEY ("clipId") REFERENCES "ShortClip"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "ReferralRedemption" ADD CONSTRAINT "ReferralRedemption_codeId_fkey" FOREIGN KEY ("codeId") REFERENCES "ReferralCode"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "FestivalCircuit" ADD CONSTRAINT "FestivalCircuit_sceneId_fkey" FOREIGN KEY ("sceneId") REFERENCES "InternationalScene"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "POSMenuItem" ADD CONSTRAINT "POSMenuItem_integrationId_fkey" FOREIGN KEY ("integrationId") REFERENCES "POSIntegration"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- AddForeignKey
DO $$ BEGIN
  ALTER TABLE "POSTransaction" ADD CONSTRAINT "POSTransaction_integrationId_fkey" FOREIGN KEY ("integrationId") REFERENCES "POSIntegration"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;
