/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "AuctionHouseMgr.h"
#include "gtest/gtest.h"

namespace
{
constexpr uint32 TwelveHours = 12 * HOUR;

TEST(AuctionDepositTest, ChargesTheDepositBelowOneSilverInsteadOfAFloor)
{
    EXPECT_EQ(AuctionHouseMgr::CalculateAuctionDeposit(15, 3, TwelveHours, 2, 1.0f), 2u);
}

TEST(AuctionDepositTest, ScalesWithDuration)
{
    EXPECT_EQ(AuctionHouseMgr::CalculateAuctionDeposit(15, 3, 2 * TwelveHours, 2, 1.0f), 5u);
    EXPECT_EQ(AuctionHouseMgr::CalculateAuctionDeposit(15, 3, 4 * TwelveHours, 2, 1.0f), 10u);
}

TEST(AuctionDepositTest, ScalesWithDepositRate)
{
    EXPECT_EQ(AuctionHouseMgr::CalculateAuctionDeposit(15, 3, TwelveHours, 2, 2.0f), 5u);
}

TEST(AuctionDepositTest, ItemWithoutSellPriceHasNoDeposit)
{
    EXPECT_EQ(AuctionHouseMgr::CalculateAuctionDeposit(15, 0, TwelveHours, 2, 1.0f), 0u);
}
}
