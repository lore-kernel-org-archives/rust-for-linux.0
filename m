Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823831;
	b=anoorUiU5QwFoREeTUAf+D7vsu9lU865vHAliWFOyrcDgLw2w+JIy/ovj6TL1gAdVbk3
	 MOTfUFrxxonzi+a2wk4jGfi7LO0cE0KyZ1TeThCn2k1fkWdEdVy7+DMPMAiMHQJJXmL/I
	 oYvjY+PyYB25iaJ1phmVA2xvUtiEMNDDtWQBLKk5hi4fNP1EbpVX+kzz83j9XiAr9ODDu
	 d4FOVN3m+YaLLN6l/mRBeoiveYKsYo1jvCN5jkGwDLPRe4XaJGoKvs/OdodOkvKt0/Uza
	 0zEa54vBUWmM4tKWzqbkFYdgqSeX2cNaf26C50U4zg10VwwmvmRFhkRbtqUS6DC5lzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823831;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=GttuI9GrrnaNCROLhMjnNvjk1CKZNjH0v8U0Fqt+k7w=;
	b=wxLv5eJtZDhQuMLKADp2GuTcqgBJ/ZFk7KikEX2T9JXv3DSSpUuS61k9WikgSeQ/OGls
	 Ot3895OwzGaejAyo47AS4GQoxQ3Wzo7xqblbBXI9gU4p+YGhtydIjQywbFyLC9eeKm/xE
	 n0uTbpaNBFoa34qcLR1GDcBiFH8rmmZdGsmHu/3SyZdjvmj7uENHEl1Dy588fvXK7n6oK
	 fxlZuZ+KWygbeFJezIsV/LLCfn7ggfr2fGmZAdZAM8ifqH1pumbCtObw9K1L7uOxrP+h+
	 x/Abajr3LDOzZ/RZoo5xgDIvUlb7HL7Y+1kl2SzIzu0hA1D7AZqFtrCm6XPXonsfvlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n+sQnRct;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.36
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011036.outbound.protection.outlook.com [52.101.57.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F94606A686;
	Mon, 21 Dec 2026 03:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F94606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n+sQnRct
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uaq/9dtvQYYux796ef7JhEilAWTuXcRIhzHk/tXK2vl2flnXX4MxnzbfREHk0dbgMqI1vkjn6daA95bKcvf1W/79q2nXtJeXePHPrmAJdF2O9ZIXWpfU7QIBTmeXLCZYyASR+wucXp2VCcVZxAWrLqtaeqnfmt+2UebcAez0tqYKDMCRi8oLq5qUBzDcXSNVQ+u7r/9nJW9y1jHVMS6dzeToEbxOtUl/qUMxWhXixHcpp156v9tmKCeGBusya91gCwJum2QHsg7wHB/cZ+SyJDHArVfWAaf1qYV5lmVT9mxQDtsse0VHCrefTc7wjb+vo9MrXzUGeEqEdNsDyizklw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GttuI9GrrnaNCROLhMjnNvjk1CKZNjH0v8U0Fqt+k7w=;
 b=uahv7pOi4l/AGMX+3LP04PnMANZgcDk0xJoD427WfWmnhgh668B5i40g/SSISWyhoWab/8kgCQ1//oDVQl+yfcv8AkgxgWBuuMPgFkDf0ggDyZWCxZpxHuzIbJdi+ktHdPYnN12WDVnVwSp4I7H1jdNE7rfzD4irS5OmH3NxiibRpupedk99vB4d13VoxY2qC/gNi87gs/lBH+tLghbSNaIn579QQu9OXQgJ/R93qRF5FdtZ43lLm3J2QmI51zcnOLWQxOqcDjUO4K+sW92mWCALv9Taeci/lUVI0v8nMcosRwQPnkO6Rh8Y+DAQhEOgrHFi9eg1mwYGtxwg2ytp9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GttuI9GrrnaNCROLhMjnNvjk1CKZNjH0v8U0Fqt+k7w=;
 b=n+sQnRctiTJKBjxWrtSKsWJvD1Ihtu0Io5k79HBLRLDOcyAvkboDZZtNvkfkIoa7ull2lO4B6sO7wEq03jOB6nAOu9UXOyj5IWPE+udJkKTdRtoCOByHy2pwODgEqiIwAQMGinnLIJYmSxiy10LfcAbyGOUX/6R4LK7I23qVcBaeYgIr71HLKg9UmiHyOECl9vpZIh8iIfqq70L2K2F9bTi+eKV/6oELlWAS3jl3RFHFq789kSjNk6Ame24nUIZnmIC7wkj2DEy6264VbqM2X8C5sKl6Fw3psDq8TOMtjOrrv6DLIgGvCpJlO5LxuDoRtXNuXhyMk26IT2HWKFwJjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:25 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:25 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:08 +0900
Subject: [PATCH 4/8] gpu: nova-core: gsp: derive zerocopy's `most_traits`
 on bindings
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-4-9d65b236783c@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
In-Reply-To: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCPR01CA0178.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|BN7PPF9E4583E15:EE_
X-MS-Office365-Filtering-Correlation-Id: 09027bc9-3e56-4391-d303-08df5f12c052
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|10067099003|261009223027099003|18002099003|22082099003|3023799007|921020|261028144727099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261021123027099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	0tBN9nWIl1CORfTiS5NhGUmq4t5A2jOg6PAEGnIOvL5BAI0BhYet1WD1Z9U8Xh+gAWr5w9D9P5c2WbCIRjm6QXaf4jeTncQ/zec8WTdHhoZFavsBpUsitSvsBf52C8q9KpkDoWfKR2IxNzR/7ejbVyrnadi/C4HHd5/tc7i0nQhc7Eq3wRd8Z2NmRIBtv3BuvSrUSO7CL1eIW71t4YYiDg7Whyo666TX19cuWj4lJfG8P2R5dDvE4fYL3A0zAep4SMiW4wMLqa8yE36rLcuePQAFYWJCvLXv5larmvm1y7+oyslY5IEPfHU3ThI9H40/k5UvmZY31BYIbnkFeduFJFm7HmFevlbLl4ETBfcsWmjNr2Lxd61gPv0fLnQtbSRL6kJy1gaO/mA+PDm2OMcDCr307t8Jdg1Ka8zf0Wqb0INsSXlB0YRrV7DMG6f36rooR0ED4z5wAQhxQR52WggGeb7T40FlLcUvyDHD6h3S00lMrV4StJdFccT3s6vQPSp/xy0QDAnX/FF8drHg/4irxr4bdCvfZ8P73ZMpAzz4X4DOy9CzBnfJymTtB9rnyGHvgZsD8YAXBgByY1zstHtDmSIFE2VGEFIDhgVB3pZcP6IOCUJ4ynz1Ir+jfZ2a5xTpGH9TG1WZG9cMhC/sAY07iyUVpdnkFqQU9M5VpDUf19qohpMRugbM1t9c1F3THac4kWJUX4YN22ZLy+Yiq6Gq+Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(261028144727099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OW03Zm9xRmx3RWRYNXU0Sk0wL09iN3gyUlNaRENqcytXM2NmUWpmeGZ4MElX?=
 =?utf-8?B?eHJ2T1FoTUZVRHBObUprbVFuMnRJUWEzdFhnOHUvSnUxbHZ1NHQwR2JobHBS?=
 =?utf-8?B?TWxlRkNablhKUURGaEZHY0M3U3g2RUdSWDRmZHQxTWtuRnNURVpCdmZFSXFw?=
 =?utf-8?B?VW9hQjVSRUl1b1BoOTRuN1RzelJmM3BKU1ZWYTZtdW94L3l2aVFIcklGWHBK?=
 =?utf-8?B?VFExd3BOaFlqTVI2aVlCdEVLU1BBeWhLMzVVMXNkSy8rQWhtMWQrNDFPbmhW?=
 =?utf-8?B?ejVCNE5jbGYyN01xV28xWGxmaVZjMGhZb1lqMVk3d1ZWMkl1MWRnbHVVZndv?=
 =?utf-8?B?c05JTkZvbEpHVG9taTk2ZkpvZnhWNnRndlJmaXV1RzJDOUVoVHI1YituK1hJ?=
 =?utf-8?B?YXBNRHdyS2NYaWVzVllaS1FXWVdHVGNhNkRMNjZIeWtMc2tKNGNiRUlYWmQr?=
 =?utf-8?B?M0tDVVoyM2tVOURVZlVPZTdMY3ZpRHJyVjlqbjJmWStoWUJSSnM4dk9xSXly?=
 =?utf-8?B?NzFZTTF1Ni82STZpYlo1aC9qRVUySFlpbnRGeEFrU0dkNzExc0RwK1dlaXNu?=
 =?utf-8?B?K1JxRE8rNjZIOWZ4cHJXblpYb0lLRGt1cSs4NFlPLzg0VlEyZGNObXE5dXNK?=
 =?utf-8?B?OUFNbFZpak9LK1Q1Y1hVTWpXY3hCazk5REFhNVpPN1FRQngwdWdtd3JBbDd1?=
 =?utf-8?B?czZnUnZjY3NiaHlwSnNzaGRrdGxiRFlqSnEzclo4UkRwaXpya1VoZG1pQ2Zn?=
 =?utf-8?B?aGt3dDFndzFXN0kwN1NmTUpvVWpBWVYwSUhvUFpJZUdDYW1CVVNoT2YvdVNC?=
 =?utf-8?B?UTFDY2hkeVp1KzJERlJnNm5CbUswYUxVMWlyVUpHWmxTQ0hzWERSWjZvNnVj?=
 =?utf-8?B?RWpUOUk5dklwM2RlTnYxQzV1UEtQdHBTQUNhblZjTnlDV3h4Y1kvenhITkJN?=
 =?utf-8?B?MFdlUTk5MkpyU2RaVmJ6RUJtMjlLNjIwMllneCt0WG5CeSt4d2U2RGtqWkx5?=
 =?utf-8?B?N3ZaeVZhTU9lVGVXRFpDZ0RxMU9qODMvMDBVYzNsdERTdEt5aHhnSmF4Tktj?=
 =?utf-8?B?SWVmUjNtYXZ5a1JISFdCVFZBay9lQzI2d1JkblNwNFd1Y2YvR3hqSFlWQ0Na?=
 =?utf-8?B?YnlqcG5nUFpXVE53eEpGZE5vc29BWmpMbzljL2JVTEFDZmk4RVlIWGJyQlI3?=
 =?utf-8?B?ZDEybFRmWHZpUTQyUkh3T2ZQVVVsYmdGZ3FxN0hXNU51bkUwQnBVZ2JRbTFJ?=
 =?utf-8?B?U3BJeXo4alNtMVdSNk9GbStjQVdpWEZHTFpOMW96emVyekFkMXF4N2ZBWXMv?=
 =?utf-8?B?RHlQYVFJb29ISmJhSDRqalZQN21VRks5UmlBQU9UQWZvYWZaM1ZYWjVFTlk3?=
 =?utf-8?B?UStEbjlDaDVuamlsdmQwZ0hCV1B5YnBJeWhBNzRqeDFzMlNkdUVkbERKKzgw?=
 =?utf-8?B?SEhoN1E2engzakNlclZRaXJFcnBTeWFlemFTa1VhdDhjR1E2dmV2dVU5Y3Zq?=
 =?utf-8?B?bngvZHE4TGQwMTI1alZnNU9LQ21tSzlhdEE0VXgwampWa1E1WWNJLzlIYytH?=
 =?utf-8?B?WWZYd0todGZHUWliQmlzSjZxNy9lNEVEbU9FOUhnazhIc0Z2SWtlcmFSZ3BN?=
 =?utf-8?B?YXNvQTFqbHRjNDNpZ3JicFUrYzByL1NoN20zMTlpazU0ZE1CT0o1bC83VGtL?=
 =?utf-8?B?aVFEV01mc2x0R3NnQjd3Z3h0UEJJdVB4OTEzbDdaWVVhNkdwN05WMTlJT29Q?=
 =?utf-8?B?WVJ2VWdOOXFuTE10MjQ0NlA3RlJSVUZaLy9QN0xLUkRlYmU1dDlRWXlnUjBJ?=
 =?utf-8?B?Yk95T01vZ0trNzduY0lGVWFsRTdmY1Izdnh6SHE5N1lSaHVuOGRxWFhzMXF3?=
 =?utf-8?B?cTNQTWhHaUFtM3JGNEpwV0FRRlc2Q0wwWE1ENjl2bmpNcVBtdHh6ZzM0dmNC?=
 =?utf-8?B?R2g3aStaMkNzTm1RTXB3b0pLczFGa096VjRNM25lYjg2T1QwRUhvOFRNcllE?=
 =?utf-8?B?MS9iUEZQQzZ0ZVBFSXZHcUJMTG1xM2pmaXdzMjIwQUNXOG9vM0xydlZnSFY3?=
 =?utf-8?B?U3RoWExKVzFadGcvbC9Cd0JkeDVYUlFpS2g1UHVhc1JaUjkxR1djTEpmeVV2?=
 =?utf-8?B?VzZUZnptZktzMjlUbmY4YzNZc3o3WHYvWnB2akxzN2dRVGVBVWVaWUVCQ1pL?=
 =?utf-8?B?MTJnS3l3TmZxZyszSVRTVEttekVEcmZKNmxmdXhRWUlIelZpYXZtS2lIaHpk?=
 =?utf-8?B?MFFQMUx0UG9LMElwNnVDei9vRThJRnhIWmUrYmRFL05GYkZDQ1hqNDNrSzRa?=
 =?utf-8?B?WGVONW9ocjRhQy93MXBoQWhlUklZY3pYTmQxaElDNXR5UnVhN2YrZHFvaEhY?=
 =?utf-8?Q?42mvKsy01bba9MG6yiQlg+ybkURKSaiQvrT29kMkdSQwi?=
X-MS-Exchange-AntiSpam-MessageData-1: cnmhqhWUL+5Ijw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09027bc9-3e56-4391-d303-08df5f12c052
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:25.3909
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: loaJGrpWL2LJ1vra7hWsa+Vjf7dHtoTrvzHw/7rnuLbRlIkcFf7o+C9hyHnpRAHI99dUn/m91Om0YRfAjwpdIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

Zerocopy's `most_traits` is a convenience derive macro that attempts to
derive all the Zerocopy traits that apply to a type, skipping those
whose preconditions are not satisfied by the type.

In particular, with `zerocopy_derive_union_into_bytes` it enables
`IntoBytes` to be derived on C unions, which is a requirement for
nova-core to be able to use Zerocopy everywhere.

Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 71 ++++++++++++------------
 1 file changed, 36 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index a40b9faf5ae9..74971f344dcf 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #[repr(C)]
-#[derive(Default)]
+#[derive(Default, zerocopy_derive::most_traits)]
 pub struct __IncompleteArrayField<T>(::core::marker::PhantomData<T>, [T; 0]);
 impl<T> __IncompleteArrayField<T> {
     #[inline]
@@ -31,6 +31,7 @@ fn fmt(&self, fmt: &mut ::core::fmt::Formatter<'_>) -> ::core::fmt::Result {
     }
 }
 #[repr(C)]
+#[derive(zerocopy_derive::most_traits)]
 pub struct __BindgenUnionField<T>(::core::marker::PhantomData<T>);
 impl<T> __BindgenUnionField<T> {
     #[inline]
@@ -118,7 +119,7 @@ impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
 pub const NV_VGPU_MSG_EVENT_GSP_POST_NOCAT_RECORD: _bindgen_ty_3 = 4128;
 pub type _bindgen_ty_3 = ffi::c_uint;
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct MESSAGE_QUEUE_INIT_ARGUMENTS {
     pub flags: u64_,
     pub sharedMemPhysAddr: u64_,
@@ -133,14 +134,14 @@ pub struct MESSAGE_QUEUE_INIT_ARGUMENTS {
     pub reserved: [u8_; 8usize],
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_SR_INIT_ARGUMENTS {
     pub oldLevel: u32_,
     pub flags: u32_,
     pub reserved: [u8_; 8usize],
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_ARGUMENTS_CACHED {
     pub magic: u32_,
     pub size: u16_,
@@ -157,37 +158,37 @@ pub struct GSP_ARGUMENTS_CACHED {
     pub vbiosOverrideArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_5,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_1 {
     pub pa: u64_,
     pub size: u64_,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_2 {
     pub pa: u64_,
     pub size: u64_,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_3 {
     pub pa: u64_,
     pub size: u64_,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_4 {
     pub radix3: u64_,
     pub size: u64_,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_5 {
     pub pa: u64_,
     pub size: u64_,
 }
 #[repr(C)]
-#[derive(Copy, Clone, MaybeZeroable)]
+#[derive(Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub union rpc_message_rpc_union_field_v03_00 {
     pub spare: u32_,
     pub cpuRmGfid: u32_,
@@ -203,7 +204,7 @@ fn default() -> Self {
 }
 pub type rpc_message_rpc_union_field_v = rpc_message_rpc_union_field_v03_00;
 #[repr(C)]
-#[derive(MaybeZeroable)]
+#[derive(MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct rpc_message_header_v03_00 {
     pub header_version: u32_,
     pub signature: u32_,
@@ -226,7 +227,7 @@ fn default() -> Self {
 }
 pub type rpc_message_header_v = rpc_message_header_v03_00;
 #[repr(C)]
-#[derive(Copy, Clone, MaybeZeroable)]
+#[derive(Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GspFwWprMeta {
     pub magic: u64_,
     pub revision: u64_,
@@ -261,19 +262,19 @@ pub struct GspFwWprMeta {
     pub verified: u64_,
 }
 #[repr(C)]
-#[derive(Copy, Clone, MaybeZeroable)]
+#[derive(Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub union GspFwWprMeta__bindgen_ty_1 {
     pub __bindgen_anon_1: GspFwWprMeta__bindgen_ty_1__bindgen_ty_1,
     pub __bindgen_anon_2: GspFwWprMeta__bindgen_ty_1__bindgen_ty_2,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GspFwWprMeta__bindgen_ty_1__bindgen_ty_1 {
     pub sysmemAddrOfSignature: u64_,
     pub sizeOfSignature: u64_,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GspFwWprMeta__bindgen_ty_1__bindgen_ty_2 {
     pub gspFwHeapFreeListWprOffset: u32_,
     pub unused0: u32_,
@@ -289,13 +290,13 @@ fn default() -> Self {
     }
 }
 #[repr(C)]
-#[derive(Copy, Clone, MaybeZeroable)]
+#[derive(Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub union GspFwWprMeta__bindgen_ty_2 {
     pub __bindgen_anon_1: GspFwWprMeta__bindgen_ty_2__bindgen_ty_1,
     pub __bindgen_anon_2: GspFwWprMeta__bindgen_ty_2__bindgen_ty_2,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GspFwWprMeta__bindgen_ty_2__bindgen_ty_1 {
     pub partitionRpcAddr: u64_,
     pub partitionRpcRequestOffset: u16_,
@@ -307,7 +308,7 @@ pub struct GspFwWprMeta__bindgen_ty_2__bindgen_ty_1 {
     pub lsUcodeVersion: u32_,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GspFwWprMeta__bindgen_ty_2__bindgen_ty_2 {
     pub partitionRpcPadding: [u32_; 4usize],
     pub sysmemAddrOfCrashReportQueue: u64_,
@@ -338,7 +339,7 @@ fn default() -> Self {
 pub const LibosMemoryRegionLoc_LIBOS_MEMORY_REGION_LOC_SYSMEM: LibosMemoryRegionLoc = 1;
 pub type LibosMemoryRegionLoc = ffi::c_uint;
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct LibosMemoryRegionInitArgument {
     pub id8: LibosAddress,
     pub pa: LibosAddress,
@@ -348,7 +349,7 @@ pub struct LibosMemoryRegionInitArgument {
     pub __bindgen_padding_0: [u8; 6usize],
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct msgqTxHeader {
     pub versionMajor: u16_,
     pub versionMinor: u16_,
@@ -359,12 +360,12 @@ pub struct msgqTxHeader {
     pub reserved: [u32_; 3usize],
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_MSG_QUEUE_ENCRYPTION_TAG {
     pub authTagBuffer: [u8_; 16usize],
 }
 #[repr(C)]
-#[derive(MaybeZeroable)]
+#[derive(MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_MSG_QUEUE_ELEMENT {
     pub mctpMagic: u32_,
     pub mctpPayloadSize: u32_,
@@ -373,14 +374,14 @@ pub struct GSP_MSG_QUEUE_ELEMENT {
     pub __bindgen_anon_1: GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1,
 }
 #[repr(C)]
-#[derive(MaybeZeroable)]
+#[derive(MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1 {
     pub withEncryption: __BindgenUnionField<GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_1>,
     pub noEncryption: __BindgenUnionField<GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_2>,
     pub bindgen_union_field: [u32; 6usize],
 }
 #[repr(C)]
-#[derive(Debug, Default, MaybeZeroable)]
+#[derive(Debug, Default, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_1 {
     pub encryptionTag: GSP_MSG_QUEUE_ENCRYPTION_TAG,
     pub nvdmPayloadSize: u32_,
@@ -388,7 +389,7 @@ pub struct GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_1 {
     pub payload: __IncompleteArrayField<u8_>,
 }
 #[repr(C)]
-#[derive(Debug, Default, MaybeZeroable)]
+#[derive(Debug, Default, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_2 {
     pub nvdmPayloadSize: u32_,
     pub reserved: u32_,
@@ -413,7 +414,7 @@ fn default() -> Self {
     }
 }
 #[repr(C)]
-#[derive(MaybeZeroable)]
+#[derive(MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GMCAPI_HEADER {
     pub command: u32_,
     pub size: u32_,
@@ -423,18 +424,18 @@ pub struct GMCAPI_HEADER {
     pub data: __IncompleteArrayField<u8_>,
 }
 #[repr(C)]
-#[derive(Copy, Clone, MaybeZeroable)]
+#[derive(Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub union GMCAPI_HEADER__bindgen_ty_1 {
     pub request: GMCAPI_HEADER__bindgen_ty_1__bindgen_ty_1,
     pub response: GMCAPI_HEADER__bindgen_ty_1__bindgen_ty_2,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GMCAPI_HEADER__bindgen_ty_1__bindgen_ty_1 {
     pub max_response_size: u32_,
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GMCAPI_HEADER__bindgen_ty_1__bindgen_ty_2 {
     pub status: u32_,
 }
@@ -487,13 +488,13 @@ fn default() -> Self {
 pub const GSP_DMA_TARGET_GSP_DMA_TARGET_NONCOHERENT_SYSTEM: GSP_DMA_TARGET = 2;
 pub type GSP_DMA_TARGET = ffi::c_uint;
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_FMC_INIT_PARAMS {
     pub regkeys: u32_,
     pub reserved: u32_,
 }
 #[repr(C)]
-#[derive(Debug, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_ACR_BOOT_GSP_RM_PARAMS {
     pub target: GSP_DMA_TARGET,
     pub gspRmDescSize: u32_,
@@ -515,7 +516,7 @@ fn default() -> Self {
     }
 }
 #[repr(C)]
-#[derive(Debug, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_RM_PARAMS {
     pub target: GSP_DMA_TARGET,
     pub reserved: u32_,
@@ -531,7 +532,7 @@ fn default() -> Self {
     }
 }
 #[repr(C)]
-#[derive(Debug, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_SPDM_PARAMS {
     pub target: GSP_DMA_TARGET,
     pub payloadBufferSize: u32_,
@@ -547,13 +548,13 @@ fn default() -> Self {
     }
 }
 #[repr(C)]
-#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_RM_MEM_PARAMS {
     pub flushSysmemAddrValLo: u32_,
     pub flushSysmemAddrValHi: u32_,
 }
 #[repr(C)]
-#[derive(Debug, Copy, Clone, MaybeZeroable)]
+#[derive(Debug, Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
 pub struct GSP_FMC_BOOT_PARAMS {
     pub magic: u32_,
     pub size: u16_,

-- 
2.56.1

