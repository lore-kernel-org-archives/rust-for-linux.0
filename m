Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496506;
	b=pDtZ3TY3YaBBfe7hMjVq6HJh2vhNrl1JjKWufFIVB/g7D3hx4TT+45SGtpFESzgwb2ks
	 yo2n36gPnFz4OrE6zap4jg+3TY1KoI71XRQZoDOQ+fWA9TvP/wymlZyXkdG/mVtlVn38U
	 5zCWw6iTJEw5Bg12RsbDCuwNlnwOFQuSA+FB6Jf5Pt+uAoLyQBKKYF2M+lmgbCni6zEo+
	 WWc0eT4qLfntrEo1FJN85uHFT+6/WI3hgD++FKgfCtGbuL+MaPzNTZDgztvTRqhKBQrzW
	 10H4RPa7ekUvGcb+dJWFdZZrb1mJp+gn2zLP/X7VJX+4764uPy755h3WR6o0GF4zi6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496506;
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
	bh=hEuoLZNOeG5KT+ihSv7hz+6/qTagfhvCQXgkkSM6HeY=;
	b=nuFCOOpAwyvv8FVtXiwSTRgRhDEttQlQsjECIvMT5xJ5v0RbA2no6k/7TLh2JwoNMYx8
	 I0dhn58v7HwcyLn7Lv1pxV7K/AxmbkRiUmZ3Fw4kj+ljq0dm0fTvZ1XEcy79n5aPNyyu/
	 zqJWgDCecL1FvQdeSQ9hSA6p3+GnI4t8sG1rtaaRaMNyVM+8n8mXVd+gjCUO9Hf+bFg+/
	 gys39SIEkQkze/4diTsfHn3zF/24nhKmT5V3/6cRPlAkGw8/AFK5iqSPkJwgzbDQVDBqx
	 eNP92doR9o/MwXjxjnDfTfjAiUpWB5QaeqlSn2YUL2k0PEWNPsrDpCqCwW5qgZof5gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=k+VV9EQ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.70
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012070.outbound.protection.outlook.com [40.107.209.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C490606A6AA;
	Thu, 17 Dec 2026 08:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C490606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=k+VV9EQ+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iqsgBWGWAcz481qqE3m0ZP9Y9A7xebvgGdTREJsH8/GuN/pb180AOCBgUQg/aKgolBIbhSDScoMCOp1QOQF/BZqQVM5TPLf8dMyEJC6K2ZbwzyvN0fDkfS2cpGpjoslEPC2JuDw8z57lxslwODC41+S0mwiK4FH6tqLD5AM1rvDCGCr9pqBOb1KqhZOF2UTIPmiEHOJIR789eBqWDnltI8aEnVDmQ0flmWriLAAewasR+CZ9OBiLTy6ClkliDqWQC4XnaR4CgK1NHJWKO0g1XlvUFnUdmr9nAgqzujguGzd7NJfPv1+fXkO5s6u2X/JzbRFeXManftyOfVEnj4AGHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hEuoLZNOeG5KT+ihSv7hz+6/qTagfhvCQXgkkSM6HeY=;
 b=e9xBY830q5t8ZLGSxpoJrIrXXFuEVUoHy4yqRZeuUnPeatOym1tjxYJosI+cqL/pUCxz4sdWH/QYemU5x112Dxe+P7PdNIurhm3cgK4mFiD7ufyMuPu6OLuTyAd/vJWvhysp96wTKxtDm3u8F1GiG0zKfyS1TkGW2ZDe+Y0VwpCe0qqxrjR+d4elQzfwgnW3JVd14QmhZPolrUtdqeAegS0UA0520qXYc3xUDmYvBe04SX3p2PZB55PgLSGnttVMh3KUaHwfRLHcHmbf31W0OSpoOjTL7vjNmEEu9sMTnh5UoG5k7I68hmKDcpcuRARjCDEvma+ZAHIHJKvXbOAnGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hEuoLZNOeG5KT+ihSv7hz+6/qTagfhvCQXgkkSM6HeY=;
 b=k+VV9EQ+f33Dcp/O/tvsi48WePGBtVb16/dzGNFuZPnPT3ubJ5p+/G1pKZ+qzIoCnrKNnXY4JkWUgyfb1A3Fg43aJ7y1bQHPJKYdIF8tvc7Tn1bSw2MwoSiQr/XVvAObYArnP0OkVsO3tAqMI49c91J0bbcBnij5FzNFdFOciSinHrOAAOCReqELFgoHvCbA0uDON884+leFQpltloqUJ/Sq8jbVY1qBBJrRxo2hIcRy3sfTFVvt8r9EF9oLKXfdrTwv5xRLlaGGFBLUPINe3K5HiB4FciemO/OOfAAGYBycsXk+RYoLYcJFP4MksK1h/ajUR40dbYlLUWLjxaug2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:50 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:50 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:31 +0900
Subject: [PATCH v4 05/18] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-5-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0094.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37a::13) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c9cf14a-4d55-4375-3d9c-08df5c189d86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|6133799003|261022113327099003|261022075727099003|261026121527099003|3023799007|261021121427099003|261021123027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QliwHauRcO2VVRUy3T6qy1dmSRWrFtGBUIZFmcax0u+7foCcWqP62FFrlDTARl6Mz2E8RVcYYybAb6NzYivdu7BzaZElkR0kAYqLVhy4y3eNicceYzY76KmMgstPG2jQUZc2GGlebIJsEH4b3+ob7eqPbFI9Og97Z9CC8MdC9+WcML59gBMVAGf+pWogkyy5Drw5JdglvQZUV3TDVDDPmh+tElaobxfZIdxvU9SwK4cR7AKIhJR+95iRxwS+V3ZXTlXAsgcRLnAW64H6XVetPUNVTSNJCRgqiegbzi1WwyTmyb3xaG012Ziv+KldaQXEDjyhs6kWTR2wX0I8bBW62qOX+b82Fy3otrg+uyWtBrkK4MU5DuTfna9UYf44JsdHtKLTHP2w37mk/qB4aDcdxCBtCf34/yR0QjfMRv5k9m9M87LylJ4/nKzNRaeCZUpNyskdU7wYdtiqBwjfsU0cRO/4DGvdh+a3ml2X60du1YKvHq3kFaNa8H2oox7EBk+nljGw7yLOqELjIWyS2rdcyhL79L+997VpRhMzIF1odelSLB6zz2HXLX5v9C6oS+VR4Td9Bi65vHdK54ls51xDfYoM8FJ/sjBTt5Ux59fZWB7TfHtKsosre6xPu8iV1iMWGliHwU1lCR/nVOsZfdhs4++ee5Jy3Lq69XeF3STRCJihXz2seRe2pLmjoxQPtBii9x9tYFGxt+QTzjfxdTcu5w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(6133799003)(261022113327099003)(261022075727099003)(261026121527099003)(3023799007)(261021121427099003)(261021123027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WXRyQVF0clRzbXVpTVBBU0s4RWdnS0dxQ3NxOTJoQVpwM1VrbnFLN09TNFNw?=
 =?utf-8?B?MWVyRzVBcEI4R253Zi9WekYzaGJGNWJ4VmVtOG15RTV1T0Y1OFVwZUVSdzlU?=
 =?utf-8?B?aklEVDk4ZTlIVXNxZWxzdGV1dGtObWlocC9hbGM4a2trQ1ZvODJRVmQvTm5v?=
 =?utf-8?B?a2lQbVRQYTFOdjBmUU9UMkhRZzR1WTNRdmFCd0t3YWdUWVV3c2tNd1pVSDRw?=
 =?utf-8?B?SVY0ckpwWk53S3lMbURvS0FNWm5kelpZQ082cmNIUkJBczdKdXJoT3V6TUhX?=
 =?utf-8?B?b1Z2RVAvVC9DeGNUR1ZnR05GSWhoKzdFZjRoWVRFUGdJcVdIQnpqWFZmNko1?=
 =?utf-8?B?Sk5lVDZTMG1oMkR1Qi9UeERjVlU0cWtKKzJSK0xuMzVkaXRjdmhPT05ZN2E2?=
 =?utf-8?B?a0NwWmVIS0prMmt1VGxNU0dJeVB0ck55RUxaUnA3ZnI4SWhML0VpdEtPSjVW?=
 =?utf-8?B?aEJ4YjZZMU5NTm9kcGlVVVVnWUxwYTgwSTBZaDJVQUsrTm5VNVgrdXQ1aGdM?=
 =?utf-8?B?eVA5SWdxVmRxNkFxbFdCQkszMURVcWw5eW9oZytoN25DSnF0S1ZtUlFPRFRx?=
 =?utf-8?B?WFgwd2hnTEVHNmI2N296SEZuWkZZV3NjR0k0NFRsenlTME5sMnU1SUJUQXpZ?=
 =?utf-8?B?VmRqWWNkaVUxYzd6R3pCSVlLb0ZpVmZTTkZid3B6TlBHSzRoVVc4RVY5N0pp?=
 =?utf-8?B?QWlsU01XeEs5Q2VqZmhyTnU3TlBlRnN3eWFmcURXUXZhMllYK1pObWcyNUtM?=
 =?utf-8?B?MjEwd2RjRkRVdGl4NTl4NG8xZ1lBZitUQUNmbzVPS2VtSjRHM3RzTUthMGdK?=
 =?utf-8?B?Z3NqbzR3MHR1VEtPbTkrY2NqVEtHMWhiZEswaWpGZzB1dkcxYnJDckZMZWp4?=
 =?utf-8?B?SC9WRXFFTWtmdS9xblBVWFF0MDM2VmVrTThmdXlWRi9CVzdzQmdVdk5qaCt0?=
 =?utf-8?B?cSs4bHpjVng4SU9FWnYyTGNoVzRXWlhJMEx2REJkUXpDN1RHTlExL3BpcE5C?=
 =?utf-8?B?ejBlUGJLS3Fub0hWRUpNVFI5aXV6UDllZjAxRUt6OFdZTXF6UUorbTF5RkpQ?=
 =?utf-8?B?SVpBdHpQdTRneXNGbzVxTWVLdjM0TFlmZ1UzNVNRLzcxYnY3ODJJaWc5Rk9X?=
 =?utf-8?B?Q2U2THp4bWxlL3pJZ1IzSnJWUHVLdnErSEEzZ0dBVG4vcnpoTktaTU9RVlVz?=
 =?utf-8?B?RUJJSVVGcklMUTJoK0lnOHo5QUxRSGppZklKZXZZMGNmOG1telRpNml6U0ls?=
 =?utf-8?B?Y0JHQ2h5Vm9kL2VtWDhXcFZpMkVWRE1YM29qK1BPSWVrcFI4SlYzTGNvN2VS?=
 =?utf-8?B?VVR2YWk0TjZOLzQ0Vjgwa2loeUNid1BBL2ZnU2Z3ZVVZV0thZWlDZFJsVGta?=
 =?utf-8?B?ZmxNdlBoUWJNTjRDQisyTWxXTXNhZHRVNG9UQlM0MGhNNlpCMjd5ZHNLam9s?=
 =?utf-8?B?Uk1OZmcxcnBmOHQyTFlLRmxQNWx4R3NEMU9UTldIN0tEcTNIL1ptQnZvdXhK?=
 =?utf-8?B?Wld4T2lxcW5VcFIzTjhieGkyQmFuTmN1SGYwcUhac05CMElqaVhEU3lmTzl1?=
 =?utf-8?B?aWF6dktFYlRMMVl0dnExbU9sc0l3L1ZKVXRBeUd2VGZ5c1lSTEFCMnZYZXFY?=
 =?utf-8?B?R0RReS9QKzNTRVlTY1hBNEJhWEIvVHJpbGJNTU43OFJRRVQ5R3d5RkZJTURT?=
 =?utf-8?B?N29vbzg5bytpZmYxNWxlc1ZHUmcxa1Rvc21IZFE5L0R2TFFXQVV5VGNqZVlF?=
 =?utf-8?B?N2laSW1adWwrU1RCNEh5LzhHQU5xY0lYSHBZZEhIVE8vSXBPbCtjbFVVUEdX?=
 =?utf-8?B?SXljU2g3OUF4YjRwQ0dXaUJxUDBvd3VZQk5jOUlpanhtbTZRb0h0cGxDQ0Jl?=
 =?utf-8?B?YUlQQUxEN1NaYkFnNkNYeUo2cXVrM3dTM0F2MC9iTThkZzZVVmNJT0NBWmdR?=
 =?utf-8?B?TU0wYUhEemxpUjkvc2h1YlpZSEozekQ3aFdaMjlKMC9COWxEYmJZNlpLYnFP?=
 =?utf-8?B?L3NWdXVOTmRkdzFwQVJBTlBCMzdPdy94MUR2bktMY09TMTZQWjJPTUNHUEVV?=
 =?utf-8?B?bUptT1dRVTN2cHpNVDBsWmIrNHowd3dpZXVTNVlnbU54TXJzVDVQRkVHV0cw?=
 =?utf-8?B?WHcwcVhBK0pZWTREQkVZeXR0QVdSMzdXcklESnhBSUdvU29OR0RVOGVuaXFm?=
 =?utf-8?B?Tnlwb041dW95Z3F4YWRVN0tFUWdPdEdQcE84Sm1RMDdMS2Y0K2JlRmJvU2E5?=
 =?utf-8?B?R0hBdXlOczY4dzlHemNxUGZKN3UxQ0ZuVi91MjhPSU1nOGpFV0hDZW5YMVdp?=
 =?utf-8?B?V0psNXFkbXMxZElvRjFDYXVJWVFWTzFEdVFRbmkrdWg3VDhiSExob0svL21J?=
 =?utf-8?Q?QMtK8+u7KytQ+NOapWgptOy9ooAp3dBLlQBkGtmKobFRu?=
X-MS-Exchange-AntiSpam-MessageData-1: KnDj9hDbHtVHDw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c9cf14a-4d55-4375-3d9c-08df5c189d86
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:50.4025
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0dm1YcLN3XT/u/tOXVsewMWeBdceeAomqoX1Xb6SYijaZZq9FUyoJF7HijPXASEx7XdvfdSDAkBJcZ5ypQ83Xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8234

From: Zhi Wang <zhiw@nvidia.com>

GSP firmware requires the VF BAR layout to route interrupts and doorbell
events to individual virtual functions.

When vGPU mode is enabled, read the VF topology from the typed PCI
SR-IOV extended capability and populate the existing NVKV VF information
schema in GSP_INIT.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
[acourbot: avoid double-match of `VgpuState`.]
[acourbot: use `bitfield!` for `VfInfo::flags`.]
[acourbot: document more returned errors.]
[acourbot: also add `RMSetSriovMode` regkey here.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  5 ++-
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 59 ++++++++++++++++++++++++++++---
 2 files changed, 59 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 9e8f40911472..884bccc33759 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -37,6 +37,7 @@
         },
     },
     sbuffer::SBufferIter,
