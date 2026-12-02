Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796218773;
	b=BXXqebjMVl2q5j1GNqaPF+X+lEsGTBiXayQZQIu1mCbmbwdJ75gsyM3QqaMBks9oyQEg
	 Huk2dBerUgoTar5G+Z6Y9eJj2/jpa3XnENo7vzIQatcg6gOPl8dRCoeKoEBgu+sg0nzWQ
	 PfItyqRXCGJxodRbITg4yh+f+FUWMUNb0wTqJmQHiAzQI197F2DaiGWm7sikkOTsjWA3P
	 mu66hDVqaAoLtSLWa1qv5DP04wrvo3bgDjYzt07VWJ/RLzRbktWq/hVUGY/mUTPxe2QRa
	 tGG1RtESG3TbuKLhV0b0GcsahivSt8r3HJMX7V911ZXCUUhjDxSwA0wBtyzsJTIv6og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218773;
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
	bh=ng67+HjEjhI9dQ+/2NsHuHDuO9R/WcRm9LjgkFK/gsw=;
	b=Q/3xCsth+EWG58NSjo468STYFFtMamhcdSA+RxPz8Hcvprz/pjngv5C+j0OP7vz7CSh1
	 e3lNn0BGQ6aCYA7xrCKkkX4mEgU8ZXbWJnW4Bg+WJa78+5ml4DDB/o4yCoa0DBCCM7x+W
	 ocGrd6pGMRWRJStNbEXAgvJYacizy0n/VF5W973oKcNHlKJM88joq16JTo7h0jxER/qLe
	 2XPW3SzmIP8hQtBlcFDVkB31KcZOFwArcEYTl1iHFAQRftKFcz2gVNXzHDOLLi4udo+Pw
	 u+eDX1NWhVtNlhFb06pKzSrxi8MeKUk2tdbrEHkbMXbTIiisYQgvWvBMIj10lgjFw8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b="aA3/eled";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.132
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022132.outbound.protection.outlook.com [52.101.96.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10973606A31A;
	Wed,  2 Dec 2026 13:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10973606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=aA3/eled
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xmAgyIEScGaUdS1w07URC73YO/RrA4VaS7YDfCdutgN6w2AsylHE9usZXgc4XzTPPe8MMgk7AEOdIsZ6LnVNnsmPpVq5cD24q8bzKTGCofdInrCZbfvkDO3VeC8giaAC8O7XomYcI6pj+pN6a9/nkcXBfcR39IIIxLp4mzt1JGZVIbEsJ0NKYsDG8HGAawtqww8oOnA8KZvbeOu2r6N9JjB1wPUnH0zFHmtF78IsQDQ2LO6uV9n+bb5gc/T8nvI8yOUWourv+Hy+CT9Jc5jRc/hhJRamMMDSpwnlDCCtQf+DaSaZbgujyMeB22TI0oOdyRZ+76Au0iDs3aVqAwmowQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ng67+HjEjhI9dQ+/2NsHuHDuO9R/WcRm9LjgkFK/gsw=;
 b=VO374XquBUCfSr2RMZaThW/+lVvNCronigSOx/2nOYMWZKjpWxwHnePCx987SYsSCH0LlZfnEBhVT1MZ1x+AO/vfq82d65SF3Pw+27MWJYUMw4UV2NVZk3cowjlCg7QW00l/4oiD8Jw3pTMKrI0BgbMNP2aXm8GS0u/PmYa95AZg9j2sZaJMeOXJvsz2KGEyAc4rYsW5tJrM89TxYRn5f+aXHFdLS4hwW1BUXxN6UafyjAl6OqO2SET4HQJoWA+udz1MlLJKyi+bJgVFiLSk9Qh1AyZJOrinsoGm2o3iNhxVoWuLUGLVYAN5nkVB7dPbAC2pIffpi196UwuDbHZ6qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ng67+HjEjhI9dQ+/2NsHuHDuO9R/WcRm9LjgkFK/gsw=;
 b=aA3/eledsf2NRBxal7FlRpMdTL5z7tEwqi8clnRSBqlmNEsrpinW2zKARduP3YPnRRxn43Gy4hkcUcMwEcFGLaVEQcJpzTL1/W+hqXwF0RQ46opSg8FLmEHM+BvyD5Lgp0xBAp7urlRVddX36DolvrIfk2nycUpNsDXKG3SuGzE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB2479.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:12f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 13:39:28 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:39:28 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:39:27 +0000
Message-Id: <DNAAETZEGJ9W.1YF1X0MD57ITF@garyguo.net>
Cc: <a.hindborg@kernel.org>, <airlied@gmail.com>, <aliceryhl@google.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>,
 <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
 <rust-for-linux@vger.kernel.org>, <simona@ffwll.ch>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <work@onurozkan.dev>, <yury.norov@gmail.com>
Subject: Re: [PATCH] rust: bitfield: add conversions to Bounded of matching
 width
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Miguel Ojeda"
 <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261127-bitfield-conversions-v1-1-2f0b127c0857@nvidia.com>
 <20261201211840.12778-1-ojeda@kernel.org>
 <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
In-Reply-To: <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
X-ClientProxiedBy: LO4P265CA0169.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:312::6) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB2479:EE_
X-MS-Office365-Filtering-Correlation-Id: efa0c240-97b1-40e3-d049-08df5079afb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|10070799003|7416014|23010399003|261022105027099003|56012099006|10067099003|261026121527099003|261028144727099003|261026140227099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	jHhY9S4q6C3TKqJL54ebQextJtWC3S6rnwDmwnBxfI51r0oZ74wCeKZnwauNGFuseYdcyyXeO1hLxFYEnyEQnNG8JeJ00V26X8Fw3He7MLo1YqgLeb4woRBZtR7ayVQxVWKdJic+g4f4k/m0Ob3gAQKXV74xnBlReS3IKgLoHiFykK6XyeSw9JowYmDDrZqW+cUJ25J7Tr6N4R8vbR1w0fv6nPmDYEvrlXp1SK1c8FQmGxhbfAJFQTyBV4K+Qv1yByAk60D3KR2DECZ8sxgyAR+gO0KTrqDRjt9ISiXkXSlnpNT0F/W9RYf/gf2pXzp+4Xe4Il6be1g6Sm/+WCflf1Zgb/Pw5USTYOdCzKpZtBwE87+5wF4eiOzouMPtyTJ+u4BAlzjqrD6VhkkX0biCqdPE41O13Z6wWokA6m+Ty1X7xSWqpC/AJCiZja2Q09zo524JbCS6tKvHPoF8cOJQmFSolwj37sUCrQ3K0YjSKQS3HgBqEkFgTAVUPd7Fk0ycUmEARJHBZbk3lN3dhyktM79nyH/NgujpILDP3IMNHl4ZzX17T8AFEiA1GuUqdoVx+jDkyV09XIUTn95Us95Gl56g/sIl3tcXyfayi+25iEwY/sRsOCbccGY18bZOaF/IZi32eXljPBR3BbLd057dAsse/985OVnh9Gkk0y4GOqQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(10070799003)(7416014)(23010399003)(261022105027099003)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c3VHN3k1R21RS0RzZG5WejNkSnlzMDhEMk0wUzZoZEFwMkdUMjVTekpZWWJz?=
 =?utf-8?B?SDl1RklFSlBLbS9pZVZrL3FNOTJESEdxSGhRV25yVkZORGFZMkcrMStmbFhZ?=
 =?utf-8?B?a2hLQ0pwNUx6R2hmMWd2bTNWNUNiU0dWOUlwZ1ZrbVExTzBHWk8wR2JVTVhv?=
 =?utf-8?B?YVpqejM2UVNseXpjeDdCUEE4T2VubmhRK2F6TmQ5L2J0SmhUVVRyc1BoT0Jl?=
 =?utf-8?B?VEpsejdhSk1vc3N5OW1hQUtFK3RsQUFGYy9MYTgvMTRGVy9uL3F6N1pSNmpL?=
 =?utf-8?B?Y3p1eURFWmFWUUVkcTFubUtsUXlZZExZemUxemprRnMrM2hNTExHeXlCcTQv?=
 =?utf-8?B?M3A0dXI1K0lRNkZrbzF0eVp5RFRQdG5PSjBDUHlKNzJTVGtseStWUHI3SG0x?=
 =?utf-8?B?WmNSRTZZR0pXaEEzQWNpRE8vd0krYi9XK28vRUFGVzY2WUtrQ0dpakNPOHd0?=
 =?utf-8?B?bEsxUFRtYkVlL1V3LzdaRDNKZWNtSVVTMzJwZEdXNHQzRHpVV05EbGtJNUlU?=
 =?utf-8?B?eDZEbG5mNStPWHFaV3ZVY05mbUtPY2JETXdGL2Q1b2paVWRvcks1ZTRUYmJy?=
 =?utf-8?B?aUdjZURtbnFBZzJrSjlUNmFjOUt6VHVDelJYOUJmMWdYUXhzVkNpUCttWnFi?=
 =?utf-8?B?bnBBVGIzTmJkU0NOWC8rZTB4Qm4yVkVXWWFhNXAvOTlhc2VrTTdsd1dPQnp3?=
 =?utf-8?B?TUNmdGpkdXJGSnVFL1ZjNUdKZiszUGN2RSthbDBQaEZ1ZUFXbXptRFBuN0N0?=
 =?utf-8?B?K0dWMnBRNVBCUldISzlYWkxWNmU4WHQ4S3J3MFhmZjB2RU9qRUVJY2h3UkVF?=
 =?utf-8?B?Uy94VmQ5ZUZSQXdxazNvdGJITSttajdnZWhDbTRxcVp4UTd4ZjhlV05JWUxN?=
 =?utf-8?B?cDBUaEh0NjU4MjA1SFhHOGttSHYwRUdpazNEcE5oaUl5ZzNGMUpSV0hrb3pw?=
 =?utf-8?B?TytuWlRSU1NacTlWazRidW5BWkR1dmkrSVVpUnN0T3VDaDhxdENsMVBDS3h5?=
 =?utf-8?B?OE9wT3ZyM0NvcHNQWjRrOUJiZ1JpU2xmeFRJalEvYUJONSsyS1M3QXhNVWhR?=
 =?utf-8?B?SHRCYlhwb05mcE01WkJmTU92N1FRb1lVZmp1SHprTzN3ejNzZUJCTWdUZmNo?=
 =?utf-8?B?azdPOFVhZ3BjZmVNVjAxVVV3dzBtcysxZTVsN0RYRUxVOXIyUDA2emNpTVdX?=
 =?utf-8?B?QWNnQlZHa2oxVU52SHk0ZE1tWURqai9iWVlFVnNsc2xQTmhrMkQ0QXpFOUdj?=
 =?utf-8?B?VmJ1Z0N4dVUzajJ0UW14WmVJVHFkYjkxdjJlWWVaeXNzdTN3b1pFZjhucm1T?=
 =?utf-8?B?NlF6ZUIyb0s5YWJLdlQybGQ4bVdaVmQ2U0NRL1dWVDFRZXpkMVF4cjZNUkcw?=
 =?utf-8?B?WjdtYiszR2hhZEZiUlBURkJqVTV1NktkSUM4RG1jRVNxMG0rNjBsTjEzSzVY?=
 =?utf-8?B?VkZIVzZET2NHc3Nzbkh5dEZTeVZxN0JiZlRFUnF3eUkraG5rNmhXMXNmcFFx?=
 =?utf-8?B?dE9rYXV6dzlBdS9hekdIRGw2MThaT3VvdXhwWkRoVEFoUEwzeWZEOHZUS2Qy?=
 =?utf-8?B?WHVyMEhjVVB5TC9Qd1FnTERiYUpySS81d0ZYNnEra2l3YVA4ZWJaNFZsbmN6?=
 =?utf-8?B?UElIV1hVWUUxTzJTNjNYaktQUFhYb2tZUU1hUmlyc3IyU3dyL1JTWlQ3MDY3?=
 =?utf-8?B?K0xiazFTOEc1cHg2UWdZWlZVRWNHUWJnbjdnOWxCcWcvS292b2w0SUhNSkNQ?=
 =?utf-8?B?Wnh5ZEMxVlRlWVUzcUoyenlXQUU1Rm94ZitxVHFaYzUzSEtxZlJFWGpTQkxK?=
 =?utf-8?B?UTVZdk0yVlBQSDZBMXUxdXFPbllSMDNBMjNDTGhpSXFWMldnY1plMlhndVVZ?=
 =?utf-8?B?NUVlZExwQStzZEt2Y3I3UExZRHFscTh2TlpRWThBWFpBVVBic0VrUTlHOERS?=
 =?utf-8?B?Q3g1ZnQ2U1pzbTR3MUVHdllXMGEySkFFekZydWdoczFQaUw4MG41MVVyYmIw?=
 =?utf-8?B?NjZWbnBPeUFZVDJvUnZOZTFqcCt0cm1LRTloSGk0Q3JPZFVDQ3g2SVpRQVlu?=
 =?utf-8?B?WWRUc0dMNmljaFpqSHJHTytSUVlLUXIrbDI2NzI4ZU9HTEtobkw2UFl4YitK?=
 =?utf-8?B?QnhWRXhONkN6N25GU1BkWjZuN3NmbzljaFFydllIdTUxeklmbGZqQWpHcjl2?=
 =?utf-8?B?czJwWXlUVE1sRDlyYUZZTjRQc1A0K1lPcW9VcXcrWHE3SmVTcFhLMEJvOWNZ?=
 =?utf-8?B?dFkyNFJPekNQWnE1bXpCS0Q2UXZBL1laRGpySGZEVDV5RWhqSnF5NkdjczNC?=
 =?utf-8?B?d3RuUGVNNTQrRHFleHBXZmdqRENBd0t4d1MwM3kvdUgwbzVheTM1UT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: efa0c240-97b1-40e3-d049-08df5079afb4
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:39:28.0183
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nwArP/JeNDy+JLzhWTjlVBGLlOOIljIDjMjmswPB/aQvZCJrVVvHhiIrMQEmIuGy6tygNu97MWMqRef+54Udjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB2479

