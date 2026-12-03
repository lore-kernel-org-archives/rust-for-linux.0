Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300963;
	b=JRzgMlP0CQMjIG48BqSrokVzB3RMkLI2tR2S6BiJK/ipiTUZdBLfnJSwYJ3SvBzoxHOY
	 SLP/TPpPjplSQTCPmrFw48G6IcXJoDtSIgEQ/SX5xa3ku4tDa6RzVdQD0Fx96qssOeWkY
	 H2VAc464tsC40lZUQm5VYsiDtDbK0iUW1TOG9tuCyfRvuMBv/vifSCo2KBCvwZ7W1hcUW
	 tVnxMzTtXZ01hccWlbnRZCTnT3HUW8vNUC66u9LUUKYZ0LZvMPfkIR8esqxDo7oJjhLMT
	 2ah10B5mRqgLlRnN8Icf7GSjZDhcs4/ZKsAOZnkiRnMZLhdv2oncdFKftoc0iikjHUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300963;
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
	bh=3dSPHFVtrkhCY4aL9WGLrpzqYBjIFleLqWiwgdg6b+A=;
	b=TM5FjD5Kdaxph489lYOEbymnKkVDFFkd4V/mxbWyw20dMsrbSr/8o4+VKE4kgDYvNYCy
	 a7/Kjs6H/hZ0v1ppsGzZaSoWvsIIrBm6SItUU+xFwkvuWkPJFWdV7VjDr9xDXNfJQlDSZ
	 FxMZF+JgXyKR2VGhNbG9kLTlUFXZAFTRm/u+Rzxzkf84EJZiCo8tCeMW9iXKN5jacDPZe
	 KM89NHEFaCvM07KP/bMGl+ds1EUYN07OL6qXg795uyPp1rn02rhqrJAtv1wzdflfBxrOh
	 gkpZRhwKNoVJE+g6veDme9SBRUK/vCZZEVbl6v07j68Sm4Ls6HTC3UUzSUtsz8+caNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=TAmcifKs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.115
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021115.outbound.protection.outlook.com [52.101.95.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC89F606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 12:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC89F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=TAmcifKs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WOr9XeA7XDZhoeXkZAqVR5PRIL6k+VG+f1Tjxa06fsP3oSC5/Zujxc9ZmeoBqJny0kj53W1s/lHvrvgvIsL9eFksVvRY2jw644dKSTGmOuQfi8cSoyBWp6yNaz0+PTy3XNwUysyNk69Hg+zV522r2Eb1x7nwyNitjdkmJufc54m8w6MR+sk9kmURGf1aOSfI0yktLIxdBJq3X+u9zOYT4uPq/BizioOtzomg9ZLyEJifIzjYmkYTD31R/y+cqKuGWXoVxXGFLBFqHMNY9BFQuNKj26Drbd8UjFgQ4R3HAY58+ut3lOyAf49ZeZQUYieQy3s/b46WysMIgDxZCnBJFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3dSPHFVtrkhCY4aL9WGLrpzqYBjIFleLqWiwgdg6b+A=;
 b=yL+ukeFGUZ9gxp5by+xLJwYep79uTZG5TPqGpfRnKdkoBNXrCIbf1OFpuj1tT8CLOEuNyuicDia1OSyETsfNZC31PS2hTEzO78yIEKlL0pOPCsB6BiLsbrKbjzG6AEu4pwd0jFnV29Bo/SQW24zctDrhPWcLJ95Vz9HgqynA4Ce/ABCE59y1aznnh4PwTrJIMInY6g4ghWvK894k3uM/JapYM6u/gekx0l03e4PfDpD8/uZORdbhqw3Aoy5ptCRVe7VCJWWmBiqv4njOWsmN3CtG09DvLTBvt+wte0PLSxMRGkIfDOybJyStp81E+oshYQYHakYaR1RMPVxMB34Z6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3dSPHFVtrkhCY4aL9WGLrpzqYBjIFleLqWiwgdg6b+A=;
 b=TAmcifKs8DirbW+v/DbNoS62en4QpYBfM7l9pAnrk4SaQdyqrGEA3NcTYv63yaWbRYz/O1BWPSV4XSAqcnPKE6tmaECUbPQPeoURUUENGEEqWOfinskYlReEG/Tt0MP7iOOwp0COmdXvIxUy6hYmfrrBa+kDB8n9RoKHK8912Ok=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB666976.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:2a8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 12:29:20 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 12:29:20 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:29:19 +0000
Message-Id: <DNB3JOOGBDFT.VP3RFUY3QJEQ@garyguo.net>
Cc: "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH v3] rust: error: add KUnit tests for errno conversions
From: "Gary Guo" <gary@garyguo.net>
To: "Zixin Wang" <w1355457260@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261125130930.288234-1-w1355457260@gmail.com>
In-Reply-To: <20261125130930.288234-1-w1355457260@gmail.com>
X-ClientProxiedBy: LO4P123CA0348.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18d::11) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB666976:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b7385b8-de79-4931-366d-08df51390e14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|10070799003|376014|7416014|261026140227099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|56012099006|261009223027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	WK134RQfCGuEBjFlU/W8vyBlf8FUFK+pfVkPr1y1e+fR7XpMqZjPRHOuyp7PuMTzjFZLu47EU1rGEgf6XqdK0eX9eleyBpuzmaUGkYPoxMrs0BV/QJE67zVFtqXBPcjU/iaF9h+X29me3u+OAd/R2qzMBYp0BPMx8XePMcuMibz6+l1QrKB2xppDA+t2hF3NZEF2gfRa8/KxQMKIVGTmbc/bTJlDrmnVBAQTVpygFxlfbAgsEYwlWGGFxmB52M7y0fRo7eSxjmAy4QtL0nPYMlMeGKe0KjopIYqbsN2jknphKEqMoU43vLV8FOoI2vGGLiifnUmygb84Si7R58nf0PQhqXDiYkZ4emmCR+NDGYRqy6enr63yOeGeSoQSVxEcpz/iY3o4YCM63dRGRL0oiWz9T3jilRvwCLkzajbZJEODCoWRgXgwyAQXRBg0EdmK3Q/HE5u0xtzwpqX58rv/7nMjX912ag2Ft+FXDw24VqXeFWgTDnlirro7wWGZopXMHp+sLBrw2wdzbKeqLhByxsPa46oOhW8eSjsd2usm0HeeiuVJ6BivCkwBuOI66Fi32t9gpHzxjmkh6VVgclV6NYVKREX/6GMkrnqJ7kjVNuXUDc6I2fHztcteDZXmooQMf9fr4GJnIds5yyuxj1WdErfFSA0BHBVitj13xSGBsjQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(376014)(7416014)(261026140227099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(56012099006)(261009223027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SlR5Z1lucDRoSklQYjhDV0VadXdpcFVSQWM0V2Jmdyt1Tk52NGV6NVA3RE9O?=
 =?utf-8?B?Yk9GY0JONURId2VwN3RVdlhjcDQwL0NMaHh6T1ZsL0t4YXl4dHJUREVHY2R5?=
 =?utf-8?B?NFd0YWNSMVBEbFB3TExMSkhpN0xXVVQ4bzJ2WCtWWFdhUENqdk5TcjQ5ODhm?=
 =?utf-8?B?dmlnYWh1Y1loQnVreFFHdk5NS25UVlF0amVKR2p3bk5Nb1N6Ly9CeGJKV3Ji?=
 =?utf-8?B?UG01Q1ZOMDlvOG9rS1pyYjdXSlZuRDdibXEzR2JtNEx1NHM3Q2MyRmNJdjBx?=
 =?utf-8?B?d2c1eDBObzBmOFBhYy9EeFJPclUyVE5vbzdYWWUwT3ZLcXFrQi80N2VjRGsy?=
 =?utf-8?B?Y2RScmM2OVphMWFvWER2bnZ5NklmT3BtUHpFTlBYcW53elpIdW00WUoxclJ2?=
 =?utf-8?B?SmFjeTBkVWxMNDNwMjVpQ2kydWRvZVpjQ0dxbCs3b1d2SUJjdHRQTzhEdm1z?=
 =?utf-8?B?UCtvSm5PK1kxdUdZalR1cmYvQUJBVytDNUZCZHYvVFc3SkRDZFFMdjl4K3dn?=
 =?utf-8?B?UnlFZXFzd2JvSmlHT1NmaUFSVFZPc0lnZjFYczZLQVRPSTZKQ3JBQ0czeE1v?=
 =?utf-8?B?UmFJZ2VpeDF2aEtRUWhWNWJGcmZkaEVGOTlFVW8zcXM0bEJrU3NBM2RFeDZG?=
 =?utf-8?B?ZG84QjkyUEhXWlFUMjZ6ZU55T25GVCtib0ZGS3BlMFZpekx4N3lpOG9YbWxL?=
 =?utf-8?B?dWRnMzhuWWw4RVVjQUxMTFBxNUM4ZWNIN056WVk1TTBLMnRsVWZneG55d1dM?=
 =?utf-8?B?c0lqZzFSS0p6d3kycnRNRVRqYVFIS080aHNYQ21DdHRnZ3hpLzFBRWJCeGt6?=
 =?utf-8?B?V3o3cGNQQk1tTkowUml1anpVT0p5NGVSS2ZGQTFYaDZDcVE3Skw2SnBPQnVR?=
 =?utf-8?B?UnJrQU9DRVZPanNKeFcvbi9Gem5PRlVJN3crRUVDWFRaZ013M2txVnFSS0hD?=
 =?utf-8?B?bjgzRjJ6a2x3RmZKU1ZjSWlDM0Q4MVJjcmNsQ3ZNT1lZYytNazBLdEswK1Jk?=
 =?utf-8?B?clpIVFRFMkRYQ3ZPcTZxQklwOWZxeTZpVytmSFdoOTJvK3BtTWhUUjljYTNO?=
 =?utf-8?B?K0tpREhIOEF6amMwTjRnVk5OR2dNT290ak1NQzNUd2RheWpJYTZuTitnNEM1?=
 =?utf-8?B?dHo1aktVS0luTkpHa3pYdGl0RHlJN0JJSnFiMUw4SEdKUW4yTy9sQWZYY3Bp?=
 =?utf-8?B?Z0RxVUQ3d0RrOHdtRWUxczRMVmM4Qk1zcUxQTjJ3UTBjOU54TWdocXRzYkRK?=
 =?utf-8?B?empOMGkxTDM2VXdyWk1TN1pyaFlWQmxQck9Qa1RUaitrbUdzb0g2YXZ4ekRi?=
 =?utf-8?B?ZmpXUVhzUEI3R1hiMjdQbFFMRGtVekJDUWF6OWJjbEo3K0pVdHd3ck51bjlJ?=
 =?utf-8?B?b1U1MnU4cDRhTTQycVV2YmlpWDNUdlYvM2NCeTRqeUdrV1pIQmYwUlVLSnpt?=
 =?utf-8?B?RFZHTUdUeHVEOXE3QnloOVFJSWlNOUFUZk44L0phWmRzVTZwZ2xLNWo1OC9h?=
 =?utf-8?B?dWdVTzBzZWYreCtwVjQ3a25PaXJsam1OOFJVS25WcEpvR3VDZ1oxdVVxdW1O?=
 =?utf-8?B?Z1NEU2xydzZUdHRTSUo4VFNJSjMvWmxsaVF1a0VrNFZ6dTAzVEpVZ2VTV1NJ?=
 =?utf-8?B?RmV6Y3V0YjdjaEN6aTV6bmlDaXV0QWovamxIRVkrTjNhaXdmVG1aMHUzWDJF?=
 =?utf-8?B?eWlLL1FwdEtNbThLM0R4YWU5OUVVQ2tXV1lhUmZmd1pta1FHQnhaY3Aydklq?=
 =?utf-8?B?a0ZwdUkzSXVqcjJEdVVTdlNxS05CeDJIY2Fsc2UrelZpNEtGdncvVE9OQUlJ?=
 =?utf-8?B?VXlOMFptbEc3UUdqM203NlBnKytsaHlvdmJ5aU9ySkk3aGZlc0wrMGd2b1hi?=
 =?utf-8?B?WldzZURjRnlHOUFZNWI4MjI0QTBibnU4UEUyaXRkNUdxSU5keUwycCtrQVgv?=
 =?utf-8?B?a0ZYOHlrYytWQlBhV3ozR25paXAxNmRrb2pLODVTKzJkQ2JZMVljOCtGUEZu?=
 =?utf-8?B?anpCbUNPaU5hN3BXcVNuMVh1OVlselc1TmJUVlpLbjV4WkttVzBJYlBiVkh2?=
 =?utf-8?B?dnhWb1IrQVVFa3d1b1FJQjJ0VGZVMTVSaDFjL1BJWUtYM0F3RkRaSGcyVkts?=
 =?utf-8?B?WDBweFpGeXhVaWFqenN1ZmJ2SHlxQjd3M3pVaUt1RHc0VUZRRjNSV1J6bVg1?=
 =?utf-8?B?VXNSc2I1N0pjdU9senNiT0g2V3dEV2E0Q0F1UkhaSjVrSFY4T1RpbzBmRS9J?=
 =?utf-8?B?WmxpM2J2Zy9IMzRWaUZuVlhwRUhrUEVQcng2ekw0blYxaC9jZCtRYzNXNzk3?=
 =?utf-8?B?Zm5lWlAvMUlNdUFIOXQ0V2s2cXE4TElYaWhOa0dCdmE3QjZVRFF4Zz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b7385b8-de79-4931-366d-08df51390e14
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:29:20.2928
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bPJvsQjpPi4my1kQ6K6a8Y59V8N4yPvicKBWEniI+RNig/g8u8nSGiKbbN5MnyRz9ndBV4JHl3zU/KkvhWyQKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB666976

On Wed Nov 25, 2026 at 1:09 PM GMT, Zixin Wang wrote:
> Add KUnit tests for the `error` module covering the conversions
> between `Error` and the C error codes:
>
> - Round-trips between the `code` constants, `Error::from_errno()`
>   and `Error::to_errno()`.
> - The bounds accepted and rejected by `try_from_errno()`.
> - The success and error cases of `to_result()`.
> - The `to_ptr()` / `from_err_ptr()` round-trip, including `NULL`
>   and regular pointers.
> - The `From` conversions from the standard error types.
> - `name()` reporting the errno name when `CONFIG_SYMBOLIC_ERRNAME`
>   is enabled, and returning `None` otherwise.
>
> The tests are gated behind the new `CONFIG_RUST_ERROR_KUNIT_TEST`
> option.
>
> The suite passes when booting the kernel under QEMU with
> `kunit.filter_glob=3Drust_kernel_error*`, both with and without
> `CONFIG_SYMBOLIC_ERRNAME` (all six tests pass in both cases).
>
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>
> ---
> Thanks Miguel for the review.
>
> Changes in v3:
> - Keep `name_reports_errno_name` running in both configurations, with
>   `cfg`-gated assertions for the `CONFIG_SYMBOLIC_ERRNAME` disabled case,
>   as suggested by Miguel. Both configurations now run all six tests.
>
> Changes in v2:
> - Gate `name_reports_errno_name` on `CONFIG_SYMBOLIC_ERRNAME`: when the
>   option is disabled, `errname()` is a stub returning `NULL`, so
>   `Error::name()` returns `None` and the test would fail (reported by
>   Sashiko).
>
>  rust/kernel/Kconfig.test |  10 ++++
>  rust/kernel/error.rs     | 113 +++++++++++++++++++++++++++++++++++++++

Do we really need so much test for something simple as errno?

Best,
Gary

>  2 files changed, 123 insertions(+)