+    vgpu::VgpuState, //
 };
 
 /// The `GSP_INIT` command, used to pass system information and registry keys to GSP-RM.
@@ -59,9 +60,11 @@ pub(crate) fn new(
         pdev: &pci::Device<device::Bound>,
         chipset: Chipset,
         sys_timer_offset_ns: u64,
+        vgpu_state: VgpuState,
     ) -> Result<Self> {
         let mut encoder = Encoder::new();
-        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(&mut encoder)?;
+        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns, vgpu_state)?
+            .encode(&mut encoder)?;
 
         Ok(Self {
             payload: encoder.finish(),
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 2cec1ccc5a7e..1f89cee48747 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -1,7 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use core::ops::Range;
+use core::{
+    num::NonZero,
+    ops::Range, //
+};
 
 use kernel::{
     alloc::ArrayVec,
@@ -383,12 +386,24 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+bitfield! {
+    /// SR-IOV virtual function BAR capability flags.
+    struct VfFlags(u64) {
+        /// VF BAR0 uses 64-bit addressing.
+        0:0 bar0_is_64bit => bool;
+        /// VF BAR1 uses 64-bit addressing.
+        1:1 bar1_is_64bit => bool;
+        /// VF BAR2 uses 64-bit addressing.
+        2:2 bar2_is_64bit => bool;
+    }
+}
+
 nvkv_encode! {
     /// SR-IOV virtual function information.
     struct VfInfo {
         total_vfs: Key<u32, 0x0080>,
         first_vf_offset: Key<u32, 0x0081>,
-        flags: Key<u64, 0x1003>,
+        flags: Key<VfFlags, 0x1003, u64>,
         first_bar0_address: Key<u64, 0x1050>,
         first_bar1_address: Key<u64, 0x1051>,
         first_bar2_address: Key<u64, 0x1052>,
@@ -485,23 +500,59 @@ impl GspInitRequest {
     /// Host OS type value identifying Unix/Linux systems.
     const HOST_OS_TYPE_UNIX: u32 = 1;
 
+    fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> Result<VfInfo> {
+        let sriov = dev
+            .config_space_extended()?
+            .find_ext_capability::<pci::ExtSriovRegs>()?
+            .ok_or(ENODEV)?;
+
+        let mut vf_bars = sriov.vf_bars()?;
+        let bar0 = vf_bars.next().ok_or(EINVAL)?;
+        let bar1 = vf_bars.next().ok_or(EINVAL)?;
+        let bar2 = vf_bars.next().ok_or(EINVAL)?;
+        let flags = VfFlags::zeroed()
+            .with_bar0_is_64bit(bar0.is_64bit)
+            .with_bar1_is_64bit(bar1.is_64bit)
+            .with_bar2_is_64bit(bar2.is_64bit);
+
+        Ok(VfInfo {
+            total_vfs: u32::from(total_vfs.get()).into(),
+            first_vf_offset: u32::from(sriov.first_vf_offset()).into(),
+            flags: flags.into(),
+            first_bar0_address: bar0.address.into(),
+            first_bar1_address: bar1.address.into(),
+            first_bar2_address: bar2.address.into(),
+        })
+    }
+
     /// Creates the request for `dev`.
     ///
-    /// The registry keys are [`REGISTRY_ENTRIES`].
+    /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` if vGPU is enabled.
     ///
     /// # Errors
     ///
     /// - `ENOMEM` if the registry list cannot be allocated.
+    /// - `ENODEV` if vGPU is enabled and the PCI SR-IOV capability is missing.
     /// - `EINVAL` if a PCI BAR resource cannot be queried.
+    /// - `EINVAL` if vGPU is enabled and the extended configuration space, SR-IOV capability, or
+    ///   VF BAR layout is invalid.
     pub(crate) fn new(
         dev: &pci::Device<device::Bound>,
         chipset: Chipset,
         sys_timer_offset_ns: u64,
+        vgpu_state: VgpuState,
     ) -> Result<Self> {
         let mut regkeys = KVVec::new();
         for entry in REGISTRY_ENTRIES {
             regkeys.push(entry, GFP_KERNEL)?;
         }
+        let vf_info = match vgpu_state {
+            VgpuState::Enabled { total_vfs } => {
+                regkeys.push(RegKey::new(c"RMSetSriovMode", 1), GFP_KERNEL)?;
+                Some(Self::build_vf_info(dev, total_vfs)?)
+            }
+            VgpuState::Disabled => None,
+        };
 
         let (pci_mirror_base, pci_mirror_size) = chipset
             .pci_config_mirror_range()
@@ -530,7 +581,7 @@ pub(crate) fn new(
             max_user_va: ((1u64 << 47) - 4096).into(),
             sys_timer_offset_ns: sys_timer_offset_ns.into(),
             regkeys,
-            vf_info: None,
+            vf_info,
         })
     }
 }

-- 
2.56.1