On Wed Dec 2, 2026 at 12:21 AM GMT, Alexandre Courbot wrote:
> On Wed Dec 2, 2026 at 6:18 AM JST, Miguel Ojeda wrote:
>> On Fri, 27 Nov 2026 21:05:40 +0900 Alexandre Courbot <acourbot@nvidia.co=
m> wrote:
>>>
>>> `From`/`Into` implementations already exist between a bitfield type and
>>> its storage type, but these are not enough to support nested bitfields,
>>> since every field is a `Bounded`. This resulted in some ad-hoc
>>> implementations to enable this kind of declaration:
>>>
>>>     bitfield! {
>>>         pub struct Version(u8) {
>>>             7:4 major;
>>>             3:0 minor;
>>>         }
>>>     }
>>>
>>>     bitfield! {
>>>         pub struct Id(u16) {
>>>             15:8 vendor;
>>>             7:0 version =3D> Version;
>>>         }
>>>     }
>>>
>>> Generate these conversions automatically through the `bitfield!` macro,
>>> as these tend to be useful.
>>>
>>> Tyr had such ad-hoc implementations, so remove them to avoid conflicts.
>>>
>>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>>
>> Applied to `rust-next` -- thanks everyone!
>
> Note that this is going to create a merge conflict with `drm-rust-next`,
> some of the Tyr code has been updated concurrently. It's a single one
> though, and taking "theirs" should solve it, so more trivial than I
> expected.
>
> Which makes me think, there are more patches affecting `num` than I
> initially expected, would it help if I maintained a tree and sent you
> PRs, timed to avoid such conflicts when possible?

Do you expect continued traffic on `num`, or it'd quiet down a bit once the
features are there and users are converted?

Best,
Gary
