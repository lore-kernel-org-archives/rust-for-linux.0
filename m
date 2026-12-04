Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357810;
	b=rmvm7NlnnnY0WMqMDoVNksnARP5HAedAkqilPArtuaXVYB2K7BXj6485X9kkzcnImZwA
	 XfD5/Ksg3KTHCuWbURpp4tox2q5C2RQr2Mbn5ePAFPVj77GKto9BIbnRofADJVmhLbB+F
	 jWkktaGWIKZTBGO7sKQNyewtlYFrh8ijoOS9zTtawZuEkGawAwhyvzJP75k0GwkTxj7g8
	 ISoMKFxn4d3D3GzcduGLmdBagOrIaSCFJhr6V0SYsVYnYFyYYvrhl2sjjxnk3quDcRnZz
	 u/ukNTniC+DH4tAYxTcNJsbWObBwXDy82Nu2ZelJ5ZwKiAL6K2b2bNafp74b+IGx3eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357810;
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
	bh=ZQ5iMWVAylrDjzZPz9qTRPB5uum2VkbflJB9MJ4OGHc=;
	b=ikty5U2VrkAnjw2wnVKOvz7sYF/xPxBcBYaVZtLSTQYI6sq3u5mQrNz/UUBDlFKE+yep
	 QHG0AqGG8SXV/OABUq1HM4MFzBkP4MYceODRHZy6uo/NqacvifF51TNFZEIn0i0AOFnhF
	 CCePCN1QE+5oRCkJAqMuUls6DV+wW0UVWHbbu7SnX4mXSYg2QOHGCUTFqfVsVt3T8ZLOY
	 Cr+hCDCdne4i8FQlBblhdwglqAaLL9Omr8k76A+U3+nBnsPKUswd1wXtYkWYyETmB6JPP
	 iutVnYOISyflDaZ0l6dlgW06mNcTDBeHq1bSxUxNXejGTwSqPuC18Fw+daEewt1Mn/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JZH6IbPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.55
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012055.outbound.protection.outlook.com [40.107.200.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2955606A6AB;
	Fri,  4 Dec 2026 04:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2955606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JZH6IbPM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q3+ReUjKsdzIHTSxx+iMcWfAnjIBrjzXmOp1krFNmnAS4TNrJvQpTj9bGk/9b/CGLqXPtekuy6dgP/kNqC568ZvsubRFmNK4Fg+ClBuHfO9qYAfHfvrwVk6fOd58J4/jJ5JM2vIOCE5qNshRnH/tVZt6nRCVgI0z5WlUbFt6RcnlpN7qshXKol+OBFWkRB576hp1kY9up0LOz+RhGJIbmiFRTEDkmQobneP9hwML3QSENp/rrYw+lVAJJQM84zHEuVXl03dJrlxsmgXTrilZ4M0K28LZ5kxytsDowDVqceY1fbLJUTFVVxIbQaBr/0dhstf2DSdDngDoOs3hhxDZ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZQ5iMWVAylrDjzZPz9qTRPB5uum2VkbflJB9MJ4OGHc=;
 b=gwU/b7xsdkr33o6L7q//DBWnheoGdsmTk9aDOdft3IZJMRjW7CrpcKw9oMJ1pGgHkdsH94ak4t/BVvPV3TAia4aISBgd6sSoz1wuCWEPtayTz1k/N+XNRKgz5hBYX54/LYBjvyKa2jhGlZ3jpIKzhKFfmFBFKS4myvD+eaaUnMao45kYp6KEMpTKeLTcTakOnSs8TGougumuY9Ez8ivHQdaGekwXUb3d/HVMhu9ne1FuY9eoYKqyiHuvJUcqq/s38E01CXp+TIjR0BnZWVyEQZUrJBeYiRgC72K6hPi6GTcLWW3vNloeemkB47wETsJAITPviRCI9GbVQHE4bVra6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZQ5iMWVAylrDjzZPz9qTRPB5uum2VkbflJB9MJ4OGHc=;
 b=JZH6IbPMGFAbGM2dRFn8pvD3tX1rRHMYKcWl4098kw/0S2waR5Vq/VI9n4oKaA1ISuCsok6xyG8wY32LQ/hoyZl7hYY6U5jQda8OMyXpwGGBGadXIXp7wGSixx0lRgfKnRYHeZ+BLWbOivGZfRP+rFeCWPqewihfy+fqsgmQmS3bK7cUKBtj7SNuYPQuCr8lb4F9LLXcFXe4WGiybepVInXXGTU00TaQy4VjKAkL/5KqYWhOBYddYbcri2ALCii8D6Acyo9mF4D4gv++KH4fr2ogcnjpsLQkMw0oJAijiWZ/uJ1xPktpxleHOnbTmcdg3RF//yezU9K4V16PQoFGAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:16:45 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 04:16:45 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 04 Dec 2026 13:16:30 +0900
Subject: [PATCH 5/5] gpu: nova-core: gsp: boot: ignore events that are not
 load-and-execute
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0131.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::13) To PH7PR12MB6858.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: ae9c2c4b-f884-474e-3f4a-08df51bd68a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|10070799003|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	R7rGa0k1ilIqgcOpMdtl+8W/IxP8qTRz3S9ywpQOZbxMtnLX10ofmYJ6e2UK95YLDeqmIpcrJj3HFLUmC+Au3gY3vU4SU2yDvLu50mpBrilA1KPUdjAtFk+xAlEn1cSA/174yp5nIJB56/kxF7X8ZxpTnPUTbPVdSJr95iApXGsojTrBYVAsFZhCyQr0Pq1c+1HX/DLXUUbrA2yVRPDgq8yozOX2x93CbaDPpv59AoQVdue8LXkxS663Pa3yNAcdRgDambJWZgeQo/VhGzshXuLeQb4oDAaP/CzsJzEI1L5V0xnbuEiGNQfTJ81xMrGq4AK6JTAykCiF9JBgFu2VT7iRgaAF5nH+R1KcpwaJTUYbDrVWKmjC+5Cb8XdADLNY/4iPAJX7k27ltRwvBBUnYIw36PhjG7MBBWIyqTbU86vxKzgDm7eDddtGOuePzzdUFmXOPWb0ChnEq8YNZfJOfyODng8nK3nOASj9S3J/54CP8KhO7VULIqBq74KoxouTkBfr4tN44HUg1dOGwtEFGAwBRRoVew43JBo1HlrxHRuiG0FY33V/iw1kQ74pBH+UhhdGOEC+2zYO6R4VMW5PxruCdUTKzzgTFu2VbjihPGFcPbiQyPJl86XXD9BeQFGNbGO0KI/N9JBhc+QIez0ktmn5+z1wfjdEvdyTjCzOXsY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB6858.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SmkxQWpBc1BvS3FzWnF1elMxeXBhNnhiSWFwZzM4Y1k5WXU1a21SVklkSjBw?=
 =?utf-8?B?YjVYUTFuSjgxVHV3amZnRXhMYjc5bmhBZ2p0a08wclhiZ2RyZnRNSzhIbVpC?=
 =?utf-8?B?TndyTXgzNDJrNlhQY0tFWmpTSUpsZEowbXNJNzVGc3JPL2RwTTA4Nms5ODRk?=
 =?utf-8?B?dDZUaTVFNXl0eFVtVUtOTU52MG15T1VJNUVrT01YMVdGR2RMYkpJaHdsWlF3?=
 =?utf-8?B?SEFndFZFU0U4TDBRd3daSUJOTE5ZVWVDaGdvY0ZkcC9iZTIzODFzQi8yMk1R?=
 =?utf-8?B?K0xyZXlOa1FRL3dzdnNrZm9EaWloN1VNU2hITVZwRDhHRDY1WEJpZ1V2UjQw?=
 =?utf-8?B?S1FJTVR3SVFqT0hQK1psRStzbnZkRVlLby8zTGhjN3NYY2JCbC95a2dTV0U5?=
 =?utf-8?B?bGo2dTRhYy8yNUhJVnNFaCttQjNCTVB5OTJTcHcrVEhWSkpWUG8rMUpUYnpu?=
 =?utf-8?B?WFQvNXFyOXdVa1NIaXk3clh4N3EvQW1wTDg2WUpFOUdJYlpub2liZ2dGbkhN?=
 =?utf-8?B?M0piVENLNEFKUkt6ajFJY083RjRBRC9tSG51WkhDdFRlVHQxbFlrQmc4WW1h?=
 =?utf-8?B?WWhSbzhBQ3FNNVFjM3NrY1NCUlk2N0RsU1d4VUFDZXhqUzNRcnluSFJGNGdw?=
 =?utf-8?B?dnYzZXltTHc4eWRQbC9MSW5ieFdTc0lKTFY2a1duODA3em9CZVV3dUZSNWpa?=
 =?utf-8?B?ZEdqMHExL0puV2NGRmhPOTZsN3BsSEFjWHVRcjR1bnJLUHczMllteWJJdUc0?=
 =?utf-8?B?YVpCV1JZczJLdHVaK0prVHdYRVlHMGxGa1BFL1puYlpXOXZyMXVwVHhmNk91?=
 =?utf-8?B?M1VocDRzZ1UwOEI1TzBxOXhIVFVEdjd2SHJJZ1JrR1IvdlRDb0d5RjlxSmpu?=
 =?utf-8?B?MVF0dy84Vm03dCs5SkVXSEdMbjBxS3RmaUdNT0lTSThBam5EbzVpYTkwZWZN?=
 =?utf-8?B?SjdPWkVMcWlXMHNTNnc0TGlZVG9tSVZDbVJYOVFMMDFqTEU3dG05ZVBZZVJ5?=
 =?utf-8?B?dnRRRWwyb0Uxci9UYmhWaVR1bE5rUStjRDFKSVNGQWkzd2NOZXZIT0Q0U2Zj?=
 =?utf-8?B?R211Qjg5V2R1aGlCUHFNYnNRQXl0M0VqWUJLbVdzaEZYZlUzbDVJUlN1Wk9J?=
 =?utf-8?B?cXN1Szk3SWNYN1NjM0NoZkJGMitHTzNwNTZwUi8vb2x5MWliWnZIdVBpSnhw?=
 =?utf-8?B?RWJsVll0VlJoejlKK3VrdnhUencwM0ViUWkrWk8ycGpxNFpnaEt1THY0Z3Vi?=
 =?utf-8?B?ZzFmY0Q0ek1ITWdSZWVESEV6N3FPUEdwOHoyeVpURVpaeVRXVlA5L2dnZ2s5?=
 =?utf-8?B?Mk83SER4c1dzSFVpa3MvOTBDY0NrQ29Md1Ntc0tTN3hYK1JrRWt2bmhEbUpw?=
 =?utf-8?B?STh4bU1YQ1JlMkZjMFVVMFJvTjR2dGd6YlFMVk9VN040ZjlJUHJEMlJDTlhH?=
 =?utf-8?B?dWgxdHhwSFErQkFTcVBLRTZZdzIwS0VxekNZUlVKMkplVzZFN3VENzl6YldO?=
 =?utf-8?B?czZnamUrMGowQnZ4T2d0T1RJK2E0bFMxMFNtakRjdG9zV1g0QTBSeWNiNmRB?=
 =?utf-8?B?RUcxOXdhckM0ZlFZOGlqaDZFRTZnMGFvMTdpbU9DS0s0SklCayt1anphbk9O?=
 =?utf-8?B?eCs5QlBtTDRCYTRVZTUvV1Y2ZUlBdS8wUDBNZXJvWk1HakM2NTVqVWdFZldT?=
 =?utf-8?B?SEYyWWV1WFY1ZVZyRVhRUkJTM1VIbGNEVU1mRFhsbWtGODFqZDRibEdjek9V?=
 =?utf-8?B?ZDJCdUx4N3F5NHUyZjQ0a1VtTzhTRUoxMmhLMDRRNWczRjBObnNwQ1pkSW83?=
 =?utf-8?B?RU9xRWE0ZzZoRmZxckdWMG1USEZiSjJhclhWV3RKQ1NRWXdNTHFTNTlIakVo?=
 =?utf-8?B?MGNrZzFQQXZ6d3Vvb0tmclZiSU9aeGpHcUFhQ01kL25ENDZFUFZCWWw1V2NN?=
 =?utf-8?B?VTBvWnhzbUEvOFRqQkQ4b25mTzBrQWh4NU5qYkYxaWI5RWh5T0lodlFzNXc2?=
 =?utf-8?B?SFBLeUtuakorSFlST3o3Y21MT1EvU0hnekY3T3ZHR1dvV0s1QjlLeWhNNkJj?=
 =?utf-8?B?ejZaY1hBcnc1TnpjUEJsWFpHWUlFeHBJYWlsU3luVzZFT1JVdm9TMzdvWnVH?=
 =?utf-8?B?U2djUlJHcFp1NS9nSkduU2w0VkJFQUZ6Titpb3UrZ3JRdXVjNmxXZWNzaHVW?=
 =?utf-8?B?RFFCVnhKQVVabFRlQXFJcENTZUxaSFdEUlZkSmp0NXlOZFFmZDFKVHZoU0FN?=
 =?utf-8?B?a1AxUG1ZRmczQ3BnWXI2Um5tSmZtS1FuZjRuYXE3Q3JGbFJuOUpBL2xMQ0wr?=
 =?utf-8?B?OVRqZGhKWXBRZzYyKzl3ZnE2T2J3M24ydHZaSTJXSlhSSkdteGlmazdSS0lh?=
 =?utf-8?Q?DtkVdt36LJTlw59AJ83TUX8ykLb4KId4Mb0TtSWIEV2lV?=
