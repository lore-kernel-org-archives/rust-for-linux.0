Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797949823;
	b=5O2Eeibgj2GDRchN2xlr/l3AsttUd3xo+8f5ILv2h4nJ17nirdNpV5hzclNF1WZqse4v
	 hN2I0gy6nb/TcwzNGIwnOVB/1BkaSmG5EGlggjGQXsfKKIfEOXsya1e2/7KugdrYpLcQF
	 jS55Ss0+vB3nQelRzQAo+Oq18Bujz639prYzFfYEYmga7mVeBz9M/nIW6P8lgHqXS1yqb
	 Z+ldKCHwNb6VK/vb6+BnwY/NDEn5EV8sdTXoWz6nPnXuCGCM3UgbLVSJT2Ukce9Be8DAg
	 MuTGHQpaW36se01O9Cywj2/6pb4l4T7mpdKKCYSwNYF00bMeuBdTW1pARRZJ/SiAbfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949823;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=+ujAVOtaF0ikQEpCV0/Bln8//EjaQ0BVGC2aJv1yuIo=;
	b=YWlDNt7V/qoHVfErSNYLm7LKiD0P92GIgUjEXn2PEZr1s/8aj2/g5y0PuPEVc4dxl6QO
	 ZzksA8DuV4/R01Ou1JUyWevkX5zd8O94/R7UEFBhVj8FdV5837fT8V1+FKxlwEDy2b2yk
	 tSDW84KQB6j8Fr/HV36KyFZcvJyUsw+bxt/+0s/vIWxmZiBwZIKEakK+ImNQh/ULCEFjp
	 5z7aOUKfKtVjOCFHQaJTuyfetxSmsS1nTzgFT8ZopgVfPED1piw8MWN6UmRTjQqbil1R+
	 82ht3X6i64eGfOnxbKPDHOYCO+Fv0GDIlqa5F3hpF6QkljuMfnHg+Lpnz66hSKUEAng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TR5ec2MS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.20
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011020.outbound.protection.outlook.com [52.101.57.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE151606A334;
	Tue, 22 Dec 2026 14:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE151606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TR5ec2MS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ob9TY1UApOoi7tf8E1/q/gpCEYz+1P/2F5SRNfoga+x2L4fkJnc7aN9mcRFPsZT5BuF7tRiGZpMPeejw95pww/D8W/AHHSSRkgzIgjCCxsFzDRu8NJChvCSi18mJvoixqUFJ5/iCHb0yNkkMFhnECaUFL9vkS5uFGZcF7KUL+tpyg7xvbsFycZ7q5+zmUy7wXvvxLUzZ4DSERYL3fN55yxbJNRHKddYilMS73CVWwRNg3HEz3UV2u2AVcPwL9q/J4XRxyLmItQg9GJBCiZhIx2Pdp1qxu/1BFolDMpeCzUoeQAOEkQ8/MZVr3SNDLHC12XYIBv+txLpTVISDo24exg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ujAVOtaF0ikQEpCV0/Bln8//EjaQ0BVGC2aJv1yuIo=;
 b=fB9pZEMwKMrjEd1uAEbvzTttVj1Q66ppXc7aqfyQtIwIRsSU8gXfSMF8bCYhhhOSWf4rXxzQeMPq2kD/ycyZLKC9ph/NC+UJkN0ZsBfODHVjdwIUasJ8byuOCWtl/7wL0k3l9ejbHhZQhBoP/pykibm1A74lXPt0O+SoaoCbM1eX+H11sjdPclT3YfN5DNoptqnva21SniYDKDit+yorqnwQ18fGHOCKBm/Aeb66WThy59WeP2a5GGXckn1VmSNkt04Ow2bBBulVFywblsIyUmPurDfiMZAMUfYSjhRjvdunifiPNCZ8LwxVvj5UVla8zNYuMND2LVeYwWCXZaqD4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ujAVOtaF0ikQEpCV0/Bln8//EjaQ0BVGC2aJv1yuIo=;
 b=TR5ec2MSPg+ywcHNC13DzU+ezMefvd9NDuASq7XrNEG+xcV0bcG0g/rZ/BNDCfoE86I5EyCz5ZedDcdDHJ+tOOWSsg9GfLgOEd5lQG47onEkd2gmqgE/jluwXjrcJo0BMyjYdxNzEQ7omVy3DO+UncBdh14YtnAQVox88z27pe7xUbcUQXt3nLLE8spM/cOigAMpQemQcACANS0Q94G0bUOnWn7dY7CsBRCF2bo9KS8giErQkjCKrjswDTHRUr7Yluc5TghbGmzFQgH05shz8SmXTlq1rgmm9gdHiKoTYHDmDoNtX2Fuie2LSzpDcPxRa00Reu2RENKvvzjn4zXZZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8996.namprd12.prod.outlook.com (2603:10b6:610:170::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 14:30:06 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 14:30:06 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 23:30:03 +0900
Message-Id: <DNRC0GY0DP12.2GZXTW39HM0U0@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Gary Guo" <gary@garyguo.net>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, <a.hindborg@kernel.org>,
 <abdiel.janulgue@gmail.com>, <airlied@gmail.com>, <aliceryhl@google.com>,
 <apopple@nvidia.com>, <bjorn3_gh@protonmail.com>, <boqun@kernel.org>,
 <dakr@kernel.org>, <daniel.almeida@collabora.com>,
 <driver-core@lists.linux.dev>, <ecourtney@nvidia.com>,
 <jhubbard@nvidia.com>, <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
 <nova-gpu@lists.linux.dev>, <robin.murphy@arm.com>,
 <rust-for-linux@vger.kernel.org>, <simona@ffwll.ch>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <ttabi@nvidia.com>, <work@onurozkan.dev>,
 <zhiw@nvidia.com>, "Joshua Liebow-Feeser" <joshlf@google.com>, "Jack Wrenn"
 <jswrenn@google.com>
Subject: Re: [PATCH 3/8] gpu: nova-core: enable
 zerocopy_derive_union_into_bytes
References: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
 <20261221145024.26126-1-ojeda@kernel.org>
 <DNQYBGNXYNY4.5K4A4QSHVWN9@nvidia.com>
 <DNRAGQ51MB8G.4A3PG926LPXA@garyguo.net>
 <DNRAW1FPG8RW.1SYLBU3XEJI7Z@nvidia.com>
 <DNRBPVN5RORY.3R2KXWAZKQY2B@garyguo.net>
In-Reply-To: <DNRBPVN5RORY.3R2KXWAZKQY2B@garyguo.net>
X-ClientProxiedBy: TYWPR01CA0049.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::20) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8996:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e626650-8286-4a17-2cfe-08df6038132b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ZwJW+atqVnq1YF4PMZsNwLLtWmgdAPr7uZTiK7gtAmnpoKawrUlDg9AtovFSCi+qTH5QjKy2MUL0Z+Br7zWoqIDkn3UI26/X4W1F0Gp8TRItFAFGW5NdaHXszVvc0D/3fLiRyxDHrqFyIjXzRxQKqI4OM7Apg5rwYxwsn8avG9U3VW+RiumI44311uRk4ybQLajkqc5+grzLZn3cAbfwqn4hkctfqmuTlBFP4/LhjktxdAVJyhSxdf7jCUUllJGcJPTdQBJSwrDKItTiv5QqxGelWCiaksmncHZR1gH+MMaD2gpm++oSocQRnWG4NvoJYYQCWGEs1BPfddKYzcXiz25on7DElIERW/BTUA/cGtgwod6t9vLuCNJDk0n/XmOPnbGGRxxXL/y79pZ+O4NLjJzbmFwSO58mcZ4hv8G0gJFCCiqHvkqlQ3GxtlvrotxAIYmB3xuV22y2cuqsqtqSCBuWLI5h0ILWVSU+wo7cFzMdP0TUHF47vvwoI1gkEkm+/454i9x3WM38vH0XACdnxmObSZWU6EiLU2nA8Nve/mOHSGhEotQDpFVPRrq4mnt6p4bH2I6lcQwE1UUplo3+atPpUVl9uCQsCzfEa5FPAdpJ/CdTiNXOX0hf3bA/9aRGZYqSVvM4CsaqCBoDvGZSy8VHdzJCOX0X/9swxI9m33k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aFBmcDljOElzTTVnYnJtNUZDak5pNXFFNENjSGtKQ2RXM0VWR0c4VW9aTVR6?=
 =?utf-8?B?b2pscHEvSmtLWlA2dTV5UktsT2U2Nk53REFOd3d2OGU5MU15aE1UQXMvbFNM?=
 =?utf-8?B?SXViNmlWOHprVFNmZ2F6S2tGWHRoSEk3ZHJuSVhXcDN1ak44WmVyVkU0anQ0?=
 =?utf-8?B?dTE1dGZQeW9VTXRnM0VwV1J6bHQxeW1jeWU2Q0JXU3Y1VWFZbjQvL3JQckMz?=
 =?utf-8?B?c2o2Q3hoYWZOWnR3V2JhMVBKb0R1WG5uVjVUeHUwaUV2a0pFb3J5cHY2WlMz?=
 =?utf-8?B?cWE2NTNSc2ZHUFRRdW84bXlXSkw0cnpXazRsa0tibFNVNnQzNUJxRU9HWVBs?=
 =?utf-8?B?ZFhVWXBUWFZMbC9icG5iNWxJSlliTjZKY2Z5YTExZXdXdXc5M2NjMmZhQ3VN?=
 =?utf-8?B?amZqSDBQUmk5bHRPR0ZMaHdzc2tYYWl2TG1ucnBnem5kcXNBRUhXN1hXK082?=
 =?utf-8?B?Rjd1Tzd1UGJEekNycFdIVTlpMnNER20vWnNxOEdTdUttNzM4SHEzeHN5WEdz?=
 =?utf-8?B?cGpHVHc5TVovNEhCazBkRmZYY3Btc0pVQUFNTDNibjZXZWVmN1FpVEVTTmZr?=
 =?utf-8?B?SlFqdE9FK2xIVkFxMUhXaHdhT2ZNM1BKYzhUd3JBd0g4a2hscHQ5OUkxU0hP?=
 =?utf-8?B?UUdDZTlSbVlvaTVXVnNUdUN5czRENDVJekJMY0s3Y0JKZm5zQVpEQmh4RTUr?=
 =?utf-8?B?aHBWY1hoUHh0YllkRWlMMkJqVFNnRVJ1bXVOT1NiNGdDR1ZzTFVaY0sxN0lU?=
 =?utf-8?B?TGI5ZHFGWVEwTHdIa3pEdTdqY0tXZXdMWERra1M4U0QzNStuczRGN3JSMjNs?=
 =?utf-8?B?ZmlrUDAwYnJUVWVOUWsybjZ3Z1RWM1laQ1dXUXRDT3N4VmdIUVNOdUJTUFVn?=
 =?utf-8?B?WVU0KytZMXJjVk1Bb0haSmU2Qk5xMWJVbXgyVjkzRUNZNTNlQUtrZEd4OG1O?=
 =?utf-8?B?SnlMSWZkTXV2aU9WZzEzSWRCd25JZHNTTDFYR0k1dWV5R01Xak05bHQ1bEFu?=
 =?utf-8?B?amNtL1NnVTRER2IybzJpRnAzL2xIZ1lUZjk2clhmU0lvYnlsS3RRVFl0STkv?=
 =?utf-8?B?bjlLSWlEMFFJbmF1bGl2UXU4OFN4eGFLbzBMTmZ1d0N5cnJmMUZaZXdPUzZr?=
 =?utf-8?B?UHZQMk5KQzkzdmtxd1BYNG44NEZwUHlxV2FlSWk5MDgvbW5uUmFkUEZjcHBV?=
 =?utf-8?B?blJlRTM1anFwMHVwdS9pOUhjODlNNEpYT3BHTitPZlZOUCtieTBZYjg4MEh2?=
 =?utf-8?B?cXRrWkRRTXNyd2wzTVJKVks3aXlsMHk3dXNHL252ZFYxWkpBNkdnTWsvSU0w?=
 =?utf-8?B?RXo1N2ZjUWxYakpUM0ExRklnaHpIaXJZUjFGUjdZZ2wxSjRnYk9TamlYKzJG?=
 =?utf-8?B?eGJJcWxTUWdudU43aDMvTUp5R0hPSkJwY3FlN1NzTkp0UjU1Wnd3MmhiKzRJ?=
 =?utf-8?B?S1R3RzhYTm1tN0NRY3A1amFOdGt4MmZHem5zR1NObkx6UHlCYkVvdU9RQzVG?=
 =?utf-8?B?eEVZekdYNjVHUHR3MlJxRzg5cnhBVmlONXQ5eXFZK0NaYU9kb2VkSmtvdE1u?=
 =?utf-8?B?blhTLzB2bGlxVFY2RmFsSG9NS1FML2h4eW9LVmFHdytkNjFGK2Jtc2FGbUE0?=
 =?utf-8?B?THBpQ1cvVmdmdTI0cjNZekpGQ2Z0M005bnh6WS9ITkNzVTdlelBrWDBFLzFJ?=
 =?utf-8?B?bk9POSs4bkV0cGc4aEpXeFdPMkFENFhMOTR5VCtFV3lkNUxFUHMvVDc1VWh5?=
 =?utf-8?B?bjdESWxBZG5MKzMyb0FaZGoyU01RYXdnQmc4UC9uaElxNlFQV3llSUJ1TGtj?=
 =?utf-8?B?ZlRzQmF2Um9mZkd1RTEyR1BROENYd04wam5xNGc3UXB4bzVtemxqSTErS2xx?=
 =?utf-8?B?cUJhSk1XUlNUS2kwMXpkRE1nVlVGamkyMjRtcklTU0poSThNUTE4NTJYWDAr?=
 =?utf-8?B?eUhrcGFVcE1GVmxFVEtGdjc0R2ZtdFRkU0d3U1ZKai9MWGpKM2h0QWpSN0Vi?=
 =?utf-8?B?VVFpbVkwdGFGTmpJUTA4a1dzaVcyZ1ExTHhzV0lKUVMydFZOSXkvZWRJTG0z?=
 =?utf-8?B?YWNsaisvRDVKZ2pJVUswQ2Nja2ZRV3o5RWQrZS9nU1U2aE1qUHFnU1ZmOU51?=
 =?utf-8?B?elI5QjBxd25pVWlCVE90RldDTVB5V2JOS0IvTHEvaEFKVEY2UXBpM2RhTnNK?=
 =?utf-8?B?UldPd3FnVWpQVEVHRTc2dG9IWWd4b2tScmhJTi95N2xUblk0cUhmeDdUbDlq?=
 =?utf-8?B?K3NCWnlJQm5kVlB3UWFERnFJNXI4Q2E4REVzeGpNZmllc3RybTFPT1E3VnFt?=
 =?utf-8?B?QWhrQklEQWVNaVdISk1QK0hZcmFRZ3ZIL00wcHFqN0E4Mi9PQXF4aElUM3Mz?=
 =?utf-8?Q?pHfXPb52n28TnJrXivNKcaUF2gLAx6U93XSDBrPn1eevW?=
X-MS-Exchange-AntiSpam-MessageData-1: 8+tQr5N5H41bew==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e626650-8286-4a17-2cfe-08df6038132b
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:30:06.7281
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hrVT1/r7N6TMgMBu3/dj29VFCgIICtumuRmZ14CQmDnnAEea8wiMoxV+mdBRFnAkz6p9jqonaOi7tq8/N1itMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8996

On Tue Dec 22, 2026 at 11:16 PM JST, Gary Guo wrote:
> On Tue Dec 22, 2026 at 1:37 PM GMT, Alexandre Courbot wrote:
>> On Tue Dec 22, 2026 at 10:17 PM JST, Gary Guo wrote:
>>>
>>> I'm hesistant against global enablement. It's quite possible that the A=
PI
>>> surface will change (perhaps by requiring a `#[zerocopy(unsafe(IntoByte=
s))]` or
>>> something in the future as a way to promise that the safety invariant o=
f the
>>> type to the library, so we should at least have an easy way of auditing=
 which
>>> code depends on this feature.
>>
>> Is a nova-core only enablement ok with you for now? I'd like to move to
>> zerocopy before we merge the vGPU code, and the next features will also
>> feature new messages that will need to use either it or the legacy
>> transmute module.
>
> I think targeted enablement is fine, I do think it's better to have the m=
acro
> checking for implicit padding than just unsafely asserting via manual
> implementation.

Yes, enabling this has unvealed one type that wasn't explicitly padded
as it should have been. So the macro is definitely an improvement on
that front.

