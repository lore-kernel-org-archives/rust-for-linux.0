Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836427;
	b=H7cJYgkIcGKSc2bwQfFpDhaFfqcB1sYyE5ufyIKblCImoPXVJO/lOudaV5VFFD/SMB/b
	 nqxIdpZ672fZlWrYGcDOWeKONCoKF4Ohthv9Or+NcHovwIe0ocHcY/kf6YqYt1AMOq6LH
	 5r5Q0XLSzCQxuOvzF2+lA4PzO5lrK3aXov9J14yehrzgNB8nI/Lb/16ffObfCbadhxtrM
	 5XKob1iBHNzvYgnFUWxPsy7j62OhLiYJaFtXCuLi/2JXyCSfhG9NPDSuoWhZrmddZRFGG
	 JrK2HeyaS2k4ydNPpLsSpbK1YnIOn023KIKS2uN4TNCE4jwXOutwYp6ZJrBQG1ocf/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836427;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=R7Tp41NOVw8fWNIwJu2FEBce9LRyEckA/xoeUXjKh+s=;
	b=kcmvtCwHWAOUotfwZJs4D1rHpmit/Iygm6ieIz0EIUDtIBJ2mmbymz36YOGHZH5mQTT3
	 MYqL6zyyoylawVvrEJgttfA7XHHnDGhbcOSPHYTPZ1CYtR4R3iPrVXZTkNJNHLMw58XAT
	 TMIgeiwio9Pj6wTwoUYXuYCcER6cEIk1+vW7utXt+UDoOPUfmWU4caUsWnZ6DPhR3FrAc
	 p89oGgqwfd1GRRifvngBoEG2HhaAUPJhdyLIVUXUS0my4xcBTk1iPYf2BAaMPZj1FBmDi
	 aYJ/TuMcneWCyjbkuzjidPHoy3dDH1LJzbeYKbzOnXkZ3AsEcQ+BQ/RzWMpSJEbt4Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=wMEASw04;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.84
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021084.outbound.protection.outlook.com [52.101.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9CE606A32D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 17:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=wMEASw04
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BhrAmJBzyG7P2g4y5FwrW/nzkh8Q9NxrGwacenCGSLGhQdyPHI9Uum6IuMsHUoa0f/en22+UPRu+eehn/8Cgc0z6QnOOYEm6BKPlAUVWJCgD4sYTLQn3OKXy5pfn/futkD3bjsVhBJk59DY3N9PJpEGlmP6L87r0R8Gh3WhTDbWw5qrBeoZtOD3mCNLTGiVtZYS4kyooel67FPBeqhFWJfq0N7DA9TIkTyE5MhWZXaqiTbSrVPHLhW9prsr3rHxVNP6M2I327JVumwEmXkGo+Ls5ZEAahbqpGTR/ttIltoeO54WvvqqWrzM8RTHIe6gghyHqbVVM8PHCELjQ6H99FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R7Tp41NOVw8fWNIwJu2FEBce9LRyEckA/xoeUXjKh+s=;
 b=J89Ec6NarRlCuBUZzsfdUsR5pckiTTFUGKB3+qGOOfPzLaJDEGOo4B5/PZInIibpxjar/mR1n9tgY+9Y50xqgjS65Q2L5NHgacOSRfyDK3swAsP2D65bAKHzl1wdi+in4peBCA2tOdZdEwNpo6guIcLqm33hbufFf+kjpoRFkfvnZIXrK7D7jW+ldKk3X872YBGSkB3lr5SHnaPbepnau9DExBl1BneanaAj816jcWOJGQDleayC93j4L7wI31qG/C/LwObxLyLe0/5Q2fET33VuJEqQnNEsigWVtxUKe6gtHnzcpGEqHsEv3K/d9/Min2qG6rtzKjR9TG0bCsTbWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R7Tp41NOVw8fWNIwJu2FEBce9LRyEckA/xoeUXjKh+s=;
 b=wMEASw04ACUP1jFu/Bx07CASH8WFsUOceLfrucGHfjGDGkBKV9aTegk7n+M0WuU6pif7ppn54nKOJB8nw6VSnrJ/N+NAjBYJsytHsCnh+jMNXLLWNOcNPSNvlo9cc6FOd5bWYhkHbb7BcbZPhS63fnQGewaWZrkG8AJjemKRrbY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB7557.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1d9::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 17:13:42 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 17:13:40 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 17:13:39 +0000
Message-Id: <DNGDCNNDMZ3A.20SDCS5R4K52J@garyguo.net>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, <tomo@flapping.org>,
 <a.hindborg@kernel.org>, <acourbot@nvidia.com>, <aliceryhl@google.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <fujita.tomonori@gmail.com>,
 <jpoimboe@kernel.org>, <lossin@kernel.org>,
 <rust-for-linux@vger.kernel.org>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in
 prohibited intrinsics
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "Gary Guo"
 <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261104231007.1240323-1-tomo@flapping.org>
 <20261209111957.15731-1-ojeda@kernel.org>
 <DNG9OMCFOBKC.1FQKCM18H2WTF@garyguo.net>
 <CANiq72=2VXwTC0SvkLP+fifBS5BgBU3TrVguLfw9EeMWqLJcSA@mail.gmail.com>
In-Reply-To: <CANiq72=2VXwTC0SvkLP+fifBS5BgBU3TrVguLfw9EeMWqLJcSA@mail.gmail.com>
X-ClientProxiedBy: LO4P123CA0272.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:195::7) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB7557:EE_
X-MS-Office365-Filtering-Correlation-Id: 6285525f-01fe-4b90-9e73-08df5617c536
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|1800799024|23010399003|376014|10070799003|22082099003|261026140227099003|261022105027099003|261022113327099003|10067099003|261021121427099003|261022115727099003|261021123027099003|261021135927099003|261102130727099003|261102123227099003|261021130227099003|261022075727099003|261026130827099003|261026121527099003|261028144727099003|18002099003|4143699003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Wv5dGLYx5KzRyzMenEVHtUz5MhojgOeYE81uhoWIxGXw3ydPm1Ar9laBk6M3553XfuDxHOdatuc4qdm/YwWGEz34DbaVNh4Ie+XO3pyqaGIOQDkuXEq0KTxgD60FIRhWeUraLLfqWmdRBuv2TQ1G6+jVyYmuulBECsRmufZwuZyh+rtSlCp8SkhL+RCMV/98tx8zihmRXlidSqdeoFlGFV1J5TWb6Dk3LotISPOL1Ha6B/34n5Yedr3DHclc+eEnC9I8xb2+qjn/zHYoURmpFh36kUw7Vb3Bi8QcinV8KWAjAqmF1WjqE4Amh4o/0zZnMTDZ4STGsxF07WiG4bsxEAIe08/C5/64ou8s1jl01fdPhreriWrEKqLQPt2xi9gnPhq6XHNRNoaiarLvK/UH7RWYClAiamhRgFeezHeEa9AIGEtsOk09mWnV+f5iH3gDJVXpxgu0x7wfv7BwAaDJv4WLTh7pcEfsheCFWXn9RdIee8RMLLvjAacJe2kjWXK1aEDSTUcuRMabVZ+ggqC56QpLIwaDrw6mNjGhB8ZeEgixwxiaxAdMglxpkbFORYg29lZlU1QlYYtF7VDm0hnt0J9sC6XhbN62Z0TRvLul62A1JIbqN/6da/Zh4xDOiHmKzJ51bgJRoCjMeczLkWJQ0ulSPgU4XRpNBY9njmMwkZM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(376014)(10070799003)(22082099003)(261026140227099003)(261022105027099003)(261022113327099003)(10067099003)(261021121427099003)(261022115727099003)(261021123027099003)(261021135927099003)(261102130727099003)(261102123227099003)(261021130227099003)(261022075727099003)(261026130827099003)(261026121527099003)(261028144727099003)(18002099003)(4143699003)(56012099006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?di9mUFYwUWFqcWJqRkF1OEFrSGV1dzNsMGtodUdIWmxBZ2djYzFndWFnajJP?=
 =?utf-8?B?MjZGeEZCQnEwQWdrQlg4V0dLeFpqQ2FqaFBTMjVJeTNXOVh5aEY5a3dMcjlt?=
 =?utf-8?B?MnVSWTFPSllhclU1bll1M0hEZStDSWYrekJ4bnFIcjEwbUZwbUlHV253Y3NF?=
 =?utf-8?B?T2NDV2ZFWFl5RC93R0pwTXRDSlVBY2Ywb3IyQmRGbE0rMmk2aFJablhjOU5E?=
 =?utf-8?B?U3VwdXBqR3Z4QXpYWUU3MDUzWnBJeVMxSnkyV0NIdDBmbGhhRXZyTXphUlNU?=
 =?utf-8?B?eE0zanVPTmxFRS9Ed25UaERxR1VHWGFsRjZMRVFzSXE5VTdyN0VGU2s1S1hS?=
 =?utf-8?B?SWRxaG1mMXlud09HcU1sN0RPcGF1WWMwWlBPbnExUXFlZDhoV3FKZngxN3R0?=
 =?utf-8?B?S2xXSU9MKzdvOElmZytvZjBHeVpmK0RzRU5qcFl2cmcyODNaSnNFZHVTNmFI?=
 =?utf-8?B?ZDNaLy9ESHAybjUyRXJSVDBhdVNPK3dNditTVTRpSzZsdXFLNTdkZmVIQ2Vl?=
 =?utf-8?B?bllRZzNUSVdxSnBDZWFuaHRndXk5Vnl3QzlTSkdlTEdmSnhpc002YmZlSnNy?=
 =?utf-8?B?VlczWFNYaUhJNmdTZFhhdGJ6eUk4T0VNbUdiZUNFR2U3N0tVVnNpcUF4Nm4v?=
 =?utf-8?B?cjFmOS9xSk9kbWNDSUtSQTc0RTQ0RkRjY3lMdXZzU0NvTTRlbEEvUEVpLzVV?=
 =?utf-8?B?NkdQNkxVZ3JNaFE3NnVvWkQ0bzA1Z21zcWhJTlJMTUlSU1FkQXJqbHc0SCt6?=
 =?utf-8?B?Uk9mNDE5RG56Z1BjeTNQeUVVYU1GWEVQNm1vTDNPalZZREJOeUltelZxSThK?=
 =?utf-8?B?WVFkUURoY3FxL2RWZGpLdUFvVFFFVGx0UzBKS0I2c3lXcEQ5ejNmU0NPTjR5?=
 =?utf-8?B?UTF4Umc3R1dyVzVwb2lpODRpeFNFcVlpTFd5YlJsNHcxSzcrR3FPaVM5RG9l?=
 =?utf-8?B?ak5SdWg4TExoTkhYRk9uN2JrSVg2U29ROHF5VCtCckZhaksySnBoNWtQVC9x?=
 =?utf-8?B?QlVOWmpqdE1teHZEbkdTZi9hb0lhNk14ZmV4UDI0SDczNjdhSG4rNStqTWNW?=
 =?utf-8?B?VHc5MnNncEdwVVEwQVoxdGY5a0RqT2ZQaEtNM1RVTHdYSGF5cFN0aWcrOWZ6?=
 =?utf-8?B?Y24wcEpzbVppb1FlYlgxNHRrWVRSMUdWT2NOUWRwYTdBN0FEVE51emV4amkw?=
 =?utf-8?B?OG15WEdXTTNUVzlzQ2djek9CNm4xc2ZKdzhMY0Vsd2dyNVpIUHEwRmhLODlz?=
 =?utf-8?B?WUp6ZmpGK2hSSlFpWVY3c2lJR084SlZwQXdRZWZWTnZNYUxsRXVzb1hQOUM4?=
 =?utf-8?B?cFJaUUx2UHg3OUZVb2E5MzZuMkF3Q1pmby9zcURMSjBua1lpOVlSS2NFVENY?=
 =?utf-8?B?NHBwYmdLWFFHLzVpMzcvNU0vRGhXWmRRUVI5WVNOK3RBbitiTnBINmh5cmNz?=
 =?utf-8?B?d2lqeTVYR3Yyeitoc1dtUzRoQXB2U1ZGR0FYM2taSk5QRVJqQ0x3VUk1emFt?=
 =?utf-8?B?VG1vdDRNN3NnaDU4bGM4WUI1SlhWN2pURnF3TWlPbFFsNnV6YnJkQVk1eWgr?=
 =?utf-8?B?bzlZOWNkdlVEb2R1QWcvM09TNTJ3Z0VZNzl4Q3B1ajJPSGFLNzgra1NKNUhj?=
 =?utf-8?B?NWo0UFdCZGgyRUY2WEVQSXNMSFc5T3hLR0lsSTEwd2tkUDdZUTRqTmU3R3VY?=
 =?utf-8?B?TnhVNklaOEFmTkpscDZHRWIxemVkYW41QitpQzViTFZ3YmpZRTBTcXlxcWhv?=
 =?utf-8?B?RXBwY3RXZzFiaDdyaDZIeUNaa25mYyt6U1NUMmowbm90bTBNeS9HaTRQZlBp?=
 =?utf-8?B?ZDYzL0pnMnFiMTZlQlQrSnBVcVlyaHovbDZTbWx5Z09hMTd0RzhkTklDdkdG?=
 =?utf-8?B?U1hvdkROVXFESFl4L1E0Qm02WkV0djNxcUVDVDNBNXNOS25EbVErb1NqbVFu?=
 =?utf-8?B?d3dKczRFRVJSWURFQ3pBZTNSZDNGVlRmMXdhbkZrTUYxYXo5Ti83WmJnMEpX?=
 =?utf-8?B?NWlnTDhtaDIrQ2lHVlJUdHd1dzNWcEgwWStXS283TzVwZ1MxWEtZblBpcWRo?=
 =?utf-8?B?ZEpFZzRaeUpmc256SW5SNG5WbFhhRURWL0c0SHBhak14Q3F1U0lYVFljc3Zp?=
 =?utf-8?B?YXRZUkI0TFpYK0RweEJRdTl6Q2FHeHNkN0lPd1B4a21kT1BKdjBQdUErZkc1?=
 =?utf-8?B?dFM0NlA4c2JVR2tubUxaSmowNE10bEc5cEFJbElmTUxGdHJrZnpUK1FOd3Yx?=
 =?utf-8?B?ZktQeEVsT0lBWHN5Slgvd0VFRW9HdWFmRUJoMW5Nd3Bmdi9tUGNYZEV5ZTJ4?=
 =?utf-8?B?SmZveng0dVk3UVFkd3FyTGhnVlBFQTBZZlljQko1Tjd5SDYvSVEydz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 6285525f-01fe-4b90-9e73-08df5617c536
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:13:40.4097
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q8Pmczd/NMP55KMWrommVYyc+YHsVVf9usGfqeBOZ5p7CTBnY25E5+HzuQ704puG9k/M271MkSUzyZ+0h3Db1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB7557

On Wed Dec 9, 2026 at 5:00 PM GMT, Miguel Ojeda wrote:
> On Wed, Dec 9, 2026 at 3:21=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>>
>> Do we need to actually do this? I think we can leave this crate out from
>> documenation.
>
> Hmm... It isn't strictly needed because most people may not care about
> it. On the other hand, I would expect every crate to be there, even if
> it may not export anything (and we get the checking for those docs).
>
> But if we don't render this one, should we render `compiler_builtins`?
>

I don't think we should. As the doc is for APIs and not implementation deta=
ils.

I wanted to get rid of pin-init-internal too, although it's trickier than I
expected due to how rustdoc resolves re-exports. For `compiler_builtins` an=
d
`core_intrinsics` they're not referenced by anything so I think we can easi=
ly
get rid of them.

Best,
Gary

