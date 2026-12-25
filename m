Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798165352;
	b=Fgk8NGe1rPbyDpjSBmX5Mqsteccv383Q5FJpMG0l5gxXLx5+gxpm+qua0uSbGPr1SCEm
	 czgWBRyezIsC4BpnRtGElvZFSxOZxah+Zn1/UoIEH4WIlNbYZd5iwsvrcQerg0LIpQLrx
	 y4LjPmcgpossHR9GJ6UGpzCWL8n7WydQPIcNrFZIMwMvwCsSTZsvelEdUMk9IMsB1vtjx
	 WkRx6DX/pwSzqqfTlyT/h+ejHVn+kMZdKJInZjiC28TLP85+xmBaZPmNuT+4trm4n2h8o
	 Ks/l7Iry7emU1vvyas2e5b/N2ET9XO7Ey3BLSubh9l9goRoCU48tVRGFsvVKrIadgyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165352;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=IejlfnYpJx/zkq4I+MqHkAHKD/ZSVYxecvF05DfxUhs=;
	b=lXLyeaggh22EMIMRIfIuA+Ey7c7oSoJCGxyGWyMBVlCkXDGEURHd/pWYOod65vawR3TW
	 uOpREtq4g1HXqGW0TpPJehsOefHgk2s13hnX5gmoIpVAEqZyvD3xEMNxvejLyQ7RqqBrq
	 XxEAkLm4lmjJOl5LBhEXkdJoLcAzDgiNcixQ5vmn2ijncYrdia89a3Dz+/oz6HOKErMeY
	 sXAqCaGs3BCL50KVUUUX7Mo4ht5oCpBqvlJkd87oolS5ELnQvHCn74WAKXR3Q2L/YCX1e
	 iHf8p53LezokSBxAONvxvu4tfqswbIQKT5qaQuWbHcFXarmoFrw4toAFPQN4OB3Blxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IFErxtRw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.4
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010004.outbound.protection.outlook.com [52.101.56.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A58606A31A;
	Fri, 25 Dec 2026 02:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IFErxtRw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fS39TEXdzwC4m1mmvXY6lEHo4FobGQqqfjoAH7qID0oWU0LBCgpXGqRgYJWDRkFsCCemA0ijahjrnB0F7MprBlRHvJnFKRGrnVzqiCJGjh//8qKB/pggT9hyJXuMsF5/UTLyM94NHIJewv0tsBp/S4QRVQmsjpbnY3o5EApcV8CsMaCNcvaQZ/e2FGLfDR9oDpBvIE7ZwIJJGUFOVHVgaAIflR7eDeFKfIcSWZ/3ygupdpuzLSHUScLKaL4hKLJYRRX6VC36vaON1Y7I33I6aPYK/Mk1OsBNNzRgENKUC7nABP6r+AnsgS+kbS8kaIck0aLUq8tem4RSEG8cmzM2bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IejlfnYpJx/zkq4I+MqHkAHKD/ZSVYxecvF05DfxUhs=;
 b=cBpOXGBay8PMEq3hflSPhpMROKW67vLZoQ8M3DRVp6SgQamHsySFKGa4Cx5ZET1jyXPCn+GODrbQB10sf8Wo9z1RCzb4jq0rPVByRU9XcvVWQVcog7TLHy1Glazc5ztF0BtzrcCnMECda6YIWo8zhg5E0FO6ueUeF2tgKBMr9cvg1BWIlrCFHpNDaC2ErdfHelKUiomcZP5/q6uGhdfthMUR7yP8bfmLXj9Zuw3pyMMp9OWi6ecUc96ZaxQpuUuy1bBOKD0Uzpc2HLjs2S1xcqGiaKpibjMVOVJ5c0vNMOGyu2vj5yRtxT0rBnyW7/hBVW9X5Jm6lSQWP4FLujJDHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IejlfnYpJx/zkq4I+MqHkAHKD/ZSVYxecvF05DfxUhs=;
 b=IFErxtRwPLDAwx54kKr/hT2yOaCgwE22ChbClw0qIYTSBWxLUKS72RXNpExND9jbH8OW9NqSLCPehEWxrbdd2A9ThkPLq1KLU9BcYhC7h1dUavJBS5B9FhWDfTe/G3S898WUwGmXr442i3xzzvroqNerBdhOpBbNPP2FSIFONnzo8Kc00XdwPhp0qIkQ5AzmupgUQLlZHv2U2hZEbll/MXIH1k0kxlxbmp71CXr43fWb9gLaMNOovSQTUnvTVsshXLbyRz4UTqU39LcEIgg8vyqIeiEEoJGnDaGht/la7c/M5A/8GydEII/wpCtI11TAV+7EkRHB0e6oHChjLQHQzg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DM6PR12MB4330.namprd12.prod.outlook.com (2603:10b6:5:21d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 02:22:26 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 02:22:25 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH 0/2] gpu: nova-core: update to use r620 bindings
Date: Fri, 25 Dec 2026 11:22:21 +0900
Message-Id: <20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBN0ShddJVqYTTUtNLQiiO6e1
 fLB51+QKDIlaIoLIh2cOPgMVRbgZusnEjxkA0o0CrEWPhxWRINSSGPJSV1prBTkfo008vm92u5
 32vuF3PYO4L4fm/5obW0AAAA=
X-Change-ID: 20261224-nova-r620-06aec0535231
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0047.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::10) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DM6PR12MB4330:EE_
X-MS-Office365-Filtering-Correlation-Id: 3658964a-7616-4c9b-8170-08df622dea3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|376014|261223233116899003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	2MCjFH/XerSWMaLnysOr71UAC5ji/BPWVu/x9Gheti6gbdJjskmhJCkZMfKVo6INRzapK8GJBzk+Lp9+zjPp+oElUrDNvsyGQPoL0i7CHjkmlmnv3w/ETCBbum1fG+NpQLjXyZ0ie2BWoIfXwl9/qWUwjK3O9DLxEtZ4Aq+U4lTYI6xx02Ko9sH2e2ekHTGCnnkHGIgiDzrVBQt7keOdDoEy/PIF8rbqgF14RUwBdlRUhNTl5oG/zVjpJCFkfDiQBJtI1EhPHaHONdEKqs/oWwnIgj16tXE0x7AiN2ovqPZ1tgYFE/BK/XdQG9JwW+b32jZ3b1VSnGKZ95srhx+1n5Bw5NSTx9/Gdx0z8SnS91iFYcqPhJdkHPGbUAOigzK64tbbSqmjoUtLnMhFrutgbJ3u1KoVVwtN8w+8KGto1dZTgpG/RyaOLqZ1OLSMcXFHDGJ3SfjIpeCM9dAlzRrFFHofQmJJ9qy62hzIoLPmEssUvXwkCzzrTMQdqbcV8Ywl1XA89NiWi5hngqHNuHUgpRaa9rtMIGmskwJO97dD46srrVvyWemdrgqG3WGVRRk0ptN7N8V/Knpjq5Dg2S4egguSlZKOlVI7wjiEPiVztNsb+0MGyoFkjzmArM01kJqMYB/pDSV/USDrLn1quiW40OHJkONbuxYNUFUAtwVex5I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(376014)(261223233116899003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TmV0aUdVU3NJSm5OS3RoaWQzeTkxbDFPSHo0QklBVFVGRkM1TnVuNzUxWjNI?=
 =?utf-8?B?SkpoUnZ0L3lBTC9KaFdhQWJnekxMSENITkF1b0YwTXVNVTRoNkhUVTNNeHFv?=
 =?utf-8?B?aFZ1V1hhS1RKWXRpUzRUMUp3WVViL3IwY1BLVVNxaFNrNGp0U21tRERqUCtJ?=
 =?utf-8?B?RTFWbEtoZnlqQ3dIOUwzNTJ2ZTRkZExDMFFHUU5ObjZvREg5UUl5NW50c09M?=
 =?utf-8?B?ajluOGdVSHd6OHJoVVp3dVJRa1FpUlphY1N3SjNDK3Jrak9CZWJZeGVGakRU?=
 =?utf-8?B?bkJWa0MwajNTaENqazBBZzV5NUxTSUZjTVZDUy9YVTZMM3MwR0Fzcm15UWE5?=
 =?utf-8?B?eVVyL2RMNjRHVThDaittTkNqUGtSSjRzeUJIanNNajFBMXhkY0tQT0g5K2hG?=
 =?utf-8?B?YmladGpqNHNUdW1DYXlCaU9CeU40enBaODY3cHRmRUNLOXk3akx5MmFuM3Q0?=
 =?utf-8?B?Uzd5MWJkbDNCV1NyZDhQdHhTSWtjN0lYMndLMlUybDJEZmlDSEFqWW1aS0lD?=
 =?utf-8?B?STAwY2NzVTMxdm84VjBtQmRPYnRDVlRCZGNhczBPNjFtRWtmR2VIZHpucERJ?=
 =?utf-8?B?aEU2c2E4cGY1TmFiLy9WU0QyRXkwTVpzdzFsaS9LTFhJMUEwZGxZU0k4WWxl?=
 =?utf-8?B?UjBrT01EOW02c1dwK0pmUStoaFZweFVIcXhLV0FuVmcvMjIrRi9yM1hnT1Rm?=
 =?utf-8?B?MnhhblJRUEdwT2dIbUxrb0tjdVNab1RGZ3lzWWNLOUhwM0pRdmJjVzdpcmd5?=
 =?utf-8?B?N2x6dXI0ZDV0WlNzT0lEYkZBY1VQeDY1dHp6dk5aMEwveUtKSDRKRDV6WldC?=
 =?utf-8?B?Z0VMbmRpSjNBQnh2dW1OeGc3MVVzKzhIK3R6RXZEbWlGQ1FuSUtaUUJrc24w?=
 =?utf-8?B?M004VEg3aVRYUGEzdjBTaFNBY0RFNC9CMU8rcE1IaVExS3AxRU8vTnZ0bnBW?=
 =?utf-8?B?eVc3d1JDMzNXcWxFT3o2MFhVM3FDcHRBa2lDM2JDbVpoQUNXajVqdHJoSkZK?=
 =?utf-8?B?Ym5xdDdrbTUwRWZDeUtqcDNLZW5BVWVxZGJMTGR4RXAzbHlhbXFzK0lETmlJ?=
 =?utf-8?B?U2JMMG4yZ0Z4cWE2OUpzZkY2U1ZqMEExR2N1L21rNnYrOHlrNGZDOWhlM1ZQ?=
 =?utf-8?B?UzJ4clo1Z2dBcnNGanFrNzl4cUk4UE5LVWUydG1oWmlTdkZWSFVEdGFJNUVK?=
 =?utf-8?B?Y0Y0bFBXQUJvSGhOTFZkTVZSSS9FQWxDWUhGK2dqb3ZTR0RSRm4zc2lSTll2?=
 =?utf-8?B?QTBjSTdCbU9tMFJaemltMSt0Z0crUm1PVWF5c25XclFMWkg3N0dPc3grTkc3?=
 =?utf-8?B?WHFHZG1EbW9BNjZFMDNXb01XNDZQUjBrQk5rbnBnWmdwRGI0YjVFaVRBM2E0?=
 =?utf-8?B?ZDI2aHdETzlFZWNKUk94dVg4Vk9DZ0lTd2RqT2wvN3R3dWFKbFRlYmNWcW1l?=
 =?utf-8?B?K2VEZTFXTGpRSklaaEpQWWREWXJSVEt4YVVSTWVvUElaQWZWL3hNOW01cUhu?=
 =?utf-8?B?N1l2QlMrRVVQYXNEeFpKWlhsYmw4TUVuc1k0YXllYUpFNFpUeHozY2tTYzAz?=
 =?utf-8?B?aVB4UTdLRTltbkZzVnF3RjlDYjVoNVlEQU1jUU83TElWdktTaHNYNEltLzRB?=
 =?utf-8?B?bkMwdjdQZzBEV3l5RFdBQktNbXovMmlyWStvQjhuQ2RlOFBEWUpCZ0ZDekpj?=
 =?utf-8?B?NDZLS3hRQ0NhcnNIczNDeWZqaGJkenpoc01oVE9kTkZ2UzBnQnErbTg3OTFi?=
 =?utf-8?B?VnhTSGJoeEtKeDhTdVo1VnJCSGFFUEorK1V6Uy90MXpsdG1tRHd6d1FMeG84?=
 =?utf-8?B?WXl4R1QrQ2dhWks5TGlrZWFCSXV5RTNDajkycFFOeTFDTk80aGhEQmxNblZG?=
 =?utf-8?B?b2M5bXJ2QTB5bXRYcWNxcm03T1dqTDd5TDBBUENYZEhRaWhXVWhiZkVTU3Nn?=
 =?utf-8?B?WkRvVVVvMVFkVy9YaTM1a0NKOGZiQzllUFk2T21UWW1pWlE1WmdjckMwSkRz?=
 =?utf-8?B?YXZWQzlVSUVXaGhMTmpydldxRWJRV3Y4d290N0FtVFJ4SC96T0ZCM0dCbEFT?=
 =?utf-8?B?d2libENEcDNlQWpGL21JNlNSV2MydTdKWmFhd003TzBMdnN2ODg5VDNUOUd6?=
 =?utf-8?B?S0RaYWJUQ2ZGTUFLNndaVGk4a0Vod3pncU8yQXdiMmh5RFpUZThNVnJsTzlh?=
 =?utf-8?B?WE14RzJFSVlITVh0OVI4dnR3YkVQNlJIc2lBcUtVTkFZRDJJMnBDTnB4OTlC?=
 =?utf-8?B?QUEyQ1hxNXNZREJxNlNRaWUxQlJHODJUdExWVlpiSkpydnJ2bmtISnlmL1hB?=
 =?utf-8?B?OXdhOFVRUVRlSXhGYTQzK3djMEtLV2UvdTBFdWJtM0VJeDhVclBpYkNFd1Js?=
 =?utf-8?Q?N7qtCmZBugkAHczeUHq3OT9hVHR+rjaaBYCN+nHUYT7pN?=
X-MS-Exchange-AntiSpam-MessageData-1: GIiMI3ew1e90IA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3658964a-7616-4c9b-8170-08df622dea3a
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 02:22:25.5876
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4gZ3+gt+EGRk5kKWvPCKkE7XSGckh+wWWTtUDXdsiZC5TXpE0j5RXZ0QI12252U1lYcLXMfhj9E+nMWtQzdteA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4330

The current firmware bindings are generated from OpenRM 615.71.09. This
series updates them to 620.70.06, which is backward-compatible but adds
a couple of members and command definitions.

The second patch works around a bug in LibOS2 for r620, by mapping a new
buffer without which the GSP-RM init task crashes early.

With this series, nova-core probes successfully on both r615 and r620
for Turing, Ampere and Blackwell.

Based on `drm-rust-next`.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Alexandre Courbot (2):
      gpu: nova-core: update bindings to r620
      gpu: nova-core: gsp: provide OOMRPT buffer to GSP-RM

 drivers/gpu/nova-core/gsp.rs                     |  9 +++++++-
 drivers/gpu/nova-core/gsp/fw.rs                  |  2 ++
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 27 ++++++++++++++++++++++--
 3 files changed, 35 insertions(+), 3 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261224-nova-r620-06aec0535231

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

