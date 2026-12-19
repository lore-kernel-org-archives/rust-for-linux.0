Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797652054;
	b=ffMBY9p0ZG/C8eXQj6bLxGBUYLyYYq/S44nTyQO5W7LiSbA+rwt4VufPhzqUf05aYmuz
	 9Uvxjl6jBECrVwOBGDVcORbzR4mBb8QZ5zcG/Zfkwt4SiwREB4kq/MDaxAV8Ai4nG/gVL
	 ZI3TTP809eBoWFrzTZfSi5zVRozNf1A/42MZu+jINb7tzaVrCfmWnNyXVpRAdxZ0lZsRp
	 pvD9UMUi+PJOmsEHoJuKFDQGc5majwXSIKc2utv3puuXVW46X9Lia3fNge6FKsG2ITg+j
	 g30+Kfiqm/ReqMRJPkC6jNAxg9FpS4Zpr/hogM7yU/StvZ3m/w38r7iM6syj1/w6nVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652054;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+elY3ScmVBm7dmcy2WT+iZG3ptsMLSOz3BgjW2AU7W0=;
	b=lLhaKQJY5Qn9QILPw+cL+9cpAQpWSx4UToxiSuaEz6/vn4/t36O602GS41R0JEb9mRAa
	 Ph6rd/9W+EGwXM1QTXiNqnfymECUxu67EUPmrc8RMStoCGHOmjKFHooCYpWq5BjMPBUfk
	 Kzl4YYWYzmndqDaagXE17OG8PUIlIR6O7iE1oqqyrGjLdfHnHZ2BV8/mbdb3sN+gLeY8z
	 uHDWxNgwgRpy+z0EnI6M1cy+m/K2sps6/9Ue6cXjx0+FZSSpgYe94X79tfTp7j3/ig1Z8
	 t2pbT4aLAMQmKvULs3cocu1SCZm/Ivl0KfWHL65GWk8Rw495wr+k1OHvjOmsogG9vuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WxyuvqSV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.5
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011005.outbound.protection.outlook.com [40.93.194.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACFA606A32D;
	Sat, 19 Dec 2026 03:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WxyuvqSV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/N2lE8jAbuk0SrXUv9KdvkfG9Ky2LcJ7InqAS07bxyuiotGwHF2BqkLA5rfopfpwzqqX789LAIxl9hSi434exFw4DP/XOdJKZUv+vOBfiPjS0WBDo9tnLbKXj7665StWVQwnFGACbQ2HQU/btdtv0agj7EIqGZiKzVG3XJilIR8H+y7tXw9asMYltkLOml032IhzwKjnMG6dnaH1Z0YmxRpUidnW1pCjJ5/TlyUU3u3Hym+Ye4RxxudmCgaKG0he/HAtTflyt423sl+6UdkcDZg25h0Zw0s+1NO9zA3snHgkExOjGVZIkLBwzDdouTn3jbmNvsQ4rEy5L3YK6e5eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+elY3ScmVBm7dmcy2WT+iZG3ptsMLSOz3BgjW2AU7W0=;
 b=IdiloDGTi5jny/GmPTi8dV9+yBky9Un5277+o7UiQqxmmKPbx/PobWlKJVIiO5M6nwVxfLbCZd/iYZLyVh4n9x4KiSJSxc9dHF7kyg/YFKr10bFKLgLunbL54SNv1olYbKG+cW8ZatULkty0X3vjc5KMU42JWo0fYrQ0eoXk57kVw9KrUAawoCQzx9eTTLPPv4uD+l7SbH832oUd8dlmj5JvJfxvnUciQFhFoVfzJmFJE6/BuccpwJP6RWbuh1i93vzIfASyb6J0O+LP6Hkzs4+6nw9Em+Y4ClT+z1AFud89BvHPftyC1Oc5cLwzaDFCt4Hp8N807B5Kyv4YKBh8nA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+elY3ScmVBm7dmcy2WT+iZG3ptsMLSOz3BgjW2AU7W0=;
 b=WxyuvqSVLNFZLl3dP6sbVlVFj/8GboJwAbpBBbNmaJ40kv5URZreDSeLiTGIGH7hTnPwCcdBwIBSsQAhexEQ8gGzISuaEhAlnj5wApe37O7/oq833jla0Ga0PR7nhHBvYYvj5tIH0PaMR0iCf/1XOR//Bf1exHYLuLjcU4/h9P7XDqV9sfQkIjTxDpEq6gtXV4AR7QeCgrOu0poRui0fYWxSFA2l5RSTvuvg/lX3wXHM9lVYYX1P/uwFz4pTwmxlrJYHSNXYh1QEmyHvdOzd67kdaFo6E4EdpXOqJ1Fvk/Rydp5p45SMxn0qA8mClSgfgDyoINJQzcbHUo9scJI3CA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DSVPR12MB502102.namprd12.prod.outlook.com (2603:10b6:8:3eb::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 19 Dec
 2026 03:47:30 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Sat, 19 Dec 2026
 03:47:30 +0000
Message-ID: <066ce2c8-8504-4549-8dcd-64cead144885@nvidia.com>
Date: Fri, 18 Dec 2026 19:47:28 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/8] gpu: nova-core: gsp: cmdq: add a timeout to
 drain()
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-1-208594460e07@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-1-208594460e07@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0214.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::9) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DSVPR12MB502102:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d087162-1b72-4e44-d60d-08df5d82ce59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|4143699003|11063799006|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261021135927099003|261026140227099003|22082099003|18002099003|261028144727099003|56012099006|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4/bgOZJ0LYZRwlIPvenxbw+LpeERo1CqfFJAwMhfgOl9CksVbiiK/RUYj1+5SNl/onmOK3zVV80l4HoTcfdcEXwsC8sGr2mWKGsm4P2h5Qt705ZvKz4Pcr802+Aru0elAQ/mKFOMMK9BLgdHVSOwp8xc+F4rLmRhj8TNwMkTEZiIf0mgisovEcx0fRrFIrOUAAEwmvOcvHfJyyRWKn7mvSPsN3pDwh0HvXTSEuOZElKFijEDJstHw35PQETjbh7Teu5gG56yAzcAA39H45A8UjIbi1bg04pihE4AJUY0V9pcb0iZQUZqRhW4qk/0kt9yN0BZ8T8SzB0+qW7wb1dnWZbi0MdH2TUIRzDFClWFc8Xce5MxGbcRCQ5dxfoFCfmj1wYrmZyPMIWUckKAgoMwmMyFa4YpVdYSvA1ENyMyFJtOSouy+RW7aJpUoOR06LvLry/Q61hSyDxVvt1WyEe1hSciqaChBLJ3fAyVJnKm1zaqwTgEo3lk+UjBPlitKzq6WIxonAnVlhmzSjGvogI4vqKOBwQ5lDSsmrYAN3bHoJyXChaNphPlXyrDk0d0//GdKwEeZVwBo0B0CvaoAJX+dxtiza+l6UODBper8DuomK1LR6XLhnymi5KOkC+9eXaiXcLJvshlOxM1hqg44S5mDH3meCx/BoogPve+4u5JLdY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021135927099003)(261026140227099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UENmSUcwOVplWm9RZDJHVVBwZDB1OUZER2ExV0gwZlp3enBKVGZ3ekhGd3VG?=
 =?utf-8?B?MEs1SmpKelR2Ni9PVjhsd1FNRzExUXlOdHNJbVZHZGFCQU4vSjVteHM5ai9M?=
 =?utf-8?B?OXdpL1dtZjc0cnRqN1NZMGxhRUtyTEhIV3NtK3BTN2VqQ0VzeXU1ME9hUkNQ?=
 =?utf-8?B?UkJyK1lxeDlDbmxadTFENGhvMG1tczhLcTc0NlhoRzNpMm9paEtrd0xLNnl1?=
 =?utf-8?B?ZkxMTy9seVFjV1ptYk9hdEZtNnpSUm5PeHdlZThIREFMSTN2MGh5MzU5VHJL?=
 =?utf-8?B?K2pGWVJOb2QzSXBPS2t5Mi9SK216NEtvRFAycGxiYnVmaVlmVGJEUFZlMDRi?=
 =?utf-8?B?dXZNZlQvWEhQbUtlTmJUV1BENE5JbmNyNWJtR3JEQWdoZG1nWnlDVXpJZVJo?=
 =?utf-8?B?WjU1SjdOSURTcE9hb1RUUGs4NFMzR0pSK2g2YmJUeGw2VzRydW9OaDlqT0RB?=
 =?utf-8?B?bDNVMGN5TitES2NEVWpiMFo5VDVpU1RQMlBicExaNCtMYnUvM1hJWEczZ3dQ?=
 =?utf-8?B?a1hrMVRxSHdIVkZvenhBM05tRmF3N3hjNy9YamlycWdFUG9JS1lkTFJ2c3dk?=
 =?utf-8?B?bVJ1WmZybWhzSDF0clBINEdLekxlZ1dlNGl6TGg0WXFmbitLWTdUajh3RUpS?=
 =?utf-8?B?YnFBTFpyeXJCdjNEaERsTlZqUlJoUlJ0YUVaNFhMR2ZDS2ZqZlY4eSttUDB2?=
 =?utf-8?B?R1g3d1hZRjh0REROMk45eGl1bDBqVThLdEFOQzBQZHdCamZqTHBzaHpRUkxo?=
 =?utf-8?B?UnIveHBFdmJrc3J4WndJUTRFZXo3MDkvQXRlUkRLbmxhcnBXdnVmZWt4NW5n?=
 =?utf-8?B?N1h1a29pWm43ck9TVDRGY3UvbW5HZEhmK2VnajBPbDFYSEZwVDhQbUpZdEZC?=
 =?utf-8?B?U3dZdU1TNVBxVnUwaG1Gb1NjbkMydlh3MGNKdThpMkJGcjI2ZEtjQ0M4WVg1?=
 =?utf-8?B?VXNVU0sxa3dxMjhkY0dwODBHTFVuT1JpRUdSeTlHcDBYMGlxc0hxdE0wVmVz?=
 =?utf-8?B?QVJZZS9CeDBOYTZBVmFYeWE0VGFyRml2Mi9JMUJqaTRzTUFiQitIanV6dG9r?=
 =?utf-8?B?dUVubnV6YW8wTWlEcDZhQ0g1alR6K21ZTnArc25zOW5qdWhocVJYaUxSaGFj?=
 =?utf-8?B?WXMyNU12NWpnTXA4THBReGUvNnpYR0QxWHA5eDI2dHRhYnhqSE8zQlpaYXFW?=
 =?utf-8?B?bFB2MVE2QWgzUldYT2ltaDlMeFVidDJvTlNrelN6T3ZBVlpBZkRFR0RjWUZX?=
 =?utf-8?B?OGs4cG1oaEh4alpUQ1NwUkZvVFc1UUFsd2x1RjIwelZXdkFEYkE2Q1RUSEhO?=
 =?utf-8?B?U1I0ZWdaNFdFUDlJNnN0emlqVnp1azcxMzgvTWs2YUZQeERWVzE3SlB1UDhJ?=
 =?utf-8?B?M1crRE9xZHExdnRTVEFaYnd4bTVYRXhmcUo0YzUrTUdwbktMTTQ5SmdCeHVi?=
 =?utf-8?B?cy9HaVBhcHVzMDNjb0tOTnFSR2Q5ODBJdHpEVUI0VnNXWDIyRVZQbHdDSHhq?=
 =?utf-8?B?eU42SkRvbDNWU2hwMmhIcUhubi8yTGx4NHUvdlhuRkxtN25CQVI2Nlk3dmFk?=
 =?utf-8?B?R203QXZHMDBWU1ZQOHY5cmlkMHlHRkVKR1E0ZlZvRHRzRmZvTGtGbDQ3NnZW?=
 =?utf-8?B?cXRpc0NpKzFrQVltYmVPamRKbHVjdG9zNG5Od3BYSnFzZktiN3o0MXBEVHBK?=
 =?utf-8?B?cTBUL0FWaXUvYll3WVhEWDh3Q2ppSXI2a3BPdU9ZekQ1MUJOUWd6eGZsL0kw?=
 =?utf-8?B?R01Sc3pkMlNHZWNCVnFYRFhVejRyQnpIb3drcmcwRC9CTERWMm1CUzVzNmt1?=
 =?utf-8?B?ODNhUWhoZkpjdXFMSzlQWlVxWXZyUk5laTRDT09aTkp0bHJzem80SzcxM3Ay?=
 =?utf-8?B?ejFRR040UkxvWDJJK0VFcGhXLzFSc09SYUVVeEhtOCtWTE1uNDZQUHRrWWVY?=
 =?utf-8?B?d2Z3bVBmeDdhcHU3UDF1bU9BRzVzaHN5ZlQyYW5tMmZ1WnFBbWlLS0RZbkVS?=
 =?utf-8?B?Z3hzSHhhNyt4Q0JMbklHUHJNaXhsQ0IwRkRZdnFlWTJsTmx0VndnM2JWeVRv?=
 =?utf-8?B?LzllSG9wQ1pGTy9wQ1pZWGhmbTJWWnMxRENKSjJMdzZIbWFhdGFYNWxWZEsy?=
 =?utf-8?B?MzlTbjhqcGQ1TTVIVjU0Y3dkMHpFNU9NbU0wY01EeEl1SlZ6dnNKNHFOa3U2?=
 =?utf-8?B?aGxSZFBjdXJoaFdqOXRqN0NuUW90MXR4d2VIQkc2aXp5bXEzcjNBMXo1bTdB?=
 =?utf-8?B?bE0ydXdYSHpVZnBQMFVQc1B6bnJNSlJpN2dzZ21WZzRNS2FiZmpwKzBqQUcv?=
 =?utf-8?B?aHRheHdDMWhUTFFORkVVcmhFL3pYeUl4ZEcrKzZrUktsRjRBaGZTdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d087162-1b72-4e44-d60d-08df5d82ce59
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 03:47:30.0269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RpMARbPwPJ+Zn+hqFNojQR/F96/3WkZt5smTSvtpelrgxmRnOkZmyP5TIsdPaScYydzMMwrxNveznJ8zNa1kqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB502102