X-MS-Exchange-AntiSpam-MessageData-1: VFNm/Z94JF82hw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae9c2c4b-f884-474e-3f4a-08df51bd68a8
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:16:45.8017
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WZbfpuCMBxTIpdT5gKJ59nF66vtMPQL3D7zf9jFzVI2dEDssvvG4Hey2MG26Se2Pd/eD6p7yHQVfqob1PMM0eg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6311

Every GMC event received while waiting for the GSP_INIT reply currently
goes to the load-and-execute dispatcher, which rejects anything else
with EINVAL. An unrelated event thus fails the boot, where OpenRM
carries on.

Rename the dispatcher to try_handle_load_exec_event() and return None on
unrelated events so boot() logs and ignores them instead. A failing
load-and-execute handler remains fatal, as it leaves the GSP halted.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/boot.rs      |  6 +++++-
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs  |  2 +-
 drivers/gpu/nova-core/gsp/load_exec.rs | 20 +++++++++-----------
 3 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 763dbe1f8fdb..1f5a6682b768 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -92,7 +92,11 @@ pub(crate) fn boot(
         let static_info = self
             .cmdq
             .send_gmc_command(GspInit::new(pdev, chipset, ctx.vgpu.state())?, |event| {
-                ctx.handle_load_exec_event(libos_dma_address, bootloader_app_version, event)
+                ctx.try_handle_load_exec_event(libos_dma_address, bootloader_app_version, event)
+                    .unwrap_or_else(|| {
+                        event.log(dev);
+                        Ok(())
+                    })
             })?
             .map_err(|status| {
                 dev_err!(dev, "GSP_INIT failed with status {:#x}\n", status);
diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 6565a8fb0e96..14ef82db7be7 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -281,7 +281,7 @@ fn reply_status(&self, command: GmcCommandId, seq: u32) -> Option<u32> {
     ///
     /// A reply that nobody claimed (e.g. one that arrived after its request timed out) and an
     /// unknown command id are logged at warning level. Other events are not logged.
-    pub(super) fn log(&self, dev: &device::Device) {
+    pub(crate) fn log(&self, dev: &device::Device) {
         let command = self.header.command();
         let seq = self.header.sequence();
 
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 7d379eb13e02..752259a55059 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -120,7 +120,7 @@ pub(super) fn resume_gsp_rm(
 }
 
 impl GspBootContext<'_, '_> {
-    /// Runs the handler of the load-and-execute event `event`.
+    /// Runs the handler of `event` if it is a load-and-execute event, or returns `None` otherwise.
     ///
     /// The command ID of `event` selects the handler, and the payload of `event`
     /// holds the parameters of that handler. Each handler is followed by
@@ -129,20 +129,19 @@ impl GspBootContext<'_, '_> {
     ///
     /// # Errors
     ///
-    /// - `EINVAL` if the command ID of `event` is not that of a load-and-execute
-    ///   event, or if the payload of `event` is shorter than the parameters of
+    /// - `EINVAL` if the payload of `event` is shorter than the parameters of
     ///   the handler.
     /// - `EIO` if the binary did not start or reported a non-zero status in
     ///   `MAILBOX0`.
     ///
     /// Errors from the handlers and from the resume of GSP-RM are propagated
     /// as-is.
-    pub(super) fn handle_load_exec_event(
+    pub(super) fn try_handle_load_exec_event(
         &self,
         libos_dma_address: DmaAddress,
         bootloader_app_version: u32,
         event: &GmcMessage<'_>,
-    ) -> Result {
+    ) -> Option<Result> {
         let dev = self.dev();
         let command = event.header().command();
         let (slice_1, slice_2) = event.payload();
@@ -159,13 +158,10 @@ pub(super) fn handle_load_exec_event(
                 HsBinaryParams::read(&mut payload)
                     .and_then(|params| self.handle_hs_binary(&params)),
             ),
-            _ => {
-                dev_err!(dev, "Not a load-and-execute event: {:?}\n", command);
-                return Err(EINVAL);
-            }
+            _ => return None,
         };
 
-        result
+        let result = result
             .and_then(|mbox0| match mbox0 {
                 FLCN_OK => {
                     dev_dbg!(dev, "Binary of load-and-execute event {:?} succeeded\n", id);
@@ -198,7 +194,9 @@ pub(super) fn handle_load_exec_event(
             })
             .inspect_err(|e| {
                 dev_err!(dev, "Load-and-execute event {:?} failed: {:?}\n", id, e);
-            })
+            });
+
+        Some(result)
     }
 
     /// Waits until GSP-RM has suspended the RISC-V core, and then resets the GSP

-- 
2.56.1

