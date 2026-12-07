Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657603;
	b=NaE0UqhZx+ONgkxhZOJHimPICWe6qwof7ZS4pST36oE+CwVWLt+KtoH14i3OShEsekkA
	 2t1s6WvnUGn6RD9G0+LM5BEZ5VelIi97z1wiSuuKf0iR/+a/o7cvkvhHopQJbTNr2sRfG
	 /1Lb/guVprvdveReGirfAFd80lOtW6vt3Ea1ohR4qW/thh/NG+xHTNfX774d8iQwqRju5
	 OtJJvdNFJ9fCqi40PnoNGmWoaic0Tu2OCtUTlwDDmwjYCwzk9ZF9jHZBq86tsS2Ava8Qu
	 VUr+uPu4sKcAjbXdqdtE0gWX3RNnHuPh3HvNHfLEHloAqdoC7GG/OTL/naiguDOApfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657603;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=ku2/XOXsoBoEUxy4tegvzcvdSQTLb7bk/dYx+nd4Qyo=;
	b=eglK/RKvB3PrchPHVXcUK0fTw48JjcE1O2CfFAiqL6MCawuvJ84fy+KJvZQCgz5TyUe3
	 ohMfkr+stNXPrt8WFCBgTI7KIrzJ0T3y//0oy66mmJLl0vNxZrSUO5TEa8gp/dkTRJ5aI
	 pmEyjWLSI/BJFhsYGF63HJu+9h8K5cpM2hoQPsLOMVhZXLIu661b9QJJbNx5p6hjo1gYI
	 gy/qOZvTbjtOUWyfD2h2q3DsYqpuQrPGBQ4+wo9dvDiHoN33wClYG2ybRunWrVSLTJLnz
	 tBBS+3iIHDbqfjcru7uGusRP/A/+QY+KzfAVpLGfxz7J5cATbvPo5Qhu11zaWIpoA/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=bAaeFFWy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.93
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020093.outbound.protection.outlook.com [52.101.196.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1581F606A681;
	Mon,  7 Dec 2026 15:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1581F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=bAaeFFWy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rrp60iFV759Q6VoBQfHitynD8I4g/4f2/pfAu7DxftpPp4byoSxFT/e/PVOb9nBOhD7nVwGySJ32bKVTImiDW9c4VLYrDUEhyyJHCIpBmcIBLtAuaJ3sF+y4MKsmb1CLuZA9fkj51WqHbUppNECMJOQDzoZy2ccA5ZlNFuQZ3mejVq/I7qK6l/CCh8kRhasSaP3COpq4xsC5hxnw72sgNSWkAb11GsXpUH+FyRf+vH6GUREJsFMvY7hGElYYVDa5o0yoDrvszkYhhLTgm8DtXSrB8Cv5WzYH1ya+IYTFhhYG9CVYRlgzfHph7W0xFbcZBhmQ+9WnVHlRPoabxAj0Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ku2/XOXsoBoEUxy4tegvzcvdSQTLb7bk/dYx+nd4Qyo=;
 b=AtUM7XSEvIwfKxJh7FnwtnxFLtxdu7fx3hWPgB24nZAUcauZ2urdICW0xU6JXWWfvZ2qYghleDoMQxLm2W8U4JN4tFtTRjJ8TgZsH7GVS0RS4aCdxZS+2qrFaSJ5eQnv4e/jPBdopF34n1KeJdxuXmz9nxfXhrzln9Ms+ZkPvuti5dM5i9xOvXbx4Kf2ErA11jU1mbqVbgX1oj87K0IQ1SvDPLxJXAauK3SLff60YYgrN8GZsv3IWUNXjGu4UpOiOv9v4GX/zj/Pzz1fccQolSsrKG1nX1t9G2XcoambhxKla1/QI6TQoudN8xaV0aLKRdyI0oQbjP5ShQnz63fWTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ku2/XOXsoBoEUxy4tegvzcvdSQTLb7bk/dYx+nd4Qyo=;
 b=bAaeFFWyAlZDvjuzsPrbtUCCi72D6EcG5ln8nqfZeZbzMnSXl46pF9zLnyDsjSJb8jb8Se4DQTAaLNaLrZUlGPBxlP/kh1UnBTHEXFcuV0lRO68s4gCTvRnC4jo1xSa9G3oINos5FKTCpRy/lmRMjS5ywCoCX1EWjzDXHAjbup0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB3000.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:c5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:33:19 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:33:19 +0000
From: Gary Guo <gary@garyguo.net>
To: Benno Lossin <lossin@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Gary Guo <gary@garyguo.net>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rust: pin-init: document self-referential feature
Date: Mon,  7 Dec 2026 15:32:52 +0000
Message-ID: <179665752850.1327797.9578316337264687900.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-dev-pin-init-doc-v2-1-987d6f92adca@garyguo.net>
References: <20261202-dev-pin-init-doc-v2-1-987d6f92adca@garyguo.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0209.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:33a::16) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB3000:EE_
X-MS-Office365-Filtering-Correlation-Id: bad21ce7-639b-486e-b82f-08df54776bb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|10070799003|23010399003|366016|1800799024|261009223027099003|921020|22082099003|18002099003|10067099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	0tAstgu/YTjnVD9mZMpHtolmmkAKc5uHk77VzUFLxxct8WvN/WvxGxRQXsFf9AecGXtFLiR0USiZ6gL/v8Ua/5stOmE1pba+Nzp9ovWG27gIW8GZzQ2kF9zsnI3ktcF8K+l7WCr0uiOGul1oOSzPTzKPX9Ugwdf+/7l9Yt7zgeEXz1SaGGBUP9BSGPxSCK6NZdrtDxnwKyR7vDKcJN//O1rDVt64Wxg5BzDrQTmE1TYu6jJEXTgblTBPYSBCjew63cBLfTQLMIoX8iP/kZJjTij2TFpa5gNK5dWjH5SAoRzzvEpTnLtDL2UFexShRGwggYgloN9JVIWLB59YJfRO/IAJ0JKdXkL4BmWd/pE8P4IOUWWLZGFfyPdw2mVdLEYXmeKRtlWFA048NAa7VV5gYvNvqqpi2rUVyEGlShGngQ10CuSkryMuIRqiMjItGzxXQOzVy9Xv4J4fXl7ahgNogQ7GtAtXgelhApRHG5XR6YNuriMyYf5ZGYLxz5iBz+mI7mPRPcpnNk23yDLDmVIjVe8tmLW2T9wzz0IJMOUyesSaVw4qthG+Jo7VO+G1i9uAcgy47HOyEvlY0NGYScRk/M0Q5byksvrLh/EPHKgfN9yIpjCJ8dN6v66zgrH7pbHdB4rmndQVmcAgHQTexbZW0gdhgNnwC7hq+aM6DMUarqzpeym7b7dqz0DkylysZL8zJsgLOtC0No7RDvrqeLg80Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(23010399003)(366016)(1800799024)(261009223027099003)(921020)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cjBNN2JoVFhUTWhBaWZWaEk0dkJMc2RPdEQ1TnBMTVA2Z3ZFVGwyclRTaVdZ?=
 =?utf-8?B?Yi8yQTZYR09DVmduN2I0VFZiNFA3YjZ4c05SNW1XcUNkeGlha3FLQmhzV3kz?=
 =?utf-8?B?RjJ3OXhqdHhrVU9xdXZOamZPdXpEd3laaDZtOTBENmREK0Y5MTYrTHFmTHQz?=
 =?utf-8?B?NDZmUHZxMjFBSU55YnFLTlZjK3Y0MmQ2ZjNjbkJyS3RyMHRIc0NyUGVzUHdv?=
 =?utf-8?B?bTZsb2xYS280blZJVzJUYllscTlUN1RnMEI0QmVwSHFBU29NM2dGVGNEZUdO?=
 =?utf-8?B?WE0wcGxrSXJNTXVFL3BvclJnaUdJOXliODViU3d6eW9CWFdEWTFIdTJMZXNX?=
 =?utf-8?B?bEUzY2tkT291cHZSMXU4WDlqMWQ3dWYrajBxRlBYMnZTL1kyWkJOdStLVTlO?=
 =?utf-8?B?ZHhVMFNENHk4clg1dU9JcE9ET0Q3dDZMUWZSK0htSFVkc2ZWTFZ2ODZndUhh?=
 =?utf-8?B?ZjJObXQrcVVTM0NicHZvcEFkeG9aenEvM3JTR2VnWGd5ZGFhL0syVHRsL3R1?=
 =?utf-8?B?YWcwSWZHVzdDNHY1TjBPNTBwOHhpV2xMQ0xzclR1SmpjcTlSTWkwMCtCbnNz?=
 =?utf-8?B?NUdnbzdrbjEzWFlFcnR5MURPNTRQekFTaDR6LytRRXh2eWVWQ1p0YTJ0aWhE?=
 =?utf-8?B?cXh0c3FZUkM1RkREYXRKOGluSW1RZWQ4Z0t4N1pqZjFIVHVQa2kzMmc5NUw3?=
 =?utf-8?B?WGx3QXlEdXgxTlIrZHVOeUZpb002UUh3Q3FkTzQ4aHlUS3o2U2RLTDJFZFhw?=
 =?utf-8?B?Z0F3M2pGTmU3WVdPdXlJVGFzc0w0YWJubzVhbHhXZkdCTDk1b3kvVXdzekpw?=
 =?utf-8?B?S2NJNnMxQVNXRE16dnNIbHpkeXhuNWpmZ0RKRTZHcExPS0YvTWdNRFpKdUVK?=
 =?utf-8?B?VzBUVnlRTnZOdjhFY0UreDV5RTh3UUdUckdxbnY1Q1VDek03REpsT0JzMWdP?=
 =?utf-8?B?UGJZd3RobHdvcmdxUzhWYmZEdE1BaWtRY3pHeWtFSGZUNjVLakkybHVEWitJ?=
 =?utf-8?B?b2J5TEZ5RjNQM1NKTnlOVytmSkdNYTVZNUFzeFAxTWsvMlZZYThpWmY0Y1hI?=
 =?utf-8?B?NWdEK1NaL2hERU9uUUNIMGJFREoxTFlNY3RJWUIrbkNyeDM0MDE5M29qSmFL?=
 =?utf-8?B?bXk0ZFYyaEhYUlordklzcTQ4RW9sQmhKU2RIU3k2SXJmei9XcXRDdlJCaGFC?=
 =?utf-8?B?L2lpR1RLM1djM0dpU2pSQ25Jb05NS054OWJGRkQ2QVQ1d0l4aGV4VExGcVdk?=
 =?utf-8?B?NitTaWxiaTNtVzYra01xei9ObE55T3BEbHVrSWxkYytWR012V0prU3ltc0ZZ?=
 =?utf-8?B?MVBJTkg5TDBxbGJYNzdUNUx4cUpMZ0FyejVUbEhkUEFRbXB0L01IWXplNXI5?=
 =?utf-8?B?OUpRK0prdk5CRlA4T0I3UlRrcWpESGJaajYyMTVMNGVWbkdFQWVxLysyTWVC?=
 =?utf-8?B?OGpLc0V0R3k3VHRlVnQvYllCcFVHWHMyM2dYOE9TL2xabDJjUElISDRQOERG?=
 =?utf-8?B?VXJzZWVSU3FVTGJ6azM5RW5haC9DTjlvS0VldE9FQmZudzNoWis2WkRqb0Zr?=
 =?utf-8?B?bnN5UEZDbGNtSC82Uk1oTW1pQXM1RTlndGN6L2p0eXpSV3VUNWNPaWI0dkFX?=
 =?utf-8?B?OGhsTXA5bmFtVnB3RVp6bC95OXVCRi9IZjl6Y0V5aXVEQ0FVakU5WG9xemR5?=
 =?utf-8?B?eU9ETVpkNHBkcDFQY2tXVTZjZ09YaXc3NUlKTGhzUDZ0R1V3UlJRenN1WnB4?=
 =?utf-8?B?MWhtVjJud0pCM2hRdFlKSStUVGUrUTRJWk9IeEZSQ2huQVJKbnphcjFsY3FY?=
 =?utf-8?B?ZFFseW1YcnFmeVZJZWFqQi9hVWRkbkRjTTkwNEdYbDBoVXlhaHFrRnRrMHBa?=
 =?utf-8?B?Z2hyTTdIZGxWa1lVbzVna01JMHl2d1g4TDJHbW5USStoR05RQWtFVWhDa3Bv?=
 =?utf-8?B?SlpWTHhHbGEzYVU2QUM3L2RLMEM4aUVBZlRZVDZETFh2aUs1V2ZKMGV1Q0NU?=
 =?utf-8?B?dDc5eE9oR2ptUVVBYjRxVHhET2RsUWhRSUF5N2owSUFiWXFka2g0d1JweWJq?=
 =?utf-8?B?d3RIZXJ3RktmV1VvbmJRR2ZjaC9rT2xYaTg2SUhWTFpRcG9SWGlQOXpnZitw?=
 =?utf-8?B?QlRzQWhadDhmRlpHaHBMRUd1Y0FEdklBeERUaXBaYmxmejhablFLSmR4ZCtS?=
 =?utf-8?B?WXBjazdyTzV2VFdPbzhIVFo3dkxCaDhNNytLZUl3Yy9FV096dWZnWWlXc3Rt?=
 =?utf-8?B?dnNiZm83QzNIaDBSaHFlbnRwTXNVTmtJOTBQMmZNeDFkaTJuejdRc2F4eHdD?=
 =?utf-8?B?Z3g4c2M4QlhwYmMrWUNSS3RKZHQrWURVeFdVcUU5WTMwMXJ4Ym02UT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: bad21ce7-639b-486e-b82f-08df54776bb1
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:33:19.6063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LADxjEe97DTNolS3FdNErO/i6RXBJ3lpZbNWDbnijk9G+JuX1Zeb1+VgaxSn5JFMDIvlgmpdxklX6zizf02Mpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB3000


On Wed, 02 Dec 2026 16:42:53 +0000, Gary Guo wrote:
> Add a section to the documentation of `#[pin_data]` macro about
> the safe self-referential creation feature.

Applied, thanks!

[1/1] rust: pin-init: document self-referential feature
      commit: de3ce3f41460fab915dd10d2beb098789ab7f38c

Best regards,
-- 
Gary Guo <gary@garyguo.net>
