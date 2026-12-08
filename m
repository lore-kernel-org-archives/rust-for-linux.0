Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746982;
	b=NJr1jYsZB6MBeYhkZfbBMrvqTTkQAwtLT/qM2mSZqk3PnGRuuUPCtmA4IzyCbEK3p42V
	 pLqPZ2wHveru49JQKcJrmmbr6mfxyEHvP0niWEm0zw2WKFuTCaVz8yuJwP+ltyNp8l9cu
	 gzMXHqW7gtEI8P1lXgUaZRus9JYHS0qb1+AAr09SHF0JFT0gDzzFuAhRtmf2YK/HXCaHP
	 WxyqZmtq8AEKErePMS2eafyE1Dg+z0nLnjBokbrZeWaTFpaFtSTBzP0hk98rh+c+V79QP
	 Tbugsi/VoBVeeD2QhPy8AyrJYlY8M2er/NHscz4MZ+IYwvne1VuPMLBf2WXLgzQbmpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746982;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=MrZLK/HcpzMG+xxPcIyms50IjYbsmu5yYztPdjoHWgE=;
	b=bIVujd4DtIwXsWVcTcGKl+wZP7zDc9nI3ZqvkZu0awIamTt9gTe/FpGp7W42hr0f67ty
	 YFehUI35zrOkS+jAWL2lGHGIp4GLYq2uBj8slTUFcwCER2tlr8K7g/JUMLaI3QBOJ7Jg+
	 xg9RvqA78ihFxEDPQWjChjTxei3KL04gIL2sIuwOrFlmdN0/bIKAUcefBKwrtExsi5cA8
	 gAIJKc394/vouIpK+C/X1yYdzDk8gllm+t43KBqFsT9aCmgqLTeMlEYeiDhq03yTbKtmd
	 pJg8tTRO8ZSrzowD7PFeiYFHO87hi+VHCZjYlfp0Por7UCP6vb1VAajvkl2Znx3bCFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="k/1qXDzV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.43
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A572606A696
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 16:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A572606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=k/1qXDzV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T7VNOzTABFIXtO0aSTFJw2J31RD6hSx6tIuAFnEYeLAKTSVvGOiJ7GcJhATYV2J689OKGCcFY2g55YuSoP469DDYZBefPNs4fmueSFu7zTLwpXIx012FhOpnGbUUsri3uvHveLE/lfocviI+nd+DJOMsTh5GrrxLjvB9BGwISTt2XaAfaykCJlm6szhxDXt30NcRrvpSAOnFRwvwAg3rJxwOwgGfYqrwS8U6eYBV+yd7akKxD20o+7YpR2yc+S9BQNLf/bRrAkh6F08zDRgSui83iWwLZp83stxa8ftDmDL53XqdJ+mDd663ky5/5mdHxRQuawUvAj5NfDc7Ls6fCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MrZLK/HcpzMG+xxPcIyms50IjYbsmu5yYztPdjoHWgE=;
 b=S99RCF0yA9wKJDJj8x7xWK1A9JGIbZ0RsqY6ESib18O6QHX3fQdocWb3+nvpGReAMrRxcwfdKaGgn1yogpbFmc+jTv+XfRVO4g80TSal5gxaNL3502JMjosHQ4kCu64wdxEafF/5zk7Snqmjg3pOo84kZ5IspTCIfCcE1xsv0bM7bMYaxMtSho6RtOXFkunRpc3+kiyMBbxYFJS2CVLiZmkm731F3q9uRctOq+vJsn7dme9mdGFRMxxvGSeXpb65D4iEVnZEN9ybSus2xJopc5+nQiMJXSEKQTnh//k8mzv7v5w11nZz2O/WhyRxY3F+420h/Scc2Jx1XELfpPCjlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MrZLK/HcpzMG+xxPcIyms50IjYbsmu5yYztPdjoHWgE=;
 b=k/1qXDzV6nU7EXNhX6pHxkGjbJ33f9XdFa99pyQSpHVRMNVlDB0NUfCXQO2bCn8qxLtZ6jVTZ+LaJfuGN/BD8Ba1G6rYo0IDEn01mjbGel2LFmWlWgUaBgLqy4srIN7RY6xgQzDhm1g7IyZLoV3dE5VmSW7ScEkMiBPwDqy3gS79EfgXrRnmaS+38tUzSb/Ad88790opgHWXTAF4z5BJ25z9gJ1aJRnA6yjMEPpioFQLsDSJKjUFrWeeQCzHlVcbJ7RtG3cnTRFkx65LzuP60755N2xL08LqPTDVnIs1FV6iTsQFKNNvz2GLiM+Uaf6igI8LRoIUwbQRpZgF53O6hw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by CY8PR12MB7145.namprd12.prod.outlook.com (2603:10b6:930:5f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:22:43 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:22:43 +0000
Date: Tue, 8 Dec 2026 11:22:35 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Alexandre Courbot <acourbot@nvidia.com>,
	Boming Kong <michaelkongboming@gmail.com>,
	rust-for-linux@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
Message-ID: <axguyyLV3E3n5baE@yury>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
 <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
X-ClientProxiedBy: MW4PR04CA0109.namprd04.prod.outlook.com
 (2603:10b6:303:83::24) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|CY8PR12MB7145:EE_
X-MS-Office365-Filtering-Correlation-Id: dd2df375-fe46-44f4-9be8-08df55477c60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|18002099003|22082099003|10067099003|56012099006|261022075727099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	D3r3hfWrZUagcAjzxTWuTOAeb5ZIkt0p3sCBp+03mUvq/setF5yv5Bn8+M46yPbeGZSX0Z1q30Uh7v69Jildv6oDdkXBrNGglIvZrQFNgFZBea50sdojJKNdgp+ity5gE5Yx7wciM4XcDhOe561E1n+q3AagL3kRSRC681Xi2zstilFq+D1IptOxhZ/O9V9/VnciCDPJrjhpytO6Jjb9Lxqd52wKR+Gpmy51By9/ucKubL/dy6m0YQw9Ka2KKNVsD6qKWNrmiAkvD64dGP0Q5Cn6SYO70eFAMGXbG0EmfMm8vMtE7TaZxhVIk9vhwhxNmr70AfmOQH8WiqsgJxlORKqkBMTg78MmPP5JLMXwl3heSvN25tJ8+fxQ0NAUmxn8zQLGsa2RVUfZ4SHet/gq4jxEgDTQJ8x49TCTwdouTQ9UTrI+CvVHnSpHMOp4QZO48SXxpEhA+LjF4s9HE0A5Hkg21oXE53kyUT9iUn1PMCMWiXd5sEmSiDDneSmY2KBilwlkQ5efPj63EfaWFat3obCh3Ku+J70KKG/cF5oFrHbCKTdxjRLF7JKMLcS9Qg1un8+S25oFGJq+re+RSHF4GnPVwemW7KMZFzuEn3TmMTIKhtH/TYuP094xl8jB2fn9MOJ609czV2i7FR4thoHN6vz1h0evftq9oMg8MfN7+mw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cG5adlZsck9Pdkg0d3ZQcmMxbVcwMXhGcHdlMUxQM2VJejN1b3BYYmJxREpi?=
 =?utf-8?B?V2cvdHhCcnZRdjRPOThHMGM2NjRlWDZlVzZKczF5MTZqK1JNVStjUjRiV0xE?=
 =?utf-8?B?M1h0WW0xTEV2V25TSlIweHVtbGU3UGRZTzUyWUxkZC9aS3VuY3Q1MDdMTURy?=
 =?utf-8?B?YStEZFpIQnR3QmVxR1dwQmxobjFnRFg4MXVXZHM5T0NxdkFKQzJsa3cxSWpZ?=
 =?utf-8?B?QTZjWTFjVGorUHFCRWRXR0FlVjdJcjRocG0vVVV5SDNwTUlsVGhoUDR6N3ZR?=
 =?utf-8?B?THZucTJVaWU0M0UxMVN6dmJZSjRGR1g1MUUrMGhNb2hTeDBkOS9ncUtXMUxZ?=
 =?utf-8?B?a0ZYNmlGTjBhS3cyMmpsVTVIZjhpd3ZROC93V3BhQ2VKVTRTWEMzdkduMU1R?=
 =?utf-8?B?N1F3b210bEFOcFRuMHJlcmo1UitJa3JXMXByOVN3dWg0UVFZY1E0ZG5LU1VF?=
 =?utf-8?B?R2JxQU5vOElWSkMxMVN5OWFTalBxL3FIOERvcWt1eTQwd3FqUjdncVZhS1Nz?=
 =?utf-8?B?ME4xUXRsK0NSTTE0a2dLYndXdkkrRlRiQWd1UHNhYWpISno3YWVQcWVaVFR1?=
 =?utf-8?B?MEZyS2VBeDVxb0o2NE9rTU1ZcVFpWTN0MG9qcGUybWhJQ3VzejNPSzdCVzd0?=
 =?utf-8?B?ZmduajdaQmZPOFJFLzk3a0J5UlpCeDlUdzg0d2RLMVpYOG02cENHTmtoY25l?=
 =?utf-8?B?WVlyS0ZIY3NqTEtHQXZFdllpM1lxSVdYQ3NDa1Fmc0lFazN5Yy9FT1pnbkZO?=
 =?utf-8?B?ZWZQd2FibkVnNlhjTzlJcWhRQlY2RjdQUFFwS2pVbzFPYTdKTHRaVlFoK1g4?=
 =?utf-8?B?L25pQ1VxZm4rY0NFd0lIQXZWS2F2QjhmNDVjdEROVEVkWG0xREd2SkxjcDM5?=
 =?utf-8?B?WEFwNHdvTEd6RE10elRLdUoxbGVHZkh2clVUTDFoTXFwdEFyZUNtSGkyK2pH?=
 =?utf-8?B?b0hiREwwaUFyaWtJTXFQWmJCTEJOOW4zNExJK0ZnckhUYUdlMEpoM21PMTVj?=
 =?utf-8?B?OXdBWk1HdmNkbU5LWEo2RTB2RmY0WkZLNnIwRlU2MzNCeWhqa1pkZndLbm53?=
 =?utf-8?B?UFFLckVaSDd5THJVK3VYTTVXUk9HZHEyRkgwUk5jb1dKOFIzb2tuU2Z0QVhZ?=
 =?utf-8?B?ZU83MkZYd3RsMml4c2RMSTNtdE5oUHdRTVN6QkZEbDRqR3c4Ukh3RmxMbFdK?=
 =?utf-8?B?NzZ5UGFPTDBXT0RsQ2dIVlR6QWxvUVp2ZmFFdzgzTkxsYVVEQzE2Y2tHL3ZO?=
 =?utf-8?B?VjdhT1NmbW42clFBWWJsZkxITTdpdE14Z1FuS2h0QlRHb2tPclMrcDNYQXZ3?=
 =?utf-8?B?a0lEQlNzdlhjU2UwNW5LYjViQkZ1bU9uRHljMW5hblM2N29hRk0zM1hZNXR4?=
 =?utf-8?B?UjZSOFN5c2tDaUVVVkExR2RuMmNwOVF1cTZDS3dJNlZOQVc3UXFxbFk3bHAv?=
 =?utf-8?B?SVRKV24xVnd0d1IzbE1Fc0dXejk1RmVFaXE3OWU4SnhOOU5ZSkRXNnlzdTR0?=
 =?utf-8?B?eXM1Wkh4NHV2ZGkwQkFjVDVhTTZRLzBTRk1xeG43M0tRNTZlV0hSd2UvODNa?=
 =?utf-8?B?aS95UDNsNFJNalZVVVNRSGloaFJSYlgwbnJXQk5ZR3JiYTZhOC9VcnZ0c3pi?=
 =?utf-8?B?N21xbWZhUExMNXZ5VHYxUmdGZWk4S09qWGx6UmZ3K3ZYelZHMWJRSjV5OWs0?=
 =?utf-8?B?RU5QcDdzUXRpcnA0NVRqbVJ2aUVxM2g1d2oyRTA2bnBUV0lYN2xURSsxYTlQ?=
 =?utf-8?B?c0NiN0xvMnU1N1llR0FaYmZKQlVIQ0xGeU1RRFhiYVc2THJCcDY1SzRxOFhY?=
 =?utf-8?B?azBRaHR1aStwbVFpd29ZS0kzSmtLRnFmK20veC9UbElXNEFPYS8ydVBKOTk2?=
 =?utf-8?B?dE9UMkg3R2Y3R3Q3RlAzUGtueGhwdTFoYzgyM2hRQitKOWlDdml0QmFYbGhT?=
 =?utf-8?B?QVhHUkxIb2ZQWndUMGlBcHRUam8wdUw2ejd5c1JsLy9scVQ3a1UzY0RDR3lI?=
 =?utf-8?B?Rk1vR2t3cUNZamlwK3B4QmJYa3BjVU5vVmJrcEswcDJhdzQxTmxOTXkrRVpv?=
 =?utf-8?B?eWtzdWV6eVhSOE5qVXlWNGRadFJEY0dDY2RaUm1zQkF5UUVaVnpabWlaUGZR?=
 =?utf-8?B?K2hNbzlDQjJpSGRjZWd1eTNHeEpCak1aa0pJWjgwQ0xZdWl5Y0F6ZlVxNDlI?=
 =?utf-8?B?bktSMXFyUkZuSmtyZmFqcVFCa2ZCVERFSGtSRGhnQ2VDdGt5N1VTM0lEb1Rx?=
 =?utf-8?B?cFl4THNnWklMRitBRExPeWwxUDBUVVJsVjA2Qm0vYjcvV2k2S2hUcXdHSVUw?=
 =?utf-8?B?NVhMU3g3YjViem82ZzIwekJKbFU3RTFIc2VhTkU1RWR3cEgvOHZISEY4N0t1?=
 =?utf-8?Q?/6tLj7c5ZnYaaQGKhipnIiytAQPyyl5BGhv0E?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd2df375-fe46-44f4-9be8-08df55477c60
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:22:42.8729
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BGk/VMHFJZa9Ak8rNZgQpP0DRgfhZRQb6N/ypcAnARY9Xgg2Tt/uA2b2kDjGb6VHt1yg14ZMjf38nJdM7+rLMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7145

On Tue, Dec 08, 2026 at 04:20:20PM +0100, Miguel Ojeda wrote:
> On Tue, Dec 8, 2026 at 3:19 PM Alexandre Courbot <acourbot@nvidia.com> wrote:
> >
> > In practice, we currently have 2 structs with embeddings out of 234
> > bitfields/registers in the code, and zero pure overlaps.
> 
> Agreed, if those are the numbers, then both should be tagged.
> 
> ...unless we know they will not scale like that in the future. Perhaps
> Yury is thinking of other use cases where embedding is very common?
> Still, even then, we could introduce later on a way to allow embedding
> by default within a particular type for those use cases, rather than
> allow it globally for all bitfields.

In C, embedding and even overlapping is not uncommon beyond the
registers description business, see my reply to Alexandre. I expect
the same in Rust simply by analogy.

Let's implement those checkers on the register level, at least for
now. Then we'll revisit it in a couple years and decide if it's worth
to apply them to bitfields.
