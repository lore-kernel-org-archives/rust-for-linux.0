Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969423;
	b=ajidxbMHPPObTJaUmiSh7t1YAG75JUIQZ6B6hI/ujhX6leNvsqjYDi2/Nx+O5y7bs4He
	 w9u2PhpaLQ54gT8Cp6RT0SX1OJanje0Vo9vcXgfvQybu8PEdPCze6z0w53c/Vk/Clbg8k
	 iHwLH8V3TBvR9dcXuUjnym5wcFYHxTNba6sul7estuft3kZjs/yp9dXw3v+IXlMTkr0kS
	 CoIq6V92p3zl90aqmcFvOF4wSeXXwWkvSIFfHk5Jmiw1Nhe8BDtNQpKUxd6qGzet8KLOu
	 v5UFpm8zysqxMsNjTeTxFywmUg7kYUj0rSH7x7ylMvxLqg2syPiLqUUnU6mIALxLCPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969423;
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
	bh=+VXQlqp4GV+Q4qhnWzkbjRZTJ4OaIrPC5eojwZ0VdFM=;
	b=lqMs4Cjw9eMWtr84JG+Em8prLu42kvRLh48wtk2Rr91kCnnvABwk0fAEXJW6T6gAoQeA
	 hDq7DmZPOBUGkmpPwJ/XoDfutQjLn7zQ+kDxjrhvRPl028Lerc0zPrWD2s+Z1XNX/M+Mk
	 6psZnGfTGhT18SjTdPsP91ZnFpPVximBSHzxXh4FSpY/abyXTBygput4aycr4kc6LP9kh
	 izjHno3H8Gdl5YNi6Gb+t8Fg01w1y0MnDVxF6IhMIKXPmJPQ4OKfNib2RH+wz75cIqQpC
	 MXwAG0UXW4qMZdTWrNkEVn+6fVEFGQ6oqTCE9dWfImELgaa+EXDpOmQlA0jJxaMEJLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EUtVu2HT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7203B606A686;
	Fri, 11 Dec 2026 06:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7203B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EUtVu2HT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yrtoHzQul317KtLBwudc4EUilONVaIRgDF0kgcEfPWM7W+MsjMaasbnur7P077zX3pkXKo3xXZucq32dq5EqvbwGh2Lx/FMj9W5t5VWskU0dZsTPoHPmwqQi6x3QTH2VDLoIXhSWw+RKDtFR2LT1SJTTZxlHCUeGsNuTWzFvgi6TAnMy3ROU2jvfxYX9/vyiNfJNnLFVBtoPYx0hdtr8J7zzFbqHBg6JwQKKBAWUZQW7ObqiHyLDrQvbhNISZ7tNNoPAio1gl/oo+U1alEtt1iwpJ0XrS47Xz3On8Ssn5zHh+OSuG3St950Iq0ngjNPFU18X1xOqhy2dRMjVX9JOrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+VXQlqp4GV+Q4qhnWzkbjRZTJ4OaIrPC5eojwZ0VdFM=;
 b=cq4RjTv1oIB7hE8yBFbkTmRwvd0vE/wf58P+e+LyaeA0ZxFTk74In+DwuIaED3FWWaoZMjxZ76/1T3dXFK74TYmdIerAdYq7+qj01hIZHXDu7XVAZJ9EtwYr514PvWg5Z57xb6yhkMn0wHnUq3iidwIfQmJqrp7469X/IWdNVrxHWBVvfP6jqK0VzncwyJcZMiIjf8EbXfMrjovDy6jphRQpt4cLFwQ/YUlvMndLRZPwiSXTgzDPinfGMEZYwlBmU/IcigFoF0xK1IN+V14McemQuIJvcFpeGlt+3lVknarK7g008i4KjHOxtetlJiV9nXUQ8Zus7rVMz3EyiDMORQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+VXQlqp4GV+Q4qhnWzkbjRZTJ4OaIrPC5eojwZ0VdFM=;
 b=EUtVu2HT3pCbCk812rtrQSclfefnn2hvfnPEvbgPrxhZrgeEu5EEfobQnizXHVH6ini3P7L6VPb9DmLcdoyVMIFPgqvf4CFQ3/gAB/1z8ocyR+hjMdmqw9+/KiJnoq57aWGlz2cx++APGh3HWA2ajXuD/Zz4pHI0H/nZDTL1KTUpvl3KDb+fuNijwyU9S0Qlbp9foI+vun40CwqJROuIvO6S9EfoH8qaVJpczn+GLdcnfn7b7oZKYiEm9SzTT47YrO6SPjHMxrgsIxeUQD/6l6oNASLWO/yQBSjia2j0vkwoFICRmz6DoSmI13pK95G0gVaWeYrCt2XF0sCNuHUm5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS2PR12MB159464.namprd12.prod.outlook.com (2603:10b6:8:40d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 06:10:09 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:09 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:37 +0900
Subject: [PATCH v2 08/17] gpu: nova-core: firmware: add the ucodes firmware
 loader
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-8-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0093.jpnprd01.prod.outlook.com
 (2603:1096:405:37d::12) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS2PR12MB159464:EE_
X-MS-Office365-Filtering-Correlation-Id: 888e4d25-cf12-481b-d3c0-08df574d68a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|22082099003|18002099003|921020|10067099003|261022113327099003|261021121427099003|261009223027099003|261022115727099003|261022075727099003|261026121527099003|261102123227099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	7tc3dXQ7FAZICPAJgXP0o/8wu73G/8sCHfTFfgwi9q9TDJY/VsLCrizLvM7zKMNMl+P6TCrKgfALNFm9NlpgRy0PdbI7HpkPWiX09V9i+5YMp9I9Kyze1svbksYquPJE60XpGRmsALJPvTiPB5A6cGUlQupb/mOknDWjnGMci0mifqz59Xc5vun0DMnJ38az+0uAj80S2pn/ukAnOiKHAmPhumO6G5AIQ7lj+nbkTPszEnFhfaZikH5DDTAkIRQGlImRqOsTYC1op4ANycJVv8SaE12rPW7mHGou8WgjlwO2ZQ0hcb0PlyhzqgNLvTtsW9IbAIA5o+7MvozKN/wUdOeg9FjFYQo9Za4wDm9eoN6lQXcdAOAIniQjYzJmxMwBRZ9bf8bRHJiuZuDBfcGvt8Ftzrz6GDDGaYollHnm4gyi/QyQV8oba4ak99/qdgyW0D7J5Zaqa9OIhjtC9rzxDO4/lTT1wZU2k7D6/B0kZkTe8BzzB7WV4W2j0pwzZ5zBn4Ow63Cf198QB+qx5IIJ1o2y0hqi9y23Dg8z/yAIbG27FT10D7rqzJ0IGKNe2a+OEKQ8CVejBvIHTODMi3K/Cls4Ifsbkv1QmC2hgJqBi1bd2G1kRIeaPhYOEQsa5+XCnZKw3vZdiXZB87HZg8zsRGWMKRw4txw890lYN/s6qO8yiz5r9HJul3hWdHGgFzzGfBR/C1GIPvLxM6g6Vcl1gQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB6858.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(261022113327099003)(261021121427099003)(261009223027099003)(261022115727099003)(261022075727099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cHM0OFU2eXkzcUZ0ZlNsci92Sm5SVE9WSGdQRXV1QmdiSVp0QXJlRDBvV1VV?=
 =?utf-8?B?YnFpNXU0R0RHWmZWd0dUY2hkRmNFMUY2Q2FnRGNvOW5uNzFCYU5DUHgzam5N?=
 =?utf-8?B?U1RTeEw0bzNFdW41bHM5b3BxUXVIZ3p0MVJ5ZlBMOExoQXAzaVJDcjZSRkw2?=
 =?utf-8?B?eHFFQllRWWRncVFXR29Najk1R2x5SEljK2FPZHpTWVVXWXZzZCtoQmJpd0V2?=
 =?utf-8?B?MXhXN1lucnBraUFhSm5uU3JtbkVGN3gvL1BWZHZTSzczbFNVRUg3bkRGblF5?=
 =?utf-8?B?TXhuVzBlZmxVbEg2ZWxRRThZMHl6Wm55a1lEcE5mNGpWNGN4ejZlWjEvSU9D?=
 =?utf-8?B?SEtPVlVpQUVOaDZyc3hJSUQrQ0t2bGdKWG1pam9VM3BBOFA2RWtxbHIyT0Jz?=
 =?utf-8?B?dDkrQVNzWUx3dHdzQ1BYMUlqbmYwOStRQStvMnAwOWRpTThpSEJxVjlEM3pz?=
 =?utf-8?B?QVdnMHQxN2lrVUFYOTZtU3lkejM5dnBaRzlQMEkyZUI2a1lWVnUyZkdXZ0ti?=
 =?utf-8?B?UTRyb3NtWk5oS2hzVExQZ0ZiVWZSV09FQVlGOUVldFNQSVRNUHBXQnR0bHB1?=
 =?utf-8?B?K3MwWkFSaWJ2RFUycVAxTW5HZVZuM2x5OGxUYjJHVzA4bWxVRkh1YWFlZ0J1?=
 =?utf-8?B?My9pM05OYy9RSHJIUkliSHI5eHdMUm5wdngyclVWYS95Zm1lVDJHZUVhMURy?=
 =?utf-8?B?ZlRiVG9nZVoySGdnbDdlOWdDZzJIZzgzV2UzRlkvRlVkbG1FOGpZY0V3Tkxh?=
 =?utf-8?B?Qm1kd1B4bmF1L29VNW50b0FZNUJiaklkRnFlVVpvNVVzdkdOSUgrK3JsTWJw?=
 =?utf-8?B?SHdydDNpQXZ6SU5GSEJaajNwaFNURkxTdFlkc21GYTRjNkZZNEJDSE4rbklj?=
 =?utf-8?B?UkJhOHBOeXBycUdrY2F1SXgvQnBkcU9yN0VNR1BwS3ZmVXpBL1N3T1o5OEQ3?=
 =?utf-8?B?M1QwTzVhTmtnQjg5T2dSalVMKzJMUDNzdElGRHd1Tnc1WTRyMjVCVTFiaGxV?=
 =?utf-8?B?OCtCNXdWRHZMckc0NWgzNUhoV0ljSkJ1VDRseloxZUtnTG5vdHRROWt5ODJK?=
 =?utf-8?B?L0hKSnNZU1huYkZ0TFM1RFQwejBWSGgwQmhKdXI5R0xpMi9PcUR6ZUt2am9I?=
 =?utf-8?B?YjBza2lCNk1LVitsQmtydUhOUUxNaElMdmpNQlhCU3l4ZStrTGpRRDdVZ1My?=
 =?utf-8?B?T3ZNQVNNejFSQjk5SXhrRTJvd212enN1RGV4NmxJYStoYXp4WWJVMm5wQ25K?=
 =?utf-8?B?Wjd3UDhQSnpHZWVyU0ltQnNJTjZ0VHhPdmpnVVZhYy85czA3eFFkQ1owOERZ?=
 =?utf-8?B?WlNtVmxxakxpbDJlVXRlcE9kSXNHaXE4Nlk3MkpqczZkTWpoa1piQk5NRHky?=
 =?utf-8?B?aWJFSmJ0SVlydVZBcWNxc3V0ekV5RlFHWitFbDZNK2d6dmVaZXRnZ3BqamFj?=
 =?utf-8?B?elZ1WEtJVFdtT2s5a21BYysxbzJoMFdnRDR5Y3FQR0NyaFRuak53c0pGelhE?=
 =?utf-8?B?TVA0dVlOaFk4a1k1TWJGd1d6d3k4TGZTNEdWTmZTZlA3Y3ZrTlo2NXU2NEFQ?=
 =?utf-8?B?eEtQL2g4WGZOdXR1TS9iY2VDU2tPNmsrd0hZYVVHU3RmNHl2TlA0bitRMkJE?=
 =?utf-8?B?Q2JSN1BEMjR4OU91dTk1d29VUWF4ajgycVk1RkFZSTJBUGpwbjBHS3kvbEx5?=
 =?utf-8?B?Qko0OWkxT3I2OUpvejgvelltdERkWE5aaHViSStBUDZySWcrZEV5R2tidXIr?=
 =?utf-8?B?QmtxZURKR2RUMlF0aGFRWVFLbjh4VlpqQjFVWFRrVHlpdks4UHpRTFRVc1di?=
 =?utf-8?B?Y0ZscThKbjFPalBlWTA4Y0RscjBJbTBobUtTY2t1UDMxeDhzZmtBSS9UVTda?=
 =?utf-8?B?d0hJcm4wNDFQeEhGUnRBMm42MHlKcXJnd1pianYreWpYVVk4YzA2a0pRSnBv?=
 =?utf-8?B?RDNySHpyT0E3NW1zdkoyVm9PbkQ5WHJ6K2RvK2RpSTNVUzY2S1lneU5XQm9r?=
 =?utf-8?B?VHZqbGMzakJqek5zNnBxemJrdDNucXhITHN4ZlBRMjhDKzR3RDVoT1dQU1F5?=
 =?utf-8?B?SkxNaDdBUys1TWxNakc2UFV4SmlGWVA1QldYY3AwL0VOaHZjQ0hOMjBLOGJh?=
 =?utf-8?B?K2dtWm9rVnJQQnNlWHdJcUFVUGlFcSt4SElpYlVWZFVqODhFbXIreVBzL3Ax?=
 =?utf-8?B?QVZYcjM5SC9PbEpIOW1rdTFuaTJKV1B0QVZoMHlvZHR3ME10UzdhVjJ3b3A1?=
 =?utf-8?B?b0o3VjVvUUNyMTJKVWYweHVxZXYwbUpKanI0aDNkK09INXo0QXp6RG1sbXRw?=
 =?utf-8?B?WkMzNHVjTXdweXdnUm9ObFB6c1dxUUpZcWtrMTFwTi8veFZZaG0rbWtWQ3Yz?=
 =?utf-8?Q?EwGciILdJrAXiVq3spKB054OmW9xngm67FkoNi4wHHO8g?=
X-MS-Exchange-AntiSpam-MessageData-1: RjAlsGKVujC0Vw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 888e4d25-cf12-481b-d3c0-08df574d68a7
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:09.1536
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QD5WYDKiQbShEUqq+4yOtyTswFkhxicVOG1BK6AIFwjPrL3bdDfZKZJkww2+z4uSTTv16N473hQMNb9j06rWIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB159464

From: John Hubbard <jhubbard@nvidia.com>

The r000 GSP firmware includes a ucodes image, microcode that GSP-RM
loads at init time from a buffer that the driver maps for it. The image
is described by a TLV whose FILE tag names a separate file and whose
SIZE tag gives that file's length, which is the convention that the GSP
firmware image already uses.

Add the ucodes loader on top of the TLV parser. The loader maps the
image through a radix3 page table, as the GSP firmware image is mapped,
and the image is required on every chipset that nova-core supports.

This is part of the r000 support, and dead code until the switch.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware.rs        |  1 +
 drivers/gpu/nova-core/firmware/ucodes.rs | 66 ++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/drivers/gpu/nova-core/firmware.rs b/drivers/gpu/nova-core/firmware.rs
index a67c1b5b6459..9b32fecec8ca 100644
--- a/drivers/gpu/nova-core/firmware.rs
+++ b/drivers/gpu/nova-core/firmware.rs
@@ -27,6 +27,7 @@
 pub(crate) mod radix3;
 pub(crate) mod riscv;
 pub(crate) mod tlv;
+pub(crate) mod ucodes;
 
 /// Structure used to describe some firmwares, notably FWSEC-FRTS.
 #[repr(C)]
diff --git a/drivers/gpu/nova-core/firmware/ucodes.rs b/drivers/gpu/nova-core/firmware/ucodes.rs
new file mode 100644
index 000000000000..153bb5172903
--- /dev/null
+++ b/drivers/gpu/nova-core/firmware/ucodes.rs
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! Loading of the ucodes image, the bindata blob of microcode that GSP-RM loads during
+//! initialization.
+
+use kernel::{
+    device,
+    dma::DmaAddress,
+    prelude::*, //
+};
+
+use crate::{
+    firmware::{
+        radix3::Radix3,
+        tlv::{
+            request_tlv,
+            Tlv, //
+        },
+    },
+    gpu::Chipset,
+};
+
+/// The ucodes image, mapped for GSP-RM through a radix3 page table.
+pub(crate) struct UcodesImage<'a> {
+    /// The image and the page table that maps it.
+    radix3: Pin<KBox<Radix3<'a>>>,
+}
+
+#[expect(dead_code)]
+impl<'a> UcodesImage<'a> {
+    /// Loads the ucodes image that the `ucodes` metadata file names, and maps it for `dev`.
+    ///
+    /// # Errors
+    ///
+    /// - `ENOENT` if the metadata file is not installed.
+    /// - `EINVAL` if the metadata is malformed.
+    /// - `ENOMEM` if the page table cannot be allocated.
+    ///
+    /// Errors from [`Tlv::load_file`] are propagated as-is.
+    pub(crate) fn new(dev: &'a device::Device<device::Bound>, chipset: Chipset) -> Result<Self> {
+        let firmware = request_tlv(dev, chipset, "ucodes")?;
+        let tlv = Tlv::new(firmware.data())?;
+        let image = tlv.load_file(dev, chipset)?;
+
+        dev_dbg!(
+            dev,
+            "loaded ucodes firmware v{}\n",
+            tlv.get_string(b"VERS")?
+        );
+
+        Ok(Self {
+            radix3: KBox::pin_init(Radix3::new(dev, image), GFP_KERNEL)?,
+        })
+    }
+
+    /// Returns the DMA address of the level 0 page of the page table that maps the image.
+    pub(crate) fn radix3_dma_address(&self) -> DmaAddress {
+        self.radix3.dma_address()
+    }
+
+    /// Returns the size of the image in bytes.
+    pub(crate) fn size(&self) -> usize {
+        self.radix3.size()
+    }
+}

-- 
2.56.1

