Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798165353;
	b=khFiaqVA5Uju2x3ytWg3sKqjum8Xl+tGydVzhT+LG+Ogoa/mCBpNO2YWRG+ZyzmcnmhW
	 HayGZ6WlUc/9BLheqeiuyHi195ETgkxeTC/iaifKqWSL4VAcZpBTbR/yXxtZIUJnZ1QP7
	 Tx60r96APGsAc9UEQ1hyNvHcT1I6iNzC66CztvV+3KXsWTca03mHyJlIshSMMzIBDLySV
	 jQgoZdleA0wELhWPjp91v3Bkhg/Q+ogNaMPrIaADsDhiBG4hEQZn97aqkZl0svKjjfRHM
	 SkG4KGunUnKRaDNHf/aP1Fc3OnaphkFY1HRPkpEo6F+3D1j3pWxmEEZeURFOlBuAIOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165353;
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
	bh=2VQOaQmxQlNYOutyeDoLkM68oj4U+WzWf5KqqmNrYO0=;
	b=34emFyih2mokQ5Zhb8lmjMqI1b+UwAf16JWh/JdsRsuq3NQsbRiKmgxcCYHqWkOALM1u
	 LJJEWpiVB+8jAoIB+VyFYjI9ORz2H6vLuLNeF5q8emgN3TQSayjD9MXiUjAH1aUHK/9i6
	 RZxlHek0Rw1DfRFKpZ4Rtijlc3cW+uZxkV5SgEbWhnqONhraAr3/76tfHm14oFTbJxrvf
	 PRqNXZzNoD7I2gIvB0hCDONxAGi9rW27Y+JJuJIMj121HnoEZphlkBmws1aPzLA+osEyw
	 LY7R1sKW/ebVqfpxTXYVHpt42AnoiB8VRajd2YhuE5+69Fs8pOs8KmZhFx1zJFYLeLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eX1BeLGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.4
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010004.outbound.protection.outlook.com [52.101.56.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF21A606A323;
	Fri, 25 Dec 2026 02:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF21A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eX1BeLGr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=maazdb4ou6YpQei0d5I7UmSSF7Yl9sc5U01J668GmuaN5eNJfSPCrqMhVNaDUp9nYerd0Kn4dO+nZedcqaPmmKOcG3QH2T2CRh13fF7qJUM/ChhLHtDd2gXQ6YwIeOoKeAplKrmLh6r/PU3swuDBjxNxAA5sLFKPdTIgcb0Dsvyi99gQH/TWiQHK8raR7IN0gw0pZXh8Fbq63jQP/eBE2i59pH47vMfSM5EZfcAbsc3o4rqDleU64y6DXDfCIFTfmL5gBAjzEHWmR2g67ceefN8lPSVz6AwUfVsQIBd1ZHAijilArAgfgMcLmR5YcUtv1plD1Ub1D8xgHHu8OX8P2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2VQOaQmxQlNYOutyeDoLkM68oj4U+WzWf5KqqmNrYO0=;
 b=FU5lMF4dc1wx1VAXIH1m7ulf5tLKfcGSI6nDpCYcKP6U3ldzIFbA0E5aM4LM97c8QKNsQJPgiXRtEGEbO4ruhJwHourhrkjrTPG1KW8BTGhi6mIojgUlIE4W9Y5sZQ07BsLJcmxh2i6Fe8H/NSPCV4uybuWiE+8XsaKMYHRG5jjpFVGehgYVRY28NrCtucC1ull5xonqf0k/kAQF2xZhgRTEFzg9QECFhOBEkn46JbQk0wFRdaHOT/1Ra/2EiGfbyV6WZjVybNZX0bOmIR5u1Yeo92zwlly31RgARREBNzJrlOA5phiMfrg3LDyoC/Z37d5N5PXqNj6IZE0Y0HXu2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2VQOaQmxQlNYOutyeDoLkM68oj4U+WzWf5KqqmNrYO0=;
 b=eX1BeLGrRhUEieLBL9wU30O2+03sHHvL3u+huhS1y5UNOJV7Ziw5u9yox2gFSq6jpmt/uBrNUy80ZVQcBpBcAtftODCZ6U3Ew+8Angy9WGTDZLMK25HPENj4xMsGaBtDHOKMJzxtm8k1pwMekGQ2oWDT2knWEGvCt7IOIVooEbpTTCP9uk2IrMpwJ7lLy4CMOorwLrIf97si7hXJjZ8Dy7LWA74vxF7oHR3swmZzvG/iqLl1kUS0PCpNdcV7n6oV+AWtlI0ftW8YruYuz92LJuesIViue0fPUz6p2UrtnBP+yZWi8foTembHQtaWeVDE1vu29x1M9wqzZUaDpF9gvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DM6PR12MB4330.namprd12.prod.outlook.com (2603:10b6:5:21d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 02:22:28 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 02:22:28 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 25 Dec 2026 11:22:22 +0900
Subject: [PATCH 1/2] gpu: nova-core: update bindings to r620
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-nova-r620-v1-1-868a276c4c1d@nvidia.com>
References: <20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com>
In-Reply-To: <20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0044.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::8) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 93204517-5295-421a-d20d-08df622debf0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|376014|261223233116899003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022115727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	hmEHZIVif0V12CEgExyddq2FggI0JobkfW2nI3/iQugo+AU9DoIA/Zwln1No3XL/B1mB53NDrEIAQVx7aix9mwEb7eoGy5BTb6QHY6KkjEtM1CnwmC+7zVq070eHO5+eKG/ClUGABKq5rLRVP5WgLw6i46O7eJ5jqIeYijetk8IdJ9tefVw3iaXMlYbH47ibjPtHwBAxZxcKxcmDTCR+nj5h5tEtMzEG25rX/HaYsOtupzsOVfh12194j01sGkxcSwOlszaYWt0S48OJbEPgw2G+E4CqXT+tR3g3vhPROHel0sYbBj6JBhl5MwiANrT34ySx33YZMMfiIr8aQ/l7PEOWGIfIBkNuhBFEkYF03OxXWLERINNkJfC6yrmxKjO2FucZYaHkYa7oKt84yQZY8/ohjhrx4vAm4nTa0BZloeSlnqfNWGPx0+NWan1dNhkQf3phCcD7WEU8HaLpb+V13C5dcA3JmnMztjrXshBzJm+Gj+mpWbeGB9yf3lCJM2usWBfu5LFZbV7laGSISrfQxp53vxXabnK3qXDsrvT9pe112Ze3eCkTiGjwdvrKC/ztAviotXaq3G5vAiImNK7ZKXfbq0ROT4qEevPRBeH0G2KpLv5r95qHlajl7RgFTng1Wwo8w29EIDmiQn5GPgoTjyiRBiwPQRDYdWwkfmI4ku8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022115727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEs2Rm93aDYyN1ozbnp3blc1VGZSWlhxc3FrdzBzRkh5aXFrMGJRWDROdnQ3?=
 =?utf-8?B?VUdDWWR3dkcrblV5MWl1Z2tRS3V4Q3JvQThUQUplQjlPTUsyMndIYlVOZzZG?=
 =?utf-8?B?aS9LbGhpakhYRFE3aU5RWjQ0MDgzdHQxbmhyTzh3ZUVwaFpPQ0FMQ3Myb0lD?=
 =?utf-8?B?OTZZRVBKTDBwNnI1SnVQMlBjNGMwVnRScE5UaURJNWVJUW8zeFUrMU9KUVpS?=
 =?utf-8?B?UzRuQ3JaQitEQnZsZTZrY0hERVpZRUpudDkySWRzaHUwaGZ5NXRHVk9IZGFM?=
 =?utf-8?B?a3VqMjBNbndFcGlVL1AzQW5sWjVuejI2a1dqTFBHY2pjb1YzZlROU0RoSTF6?=
 =?utf-8?B?S2RGcHFrWXQ2eW1mUmg4aTYwWDJzS3ZGMVBZV2g0NndmaFc4RXNUMVg5N1JX?=
 =?utf-8?B?R1RKQzdmQTNZNW40SHdlOENtazcvS1RVWlBhMlY2Z0hiZ1FkRlhMWmRBZFlx?=
 =?utf-8?B?NHRFbEk1M3BPbktDS0ZNcTF1SmIzeGsvcE5mL0I4TjZMbVpQWUh0T1lEdDZi?=
 =?utf-8?B?dURaTlE5SHNjWHI2L1JBbnZJTWNWNG1CVG1RUzNwb2ZVcnVUczE1VVNCd3l3?=
 =?utf-8?B?bG94cUdzQUlxSkhsQlZFRmlRZDZ1RCs5UFdHS1NlbVdKdWJCaXRTbTBNcHZr?=
 =?utf-8?B?S2N3RGdFZnlpNVJpcXRKMzloSFYvWWs1TEFDN1VyN1B4UUJ0V0E3aWxHZ1JF?=
 =?utf-8?B?YVJKMXVmdVMzS1ZTUVFGbTBncmIvWGNyS20vWTNwQUJHZVViTEszOVNVWGxa?=
 =?utf-8?B?dHFVSlAwSWhaY3Avckg0N0NZaVNmL1Nna3lMVGwzTytwYTJ3d3MrUkVIOHVN?=
 =?utf-8?B?UzV2U0ZQeSs3MCtpN2ZwOEN3aUQxWW8rbk43ZmhmRXY5b2ZJL1gzaEtTM0hY?=
 =?utf-8?B?bTZEK2FGdFVOWG1kYzVPWTY1RVVmUWVxeHUrbTcvYTVyMnhyejIva00rcmlP?=
 =?utf-8?B?NURCU2RGdDJWdFFqYW1EVWNCVmhxWmRzTEs1Ymc4dDBLaW1CS2grTEVTZ2Q1?=
 =?utf-8?B?dVhpZ1J1VVVHVU5vL3pTZjcyV1pMVW1WaEcwOUlRSDBNWitMajJpeHRPWm5t?=
 =?utf-8?B?S3VneGp0VHZCSWJwQmxpbEJxcnNvYU5RdElDQldjK2ltQVJxSXpWWXRWTUZM?=
 =?utf-8?B?VnpHbVcyODhlYW1UR0ZQMEJGWmo4WU81N21KWmVxYXBhemJpbjN6NnY1bFUr?=
 =?utf-8?B?TU9Kb0h1Zk4zRm5qM2RHWWx6T2ErSlFnenJ2YVFpaHdzWFNsMlU5Y1AwQURj?=
 =?utf-8?B?NjFRRVRZZ3U3Y3AzMDNHTDB3N0tYQmVNdzhMR0wvL2xVN01CTmNiaEJlOXhQ?=
 =?utf-8?B?eXp5ZDhjT1AxVmh2b2huN042dHljZllEenord2UrTmxSOW9wcjNXQzJVS1h2?=
 =?utf-8?B?WDREUFdwYUJzSDh4QXlqWWVPOFB2Vm9STkUzbUp2Zk5MRElON09jZVZPSVIx?=
 =?utf-8?B?NUkvKzAyNDhGUXQzMlorYXI5UWFTVm5Zd0pXdWZDSGVXdlZlZVNma0RiMDNr?=
 =?utf-8?B?UklhczZ5N2JLR1E5SUowa0xuOXBvVkxiMGgwbjk0c3ZGNkNMTEc0bnlTUHhE?=
 =?utf-8?B?NENFZ0tMMDZOMlc5alEvbGgxZ2ZQOGpvL0FkYXpOaW1LKzlYYUwxZXRsUmwv?=
 =?utf-8?B?YW5YbnhvOFp5L0dSLzZMekpnZ0tIRkZ6Y1R5NUYzeVRnVlZQVzNzeFFyUTJq?=
 =?utf-8?B?SjQ4ZVAvRW1kbThIS3lpZDFnc3RFSmczdUJFUlVIaERnSllUYk1nVFo4M2h4?=
 =?utf-8?B?eEQ2b0dEQ2VXaG5FWHdQMjJaR0xLbkc1Qkl0elpPeFVmWitkNUxpMGZZUFMz?=
 =?utf-8?B?WlJhbGhYbmhoLytwdzFJcVR2SHErSGM2SVRrQ3NSYU5tY1dHeG9qMGFZMlM4?=
 =?utf-8?B?bVVLWEhJRk9MbEZRWmozMGc5d0Zxc3RlS0p3U253eG0va21BTXJaYnVzMkMx?=
 =?utf-8?B?ZnEySlg2UU41VXdwRFRYT1NEOVBMRTVFL2VYajZnc1lpUHZSekdtMHd1bGxn?=
 =?utf-8?B?VkJXSlplaG1NZS9iQzRoMTk1ZzI5OVk0cHlzWEVCc3NLbmp1S2dyNEdPQkJI?=
 =?utf-8?B?ZmNjSHlwSzlhd1VuWVFMZDhjTElXZFZkQ0M1b3JLMS9ZMDJSWHhYM3NGY0R0?=
 =?utf-8?B?VER6KzVKVVdocGluV3FKeWRRRFpzUVp0emYvQnBXMGRjbExkc2ZmdEtQcVl0?=
 =?utf-8?B?Mjc4RSsxNXp3MTdxUE5mbHRCdmhRVndMak9rMWJzZHpsQ0RLdnZFM2NPRUxT?=
 =?utf-8?B?MTNUVmFHM29pMWZJMjAzdVA3R0phZEt3SGl4UzF1bytCQmVZRnR6UmhlOFdE?=
 =?utf-8?B?d21Ibks0SGRXeVpYb1BTbmtkZ3VHNTZnN0E3cldFMFRvYS9zbE5VbVZ1UGZ4?=
 =?utf-8?Q?+IUY/6QrfpfHlxzyfr+I+N7d3V6RNcyrjT7neejAK/6dG?=
X-MS-Exchange-AntiSpam-MessageData-1: +Xf9b+QW6hUy0Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93204517-5295-421a-d20d-08df622debf0
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 02:22:28.2472
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CAJK526eBG8eY4fH2VTLyODjTjCNtbA1FpQCtLUPWo+KX7upAGeIgv1dpfgL5OIZL6lGkKaro1Aio8Eom+fZlg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4330

Update the bindings with a copy generated from OpenRM 620.70.06. The
layout of the generated data structures remains backward-compatible with
the previous 615.71.09, but with a few new members as well as new VGPU
and GMC commands.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 26 ++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index 90243331ef9b..b1f896bd837d 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -101,12 +101,14 @@ impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
 pub const NV_VGPU_MSG_FUNCTION_LOG: _bindgen_ty_2 = 11;
 pub const NV_VGPU_MSG_FUNCTION_UNLOADING_GUEST_DRIVER: _bindgen_ty_2 = 47;
 pub const NV_VGPU_MSG_FUNCTION_GET_STATIC_INFO: _bindgen_ty_2 = 51;
+pub const NV_VGPU_MSG_FUNCTION_RESERVED_58: _bindgen_ty_2 = 58;
 pub const NV_VGPU_MSG_FUNCTION_GET_GSP_STATIC_INFO: _bindgen_ty_2 = 65;
 pub const NV_VGPU_MSG_FUNCTION_CONTINUATION_RECORD: _bindgen_ty_2 = 71;
 pub const NV_VGPU_MSG_FUNCTION_GSP_SET_SYSTEM_INFO: _bindgen_ty_2 = 72;
 pub const NV_VGPU_MSG_FUNCTION_SET_REGISTRY: _bindgen_ty_2 = 73;
 pub const NV_VGPU_MSG_FUNCTION_GSP_INIT_POST_OBJGPU: _bindgen_ty_2 = 74;
 pub const NV_VGPU_MSG_FUNCTION_GSP_RM_CONTROL: _bindgen_ty_2 = 76;
+pub const NV_VGPU_MSG_FUNCTION_SEND_GUEST_STUN_COMPLETION: _bindgen_ty_2 = 232;
 pub type _bindgen_ty_2 = ffi::c_uint;
 pub const NV_VGPU_MSG_EVENT_GSP_INIT_DONE: _bindgen_ty_3 = 4097;
 pub const NV_VGPU_MSG_EVENT_POST_EVENT: _bindgen_ty_3 = 4099;
@@ -155,6 +157,7 @@ pub struct GSP_ARGUMENTS_CACHED {
     pub rmStateMonitorBufferArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_3,
     pub bindataArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_4,
     pub vbiosOverrideArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_5,
+    pub ctxswDumpArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_6,
 }
 #[repr(C)]
 #[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
@@ -187,6 +190,12 @@ pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_5 {
     pub size: u64_,
 }
 #[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_6 {
+    pub radix3: u64_,
+    pub size: u64_,
+}
+#[repr(C)]
 #[derive(Copy, Clone, MaybeZeroable)]
 pub union rpc_message_rpc_union_field_v03_00 {
     pub spare: u32_,
@@ -479,7 +488,11 @@ fn default() -> Self {
 pub const GMCAPI_COMMANDS_GMCAPI_CMD_VGPU_MGR_ALLOC_GSP_CEUTILS: GMCAPI_COMMANDS = 131110;
 pub const GMCAPI_COMMANDS_GMCAPI_CMD_VGPU_MGR_FREE_GSP_CEUTILS: GMCAPI_COMMANDS = 131111;
 pub const GMCAPI_COMMANDS_GMCAPI_CMD_SCHED_CONTROL: GMCAPI_COMMANDS = 196609;
+pub const GMCAPI_COMMANDS_GMCAPI_CMD_SCHED_RC_DONE: GMCAPI_COMMANDS = 196610;
+pub const GMCAPI_COMMANDS_GMCAPI_CMD_SCHED_RC_RECOVER_RUNLIST: GMCAPI_COMMANDS = 196611;
 pub const GMCAPI_COMMANDS_GMCAPI_CMD_MMU_FAULT_QUEUED: GMCAPI_COMMANDS = 262145;
+pub const GMCAPI_COMMANDS_GMCAPI_CMD_GR_GET_GOLDEN_CTX_IMAGE_INFO: GMCAPI_COMMANDS = 327681;
+pub const GMCAPI_COMMANDS_GMCAPI_CMD_GR_COPY_GOLDEN_CTX_IMAGE: GMCAPI_COMMANDS = 327682;
 pub const GMCAPI_COMMANDS_GMCAPI_CMD_INVALID: GMCAPI_COMMANDS = 4294967295;
 pub type GMCAPI_COMMANDS = ffi::c_uint;
 pub const GSP_DMA_TARGET_GSP_DMA_TARGET_LOCAL_FB: GSP_DMA_TARGET = 0;
@@ -504,6 +517,8 @@ pub struct GSP_ACR_BOOT_GSP_RM_PARAMS {
     pub bInstInSysMode: u8_,
     pub bIcuEnabled: u8_,
     pub bScrubCbcSr: u8_,
+    pub flags: u32_,
+    pub reserved: u32_,
 }
 impl Default for GSP_ACR_BOOT_GSP_RM_PARAMS {
     fn default() -> Self {
@@ -553,6 +568,11 @@ pub struct GSP_RM_MEM_PARAMS {
     pub flushSysmemAddrValHi: u32_,
 }
 #[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_TDISP_PARAMS {
+    pub bTdispEnabled: u8_,
+}
+#[repr(C)]
 #[derive(Debug, Copy, Clone, MaybeZeroable)]
 pub struct GSP_FMC_BOOT_PARAMS {
     pub magic: u32_,
@@ -562,13 +582,15 @@ pub struct GSP_FMC_BOOT_PARAMS {
     pub initParams: GSP_FMC_INIT_PARAMS,
     pub reserved2: [u64_; 3usize],
     pub bootGspRmParams: GSP_ACR_BOOT_GSP_RM_PARAMS,
-    pub reserved3: [u64_; 4usize],
+    pub reserved3: [u64_; 3usize],
     pub gspRmParams: GSP_RM_PARAMS,
     pub reserved4: [u64_; 2usize],
     pub gspSpdmParams: GSP_SPDM_PARAMS,
     pub reserved5: [u64_; 2usize],
     pub gspRmMemParams: GSP_RM_MEM_PARAMS,
-    pub reserved6: [u64_; 7usize],
+    pub reserved6: [u64_; 6usize],
+    pub gspTdispParams: GSP_TDISP_PARAMS,
+    pub __bindgen_padding_0: [u8; 7usize],
 }
 impl Default for GSP_FMC_BOOT_PARAMS {
     fn default() -> Self {

-- 
2.56.1