On 12/18/26 4:37 AM, Alexandre Courbot wrote:
> CmdqInner::drain() currently loops until the message queue is empty with
> no deadline. If malfunctioning GSP firmware continuously posts messages,

Let's remember that this is a pretty rare and disastrous failure mode.

> drain() never returns, hanging callers such as shutdown_gsp() or the GSP
> event IRQ thread.
> 
> Bound drain() with a 1-second timeout and return ETIMEDOUT if messages
> are still arriving past the deadline.

As such, I think we should go with a much larger timeout, and a
different error message too (below).

> 
> Suggested-by: Eliot Courtney <ecourtney@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/cmdq.rs | 18 ++++++++++++++++--
>  1 file changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
> index 8d2b29f0e2c0..83c842f00d51 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs
> @@ -533,7 +533,8 @@ fn with_inner_locked<R>(&self, f: impl FnOnce(&mut CmdqInner<'_>) -> R) -> R {
>      ///
>      /// # Errors
>      ///
> -    /// `EIO` if a message fails framing validation.
> +    /// - `EIO` if a message fails framing validation.
> +    /// - `ETIMEDOUT` if messages remain on the queue when the drain times out.
>      pub(crate) fn drain(&self) -> Result {
>          self.with_inner_locked(|inner| inner.drain())
>      }
> @@ -553,6 +554,9 @@ impl CmdqInner<'_> {
>      /// Timeout for waiting for space on the command queue.
>      const ALLOCATE_TIMEOUT: Delta = Delta::from_secs(1);
>  
> +    /// Timeout for draining pending messages from the message queue.
> +    const DRAIN_TIMEOUT: Delta = Delta::from_secs(1);
> +
>      /// Allocate enough space on the command queue to store `command`, initialize it with
>      /// [`CommandElement::write`], and send the command to the GSP.
>      ///
> @@ -741,10 +745,20 @@ fn await_msg_with<R>(
>      ///
>      /// # Errors
>      ///
> -    /// `EIO` if a message fails framing validation.
> +    /// - `EIO` if a message fails framing validation.
> +    /// - `ETIMEDOUT` if messages remain on the queue after [`Self::DRAIN_TIMEOUT`].
>      fn drain(&mut self) -> Result {
> +        let start = Instant::<Monotonic>::now();
> +
>          loop {
>              match self.consume_element(Delta::ZERO, |message| message.log(self.dev)) {
> +                Ok(()) if start.elapsed() > Self::DRAIN_TIMEOUT => {
> +                    if self.gsp_mem.gspq_readable_slots() == 0 {
> +                        return Ok(());
> +                    }
> +                    dev_err!(self.dev, "GSP receive: drain timed out\n");

This sounds rather innocent. Let's say a bit more, to the effect that,
despite processing messages continuously for TIMEOUT seconds, there
are still more incoming, so we are giving up and the driver and GPU
are basically dead to us.

> +                    return Err(ETIMEDOUT);
> +                }
>                  Ok(()) => (),
>                  // No more message pending on the queue, drain is complete.
>                  Err(ETIMEDOUT) => return Ok(()),
> 

thanks,
-- 
John Hubbard

