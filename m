Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056745;
	b=aY3LqGhhy/oz1N7IUHVmaPkoO7tLP32T1EO5Ppvp7qiyW4aw1ISzu4kOtOK/ooubAduD
	 TMvJvHZDkVPEe2WO0jjiKBH0Im6e3wcrOWcwMzhJ8O29fZ1sOUmjq2QNfsJGXqvasLVEv
	 OsFl0dS4V1zkki/iHTYrmR/1QZr22c2UI9wJBe4EsGr3q+BEorXIcKvGyfpm5c08/p/YN
	 Bw+O/JCVK3tCpmixOKt9JV7L3XKWggI4sZK+rsl7hfkl/yjw5oRm1/fkR9tMO6aMGJQhJ
	 8ltC4NdntbwD7RVNi3brEAqSMJCCXfp6kfruvpPHsz3gQm8RiAIjqNTwY42Oasq7MHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056745;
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
	bh=KOFrztorJHzr9a7/fVrhytgQRm6o4ekNW7/jQ39NGGM=;
	b=OCOEwChfNAivb77/8P5HMaQwjcLqPDRBiyJmp1Ecufi73L61jeq8UKd9Wnd2vXuRrmYa
	 twrlge+ltChVA8Oqz9Y7kExRcytO4LrlftPTh3RO931d8if5nBrz525nLoYM5SASvLApW
	 IIFaY82wjPHNXgZtctCG7yD8m79IuhOjHb7yB1/GMyg/zjxkuks91JshWuwgJ6bOsVJG2
	 aBxVJl13KdX9s/49YeM9o34qtPl3XXInNvmU0CkLjO/HG3NR5kVjFNDAN874cKioJ6pvr
	 got64xAhihsqJS03A86JAkXUIbNFVtGVMBmjL2Y6qC3K4u1tmCpajUjSM22LNf1I5/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ewxLXrUs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.132
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022132.outbound.protection.outlook.com [52.101.96.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA5D606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 16:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA5D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ewxLXrUs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w7PYN+BqKFCIT/LK9tFg9VWTXzyE87MgYC19yuza28rGCXdZHTUU2CmQH+BUOVRRX1KYhd12PvnjTvgxq14pvccJSgXx5PG8K7FQ6gyHhjZyWr8kY4RCV4F3exAAKJQaFhbbaCKd+yfrrenYsvxlOFhb9hFmO3vA8lEnJjGTsjfyPcsdiQ5x2Sck530nROnfiNKMTjuJjNR7cgUXAUMLS017MwWZBKOSiAFYuvhpCsVX8BUymVbbpitvhOPcqpwcV6CyUriyf1WnFsgZtKbBc8WV/RUuss52tRhRbLnmtcwqw+sVFTTDvfcDMqWS731CH0zXUn1MLwp9yubUt8FBpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KOFrztorJHzr9a7/fVrhytgQRm6o4ekNW7/jQ39NGGM=;
 b=AJoaYc2H/a/XZyctg+GG7p9aEf6QMC2oQj3BoUXIa5aazQtQKYfoT4arIWDb6VchFjGcnGza1J3cprra+EmknDHrx+nKjDScdpfeG9pnwetmppUgwUfbrdjr8/Dv0pQadxxZexRQWzv1EC//xHyZF29bPBy/KAjmLtVhFG+NqESS62gTrc0423qdIWOX5+Dm+7RE0FIEEFahK/HXbmFghC0Wt7DeeqbDH2uTZ3ijSqpOgU729hUM/4j3y1n7pwAQS4SHUv6+T8GxRXhK2cKJ2Nru1nLdlBylsVWwgFdmfO8DuQL6oi+TuzFVLzTLhfSWLbh5QNk+1C1g2YX9ur1zeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KOFrztorJHzr9a7/fVrhytgQRm6o4ekNW7/jQ39NGGM=;
 b=ewxLXrUsZrVBAHusOX6tME9c2fiVqIOo7W5Cmbnmd3yB11KEEN8Yj0NMgyGJjbSZKU4ivsgwxJx0vaUf+Re8ILcrREEtpmqkUlyd3IJdAf/6d56OCNPB8QZC71O9b1ygrjFcS6+/Pm0S5mkEGzImJGpYt0FrTFXBcDbMBhhv+QE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB348500.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4ad::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:39:01 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:39:01 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 16:39:00 +0000
Message-Id: <DN8OZ7VJOF32.1PTH4U2TXMLLK@garyguo.net>
Cc: "Gary Guo" <gary@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Danilo Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>, "Gary Guo"
 <gary@garyguo.net>
Subject: Re: [PATCH] rust: prelude: remove `size_of` and friends
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "Alice Ryhl"
 <aliceryhl@google.com>
X-Mailer: aerc 0.22.0
References: <20261128-dev-prelude-v1-1-c93babe3c9d6@garyguo.net>
 <20261130110948.3390932-1-aliceryhl@google.com>
 <CANiq72=3i-YoUzKcrEwESVjKsso-++HOsyh6=UMD_Ed9wVHNng@mail.gmail.com>
In-Reply-To: <CANiq72=3i-YoUzKcrEwESVjKsso-++HOsyh6=UMD_Ed9wVHNng@mail.gmail.com>
X-ClientProxiedBy: LO4P123CA0499.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1ab::18) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB348500:EE_
X-MS-Office365-Filtering-Correlation-Id: ca9776af-476b-4d39-f4f6-08df4f007014
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info:
	vz+wGK0GBUv3VUaAgxnO39QwMSxiV8NUwY+RW9FJEgjlEwvZPGPkk6GnvR3s9RetpusqHUFX8Y1IPDWNuvUmx8NUXdxpqpjBBixPZqCjAD++F0pHmVyKziWF5Q1GAJgQBURl7SpiIsbFQMLunW91h196wPyKCoNNABTpHwJw1wvNd2CnebWsaBC9aqH72Ge7/xO7wSPv/H3Fu6pSD7wJlLcCODP+EhyLe9C9Vpo2+zmAC4aAaSFGpWTSpXROc7xfaQvwdYoJjqRlLpMQEnQYzxw4ilOxr89HgSEJTeDtVLPq0+sN3DKg6dMSEnLRUbJCsMCIF2JfdbWyc5kSpZbtkr/NPrlqfC88aT8uCfwBZYV7/pLazsDUtI18NjTYRck2aZC/AkGits+KjrpmAyy/31lfcLZLWObZlEl/HNbSbm8MoSZ7xWHCD4FxoRXz8Qz+tAZgtuEZOwws19xasNk+H2NS7DiLNZqeCT1/xLckQskR7lD5ltIThHgdfUW2I7f11chwjUc0X6L0CQVNwgJgfuq5NHMvwvW3O+ysC2FgK7qEqXst3BJeZqd4YRBLzOo2t4tp4OsOz4LcJaM6AY0eldF4iV9fOvAWFwWKLm7cDC4mBNQq/7IR0kaOrZOH6z0D
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V1FmMzE4ZnJrSUxKNzM5TzJ0QjBXQzYyTFJXMEFZcEt5dndKU1BuTHJYTWx2?=
 =?utf-8?B?MEtnN1U1dnd2YVljdjEzRkZqUUVwMmtsQmJtUTNSNGtvVm1TanRsTXVuS2FZ?=
 =?utf-8?B?U1lwSmUxd1N3VE45SGxKSElPb1hDQ2xkNzNOczFZRTN6cG53UXZWU0ZwQU1w?=
 =?utf-8?B?dUxiMFVhM1BzM09KSk9jTWN4ZktzaW5ZSGRkS2RJNWZJNURTdVM1VFlXbUFy?=
 =?utf-8?B?ZTZaNG1NY0tsS2x4QkRhTkVEM1VPa1M5b0RESlArczZLaDZTcjkzNFc1OG1N?=
 =?utf-8?B?MTkrdmZMWGhVLzhzK2hCb3ZjNUE1emh4YkJlZUZ5T0M1TVFQSnl3bWxndFRQ?=
 =?utf-8?B?WmJUR1VOMmdCU0xieTBnSVBYcmhMSkVpMDlPNWp2SmFDdnpYa0dFcHFLUHB2?=
 =?utf-8?B?VkdHejNscCtVTy96QjFtVVFpaDNJcUw4MVFVQ1B6RnBzc2oxMmtySFhYU25J?=
 =?utf-8?B?YnNVbmdUU1phZWdQaVNwdUIyWWJYL3JwUU5Qdm5peG1XMHNXQ1A4Nkt4WkpK?=
 =?utf-8?B?c3pmM0x1WDdrVnpIQ09BakhpRmNKNTN1SzNNMDd0anY1VkVPOVc4VkdTWFp2?=
 =?utf-8?B?QkRwWUo4UStvNzc3c0ZJUTVOK2N6SjRDOWZLK1AwQXp3a0lJTU44eVErVlJp?=
 =?utf-8?B?U1FEdVpxVUh6aTEvZmYyZE1rMm1Lcmk5ZUs5RlFtbVdsYmJra0VtWEFmUnFG?=
 =?utf-8?B?MkpqNTVqeW1vdHNSdU9SSmVnZktqSFdHdmFXeFduRUdXU0NIMnMzam9JQThx?=
 =?utf-8?B?SE9mK01CU0lCeEc5c25NU1FWZzJrbFIzM2VOMHRIVmI4T0p3aGRlUGNCYWlI?=
 =?utf-8?B?VEhJc0hGRTdwYWFpaTlUVmNYSWsybU1sMllrMFl2THJJK3hBS3RRR1NFWklO?=
 =?utf-8?B?RlpjV0FIWXlRR3pKSzFqVm1nWjdMQjNrY2NWdnFqRUQ0S043YXlDYjFQU3Vp?=
 =?utf-8?B?dzVSZXBCQVVyVnhYQ2ZRZ3Z3ZGJDL05TYnJXRCtPWDZjcVZFY1lvM05YUWQv?=
 =?utf-8?B?ZHZlQzdlcWtkWDZSaUI3M012OXM1cGtWbVRGaGNENDJXeTJMNlNkeDQzWWpC?=
 =?utf-8?B?WSt3T3pSUnBHRDFtQmloV0FCWGtCM2ZBMGVPRGw5OEczeGkxUXFkeENzK1Yr?=
 =?utf-8?B?OWlQb3dGaUUvbU1aQldlcnB3Q2VRMForRGJEaDlMUmNKMDUzVzNFUXZ6ZERC?=
 =?utf-8?B?NDFxTHo5YlQvaEdmRGg5Y0hKNTY5bURtL1ptNjFlL2Zpb21YU09kMllaS0VG?=
 =?utf-8?B?em9RL1BNTU9zYXVoaHp5eU9lNDlpNFQzcXJoUFh3MGwzODlmMStyL3BHc2FF?=
 =?utf-8?B?VVVsQm52YnBUa3piSjVtb1pwdnZTTHRnZzNoU1BMa2dSZ2tpVHZTSFR2eTFt?=
 =?utf-8?B?RTFmQ2dGWEROYlVrdkYyQ2F5SjBQTWZTWFpWTEROOUhnemQ2WmtFaXEvYUVw?=
 =?utf-8?B?TWp0Z3FRTVl6THU3dGprVlYwUlBvWmJGMEZGZDFWUTlESDhQVENxN3RIanI4?=
 =?utf-8?B?M2JMVDVJMllneEhzSWFwcndYdlNhanRNTWtlS3diVEpYZ1pENFhMUElnS01o?=
 =?utf-8?B?d1JSWUJkdzR4ZjVlbE53cHNSd25SRmhDeXcwbFNpSE9pa0s3YUcvRGh2b21X?=
 =?utf-8?B?QzAzS3VObTNxVG01azM0VDY0V2ZtdSsvL1pMSk1LY3JOR0c0WWh5WTFjQTZ6?=
 =?utf-8?B?VnN0OFY2S1VraitvclZpa0tHSlNEcVpEQmRtVjNqcWRIdDVleSthZXZYRVVw?=
 =?utf-8?B?MmMvVHM2bzRSSDd5SW5oUkpkbnphdDJSVUR5TW9wTm9mRUJsZmhrV3l6WWxF?=
 =?utf-8?B?cG5CcTNsc2J2eW0zR2pKL0xFUlJSZWd5VTFnMGJJWjQya1lXNCsyaWRWSlAr?=
 =?utf-8?B?MnVXanpTbUdRTUtpcTJ4VFhjYTJMbHdaZENZY0FUMEZPYklKdkdTUUxkeXVD?=
 =?utf-8?B?Y25kT3k5UWwxc0dJT3ZrdEpXZ21mc2ZFRjVTcDQwV1BMTnlab2N6amJxMDBv?=
 =?utf-8?B?YnFUaVVXY0VhWm41R1JNd0dWdGpjYXZlWGFUTXExc0FuUFVJL3hacGlpMW1m?=
 =?utf-8?B?VWExTWRqOW90N1Uyb2ZKTzR2V29KWmtqRHlVa29MQVFpVkJid2ZRN0JsbUdG?=
 =?utf-8?B?a3c3eUpHZkRDVE9ETGpFMERoYWdvOHFzQTBmNjBIb3BaOHVXbFJ0ek9DVXdu?=
 =?utf-8?B?c25vVmh4N2ZPckpVQzA2WkI0ZHozNHErdVFZQU8rU0JyV21ZK0gyblFyTjZq?=
 =?utf-8?B?Q3JnOE1qRXM3Ni9nclgydFhkekdJVk1LUVcveVhhTDR4dVBZcVRPN2pyWUU5?=
 =?utf-8?B?ODhmYjhpVUJzbWd0RGVLNFBmK1BkZHNIRWlKTDJhZVpsM240Z0ttQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: ca9776af-476b-4d39-f4f6-08df4f007014
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:39:01.0326
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0TREoRinMHw8RyvTX4+iLxY9ag2sPSYCjfDPhEgbPlybOGsOXcIk9K/EJ8VhGdmP9u5ZbaKy0Y0L872ut3LppQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB348500

On Mon Nov 30, 2026 at 4:15 PM GMT, Miguel Ojeda wrote:
> On Mon, Nov 30, 2026 at 12:10=E2=80=AFPM Alice Ryhl <aliceryhl@google.com=
> wrote:
>>
>>   warning: unused import: `prelude`
>>     --> drivers/gpu/nova-core/num.rs:10:5
>>      |
>>   10 |     prelude::*, //
>>      |     ^^^^^^^
>
> This one is only on `drm-rust-next`, right? So we can clean it up on
> conflict (or, actually, you could remove it already in that branch).

I sent
https://lore.kernel.org/nova-gpu/20261130-dev-nova-num-v1-1-6f8e19907b9d@ga=
ryguo.net/.

I think we would need to wait for next cycle to remove the prelude import.

Best,
Gary

