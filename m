Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797213180;
	b=k0cbQYXuXQH94pT/P/IvcU2Df8RXjWNowh/dQH6dGck7ALc3YIM8gJHtWgqWME2ANTvv
	 3zw+n/9C/oGNBd9HHT7bMiZj08m+D0YkROsSBNxk9PnoamBIUpdhN67dsbw7TxzCNbBkO
	 GgMPDu/SftgSUHu78WCMOfJ5408mtxL2bBJfoQslN6l+ioZdAUTcYGDXinoWZaGNdikZW
	 Ahc7S2m/H7GG2wK+UHMN8ASEWeELOwUo1KTy/nZhwlN/Z8rLQEi98W7uEMTxnZ3R/fzhP
	 gGxHRXh/M/g4xfdYg5p8XhBqoq1KLLlh2LMvMGi45nfSW4QnJU8u6a9YPCuosLLAAQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213180;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8+GdCPv8IYVcjXGOeEHMDrOcTzdAqP1oSu/ywZp0byw=;
	b=oJ3CZqgqjbkg5utTCVRScX22+0/GAHIiKIc7dhyo98AguEQlDhI8goRXYhM4EkQADGCJ
	 x4ujqOvvH3CzOLe5LfyyasF6E+x0m2NyiO/IkhORsMCN77nvwCpG4T8CXiuMmYpfCW0YO
	 Oer+AklD5iXpnHAGSPkopOxLxDXRjJ1KF/kVqRjBqdwVZt+qpUx+NEs+X6H2Fanr3U+Vm
	 8G+lD0R0t5N34zXmVev5+lBg7nlvxFEBw7KLeN2QTmjG5reDkQ1N9tpQLLKhG8zcwMdRQ
	 v6JhdHeRWIdmub38wEacMSOKDnGpJrYuz+rnKv5MiyeDsZxGBQ6bjdrx/7higSJPeYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AqO07RY+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.26
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012026.outbound.protection.outlook.com [40.93.195.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAA5606A31D;
	Mon, 14 Dec 2026 01:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AqO07RY+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mjWf7B0Q9UCWAX3mhXApm9lqVd7p8joiliI8aI2Nuy/jaREHgzUOHlNSVBHgcJyxPS5rk8gwlwt19o6oOuUJmn9mCj0CCrf+SMd/rQ4H1mBIPMpBYm9FFQQHfiN1whzMB2Fm8baOrvfR2VbRTXch2pZd6SDZSgb+NqaDUPLsgptdZ0Oau7xOTjCZmcPM6TYKH1NU5kCqCNqGAIHmpXgRDee+tDrNAZ+qf+blt31JoVGr6ICLvr7xoRkVodEq5yesP/gFRvXhdSQQt2KlXNnDpiFzkqDvHy1+Q5104idbvvNIVBob7EW1axIQ1mDD8IGvUlhH6M5Jpuzm9jFU8yXt4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8+GdCPv8IYVcjXGOeEHMDrOcTzdAqP1oSu/ywZp0byw=;
 b=pUA5HNKYBHauBysNIIdimxFwbQ6xA7/9cEs2iqDSdDROGtXmdhSYfEVaupvzJE+M0uYs0BKaVgasoAVHL+01ic++4xNn9PfmEHmsVhdKNS9E9NZlLkm6BXDmFjLp1V7Zm0Zm6J6dmbtXBe2GVUz/LrTYRDvPZBxoK2NDNUfLcHZhL+LLvvztXmalVPWPHDEHzS7esCTpIpM44rX9i0r+ZP0S5uHGMgVvGqs7ZrDBwNjw2J0Lp5eSWny/vo2cIXpwnkXGM/fv6zv2w3R/ZI5NDa0YeJYdQ6sPCIX6frsWKUgS8EuacymD/PbnA3ZmzhwUTEl5OhRlk3wOqq9v0xfx8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8+GdCPv8IYVcjXGOeEHMDrOcTzdAqP1oSu/ywZp0byw=;
 b=AqO07RY+SrmXt16jENJxx3tbue9xXVA6ayYCrqXL6huiy21dDZ9xV7r9VYWwKu2BtPd1rTdYde0C+pNYWfJqfAUCi+440phflZunun4CgEyy+M9ng4dIzCUgr7PnqDSq8fAytXnQj43CSUw4f63H42pAM14UXs8VLdrRQHjyuomY/D7cy4abPB7B6SISDBfAf4MCO2PV3/ZotkVPkbBtzg6o+wGsl0g0/9tGr70bxY0rSsk+1uoSLAK20uwlMRBakPfWonU7mMTqDpiUJOtGENfr2j5YWE102Q3BlkSVxxkQG9hL7Ng8ct7JZAaQjP8emTcpOrDG5t1dJxgcfOLyOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by SN7PR12MB7978.namprd12.prod.outlook.com (2603:10b6:806:34b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 01:52:55 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 01:52:55 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:52:51 +0900
Message-Id: <DNK2WD515VY3.33V7DGXMQPNLD@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 13/17] gpu: nova-core: firmware: add r000 GSP
 bindings
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-13-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-13-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TY4P286CA0138.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37f::12) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|SN7PR12MB7978:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d4843b5-0deb-4027-2dba-08df5984f8b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|7416014|56012099006|5023799004|11063799006|4143699003|3023799007|921020|22082099003|18002099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7d9Y4cFajkfVLnrCpBVdc0Efxd2LgLBqUB3Yfk3hW5I5FBqzA61JTaU5EHSOpZir0Ff2XOONOyYj2T9Pw8leJ8LdYC3cD0kGrDRsgKMVSNck+NRcxjtTmkKuoIFyVIzvO660EUjTydj8+ft9wS1zQaN2oAo0IDUk2LVxh8OZfx7+lFLWlpkHUYLgQeftqm7ycuPDKd8VAx3ng5Wq2nr43QV+D8Byx6gDMEkxGiz36fueVBxPRnrY/gh4/+eLEbUoXDyIUGpaquqn/7cnlGUdKDXqhZWjxsefx8JfL9oJZgcgvZ5xgsopa0d6ko4BCWDbxrG1SqtYRMSTyUxX/io+sWJs5RghAeQDOcTL6dDvEjGdYNsialy/ATegVS6fQZTwLjPbvuWGVL3xmdba1qpkD7yZra9ROxdHcGoSVupg+x/J7/P0FV1rSiZShlhMQcfGEM6uc/5j2ZdHealdKAvz7di0khHunC8BF3MYF3mMmRbX4g61VaB2J6+wbW0ykSqEX2QlQv+ojIvAA4NAnkNFBPdnd5Csp1J93QXId84i/6emx9Slcn7aIMxU24mbEqurHWUDhU6Bix+fmZVxQrxyXKHUovGORKwWdTyE9MVjvsy7tJZs836lIo2dea94JMwllr7DoAtFY7BfokId97UCXIkyV9rRN76kdwkOazLz8ulME+m/Q/ZYQxtu/1w65i2r8vvgbOUCxpwHlRvgrR7JAQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB9322.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(5023799004)(11063799006)(4143699003)(3023799007)(921020)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aExyb1RaOUd0YUh1S1FqTW41N1V1THpTYVlON2RHb2ErNGZmMWpZM0dwaGFl?=
 =?utf-8?B?SmZITm5peGxkRCtkMll4WGlSWlZseE5nV09OOENhdEFtdjJxdVlDakpEN1l2?=
 =?utf-8?B?RlBETW5yVUFXRmVSZlRlMDQ3L0hxbXg4WjdSOTcvOERqcWkzNFpLOUR5K1ZP?=
 =?utf-8?B?ZHBENyt1NjhsMGJZR0VyaUZFeDdlTmN0Q3hTczc4Z0ZWV2dGaU5KV3ZRM2ZM?=
 =?utf-8?B?OUl3eUVpNzQ4WXZhOWY5OEprbUpreWpyblhaK2h5UWtSNS83Z25qRnZEUkNJ?=
 =?utf-8?B?N0UzcnhTSUZrUVFpUDdSK0ZIM3Qrd2wrWnpwKzdROE9FdmMySDRVd3RkTWlu?=
 =?utf-8?B?YXBiUTRnRzhkNWM5ZWtxZlQ3OGxENm5XbSsvL1QxUDg1MXNraHBaUG5YMmtY?=
 =?utf-8?B?Qk9NVmxvS2hvWHRMcDFEb0pHRW10Q2RlQVdqVHk4akNVS0hlUHUzOXI0TDJJ?=
 =?utf-8?B?SkZVVWJ2VVc5UHRjYUQxYU1BRytBekxuOU9UNzZXbnZVeHZCdUY5ZjYxOWFp?=
 =?utf-8?B?TGtNaU1xY3d5aFBuTldwWUxjejZIVmNiNnFKMTB5eXR1T2FPR0lIMVF6YXBJ?=
 =?utf-8?B?dkxBa09yaWxPQ1ArRnBWRCtFYVMwTTMyTlhpT3U2bURQL0w0eFJFQ3JBc3N6?=
 =?utf-8?B?cWU1eHJMNHNKOUwyUFFHOVFNcUxUd3FXZklOeG02R2V6Z2JHdE1qVHp5THVU?=
 =?utf-8?B?WWxqWmhwQ1RSbGFKWXNKb2h1UW84Mzd2eDdqU1dycFFneXg2SFpwTXk1d2hL?=
 =?utf-8?B?WTdFYXFsYWZURlNVTG9PMHora3I2ZzIrNC9adUwzWndKU0lGYmZkVHVmN0dp?=
 =?utf-8?B?NGRsQTlTeUhyaW8xbDZsM1VycFFwT09xQXVTVjhSWGpram42aWRaeEtuTzhO?=
 =?utf-8?B?dWhzVmtLTStZeldzWnhPbVhseVc2WWs5cERLdTNrN2NCdktUNGY3Wmo0Z3g4?=
 =?utf-8?B?TWNFS1Q0K0t6cnRtdEp6SzhWMXdaNmlYcnd3ZkZvVUt4cTJiMm1ncDBCeHFP?=
 =?utf-8?B?eFN0NlpwOWV2MytDR014T1orbE9sbUJRd3Zocmx3S2Y0Zk03a29vekoyN2JF?=
 =?utf-8?B?dTdLUDdQM0RzWTlhbjJKRUk2di9zLytObUx3c2s3Q0RmNFJRVDFHVFNpRDBF?=
 =?utf-8?B?cXdlc0Rsa05lS2hBUjVTUWpRSzNkVkF5ak1wQmt5NWVRdmU3eGNCcjEwNkdL?=
 =?utf-8?B?RWVnMXlyclpWNDZYN2poU2xSR0lpbWhZL2d6K0hkQk9hMklhcVNMT1pIc3cx?=
 =?utf-8?B?MWMzNWg2WHNyek9EMHlkang2YTJieW55d0ZYQzVhSVdhcHFPc3V6cExlRnl0?=
 =?utf-8?B?Sk1ZYUlJcHN5Q05rdFJuVHhrWFpVL0NxWVg5VHAwTkNsczZRclk4Vm5RQUJi?=
 =?utf-8?B?N1FodWlzeHF2Z1JzODVFekRoYkRRNWVIZTlhSktob240T2pYYkJnTllFcWIy?=
 =?utf-8?B?WVZucUhHRWZuTi9XK2szWmk3SDJsenlpQ1NzZmladzg0b3hTQXFtNWp2T2lt?=
 =?utf-8?B?V0pFUW9vNCtDT3lSc0IzTWkxWU5VWDZNMTVncWpMOHEzV1gxWXIxMXZuY3k3?=
 =?utf-8?B?Wlh4bzB5UjUrV1NtVmdwWjVzOXY3NWlSVFpibUdKSDZyeGNhdnNxSDRETFU0?=
 =?utf-8?B?ak4ySTNyTU02aXRFcWhiVDNDMWFYV1pndXNwNC9FdE1ncWtPT3Rqb3lhTERM?=
 =?utf-8?B?OXJoWGdYOCtxNjFRZlFOMWRqMmFWS1RkNTJRVFpNdG1KdDh3dUZHRTF6YzBY?=
 =?utf-8?B?NlhhU083NitrMllibmRnem1xYmMvZ2xaRjArWmkyaU8waDFUdDVqdkZUd1kz?=
 =?utf-8?B?OHZEaGRlMDA3dHJNZXFlMDRYdlNZcC91TVl2K0pybEZHTkxudS8waFdjUUl5?=
 =?utf-8?B?UGhNclhCOHBoL1l6WThVQk9qTEtPanVwdDI2UFpyb2o2Z1N4M043ZWNTTVdN?=
 =?utf-8?B?Wi9MczVHV25oYVBqUjBUTWsvcDk5WkdJaE5ZR1F1ejh3S04zUnhTUkIrbC9P?=
 =?utf-8?B?VkpIbS9DeE11VzdSalJyZjZxMm1wM2J6OWdDaU5reU1oMDYwNnVwSmdOZEVE?=
 =?utf-8?B?ZkJlSCtuVDFlbnYxeU5aYm5XZ2hpbk84YVZSL3NZUktIZjUzQlJ1SE5NMlhC?=
 =?utf-8?B?M0gzNWN4NTdKejJhc0FhVmo4a3ZPRkNEM0NGZDVBKzB0dFQ3T3J5K0tYMmxs?=
 =?utf-8?B?eEtTbVZGSGpMWDVmbThTY2ltOGUrVEVNRWkvOEx4UkV4R2loTEtXWDRPcEVZ?=
 =?utf-8?B?MkhZT2o2T0F6NXQ2ZGx6d2ptVkNiL2F2T2E3MVFkMnh0cTNETmN3QW9kMmRW?=
 =?utf-8?B?MDJ6U1U0SzE4bVZHczc1ZG5yaFJPVkdyamlONTFzSzhmQ1RXNlQrU0ErWnpl?=
 =?utf-8?Q?ejEblwRx/dG87tdEQjZVpsfTvIqsd7t3Brs1OyikvKmqh?=
X-MS-Exchange-AntiSpam-MessageData-1: UtMuCrvf/8DVeQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d4843b5-0deb-4027-2dba-08df5984f8b0
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:52:55.4929
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lzqhPpWrfVCyx8hqAA3ATtkR/GCPV/dDQTPWtUIu5po45GtyaAbuHFQy4w2ba/M4NTfxIg82WgNydUx7E5yLIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7978

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Add the generated r000 GSP firmware bindings required to switch the
> driver from r570 to r000: heap parameters, RPC header and function/event
> codes, WPR metadata, LibOS memory region arguments, msgq TX header, GSP
> startup arguments and FMC boot parameters.
>
> Nothing uses these definitions until the switch to r000.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> ---

Still r-b but it might be good to clarify in the commit message that
Timur's upcoming series will delete some of these (or we should remember
to delete). Because currently these are r615 specific and change in
r620, which doesn't make sense for a stable binding.
