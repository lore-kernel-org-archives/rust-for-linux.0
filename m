Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.142
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746327;
	b=qWG8oq4Q6lN8jhJ3ZRPaz3HvnlQ0rK/JCkpDO9qB+U9vwtxrA/nSOaphYQeuZREK5OR7
	 7rWQ68mHUMNx2QXAgF7CLSqYUKO2Mq1NUn67dqq+ObcB2Oi1kub3BkDOAfiQ9HhhtRaoW
	 FObFWHNAlKKRRwrW/Okybf/s3RZE6bgeojLzmre2hPcj7r3VBWqPicoGYzAEm/rJmXR73
	 8FLB//Lx1n2XbxTLdp6xkGDgOXf70V69sA6kIzU9/GLXtY4ZxyNp9j9Dmq+HmmmHRetTP
	 6dOyilE+CEEsiAGyqFBh+ftXSHJNHEvG4r0A2qpTnYtvyjMAfukl6ahmKJtuL/GDBgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746327;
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
	bh=uHUZh9uNOMq3cCuxmzKzp6Cfdz+aCLNNRk7TmNUfbfU=;
	b=lfISpmpCS8pn4t3khIov6Na9dl7AiSaiQLN5u6pRAAoBvdFa9wTGREGW2GknwwXZVfOx
	 sKm+DCRUKaVShG2ATTIbwTc8LbIUxa0YeRCvqG+rG4Xu8imuvXXpZf4nFF/U8GieOZUOR
	 QRglJv90nyx10UhLT9Pai2I8A/OWk4SQW/+WQiOrOUL7yzIj1dtH/YUhqcf4iNBjnD+6c
	 dn8FeOQ3qIf3bJx4Z676t1SmRkLUQsifcw7BFgC3wtmc+spPa1+T2VdfaLDSlAaxLzZBA
	 47VBW4llOhascI1CilDKOmf0T6oHd0kUO77SwTeY++NLgn+Ijq+fS7oFOqyZD1jOcXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=fsFzeP3i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.142
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020142.outbound.protection.outlook.com [52.101.196.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E14B606A6A0
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 16:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E14B606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=fsFzeP3i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B72slR1UCT/YPuiJqRA50eVXnVO1lLqAr8InSMJKpMfCDqGSwGvC9/S7EWjG2vJ7Hf9FBw6OcEQtf+px+GJeaqmwW3kpHU3RWCF7AIThhqmumNuv/n9bmiLtt928N1V0LquqOeRUINL+3kPeMX8Y7lunaE0XXLFZ6i1x5Ul3a/aspf6IjuVc+qhdNDM7Gclwc7eR6wi8sP/kQW2w3m//xsek9rXWdyV/H/08BLqGrIj2Ks/Nu9amcREl1dYr8KNttZGxBn01pSDOJ3eUzTEzqKiQ21eAqjX2PW49kRxgS33UDldn+BgzMUQsrSnpqbhb39OsrYNcWS3FOnPYqdmqRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uHUZh9uNOMq3cCuxmzKzp6Cfdz+aCLNNRk7TmNUfbfU=;
 b=k9pS+XlYN2Mi6LTU7XDEPiueG17lGv8ElbXDbr2vXS4XLe1x+Neor3yuTTyCXgUSy40jscOMqqkPOGEx+943bQkBlAu4M9EKcvDXMMRGNXSp5VG/Iq1y/lbubc7sh82x9PpcpWSjVzhmPoTa0KorijVRPge1OazCtXkKATcsAlDWoUHo1hbPs+cK64gIURTyjTRpAb5dt+Yzmq3trlSdCjdUC4oHGXI9zak7Ab1/Waoi6a4uSy3nzorCPRx4Pk1f5y9aIA5lVZxgcQLiMgWHK9tIcADcNCirYjujdnyOc30ET/gR+tA+HWnAcpLcmuNG5h7QZBVJRZtIJHQnXrBLNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uHUZh9uNOMq3cCuxmzKzp6Cfdz+aCLNNRk7TmNUfbfU=;
 b=fsFzeP3iZzTlRShbKyAgsnAKoJU1Neb79TvhD2AVEn91ZpX9HB4BWGqBe6oLQC7y+7TAUemeLxZaukTVxSEJMMIev0rEcQCmSlKUlac4m36bMqKoL4TyIS9zlRlLlcnwzG7xUon9mUCGBrQAZJpycNJ7B2j+NeOPncW8WZFoi7o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO7P265MB7849.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:419::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:12:03 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 16:12:03 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 16:12:02 +0000
Message-Id: <DNFHEXK4TJ5Z.389I8KLN9ZY0Y@garyguo.net>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>, <lossin@kernel.org>,
 <mbkchelofficialdev@gmail.com>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v3 2/2] rust: bug: add warn_on_once!
From: "Gary Guo" <gary@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <aliceryhl@google.com>,
 <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261204231941.2321126-1-tomo@flapping.org>
 <20261204231941.2321126-3-tomo@flapping.org>
In-Reply-To: <20261204231941.2321126-3-tomo@flapping.org>
X-ClientProxiedBy: LO4P123CA0547.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::16) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO7P265MB7849:EE_
X-MS-Office365-Filtering-Correlation-Id: c2dcc4e5-b59c-4d27-5047-08df5545ff17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|10070799003|1800799024|366016|23010399003|4143699003|5023799004|6133799003|18002099003|22082099003|261022105027099003|10067099003|56012099006|261021123027099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003|261102130727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	W2wTgBZXAT4b3qmXzGxO0VGIuCXoi+8R+5FyoxsGyWyit9NeXFRk5G7LxXSQ+2r9F1eFcSXDIIvDxUGXsYIT2ZFmS76UlbLt6twFVpenHNgKZcpKwIlnujaVkoo7LChRyzYN+uL1aW72gmTfM5hE5e7hKmUkDnCBLkuKFifpcIFuVwNkJgH1KOxcRQ6UXOM4uilzSi12TpRHVfx/e0FOhdsoLf6gkEB3XOTLVs4f9T6rKfUMiiQ8AWldamv16kllohnZyHErigRhXtoOSRAV57b3NLZWog5tPNTqOfsTFmMfl4+XwHIddWQ95GVt+1BdiuTsbnleXyaeEiRFxCm0sr1I3wkGnlYH6B5QuNy7pUUAihXjsNEi4bxH6JnyGoYGeSzoSShWoCPl30A2XMFHvV6rmi59tMldYeZbr6hk+U92mGM5jHQfEzY1TEw8SN6VAl+mMoue8UlcOEfmb1qVadzNUVsA807I7s8yh9Tyfb1xg0/Jt6tzBVh4ktbvO3lelQXLHJRp/1eHRAVcJyGH2svnVSVeGMZpI2i9rbkaBr567k0CWVRMFZ+XlTOJ2botNEAZrAWMaCjoGK/iqdPl3FoqOvvDsUrX6psA4VryoKdsMS7e0jnjF+Je/eTbrxye72VR9/v4nUCspjD+K1a607qPz2v2nZ7Fqi+xc5liSR4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(1800799024)(366016)(23010399003)(4143699003)(5023799004)(6133799003)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003)(261102130727099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eDB2MG1LYWpXU2h1MWdJYnN0TnJYNllpYXVuRHNFMFEwcmFwTEFBY3hteUxq?=
 =?utf-8?B?UGFOSldha3NjeG1Rb1dMbTd1YTRnRlVXN2V5dTdnVUFTUzREdnBSYUp0SHQy?=
 =?utf-8?B?NDA2RFhpNnNPU3RkQ3VBVGpMaS8yaSttd1JlTHYwSXZPWWdML2xRbnQ4djNr?=
 =?utf-8?B?U0YwakNYd0IrYlZMSnE3SW95cVh4SHlMcjFwL3duZnlZeHVta0VneXFRR3J3?=
 =?utf-8?B?UXBHV1RBR0Jrb2VHczRMajZDL0RsbzFiOE9nMk1xaE1LTWZoOUIvMnpyekhD?=
 =?utf-8?B?UW9iWUsxdzBwT1pkRWhwaWkxY2JaSThTb093ODlpVzRyd00wT1REa3F1UHFz?=
 =?utf-8?B?VEdHMGpkcFFpcVU1dGdPRDVTcTlac21lVVdrYmVtZXRoNDFGL1B6RzhWVDhm?=
 =?utf-8?B?WG1VbTl2bEp4VUxDampJSlRrZGdZcGljWUdnY0I1ZlpTc3VVQyt3bHdVczBO?=
 =?utf-8?B?cnNGZG1XRnBxUjJKZFdPU0pNSnp4RnlYTnNXUXAydm9UbHhkOGdoV0NoV2Nr?=
 =?utf-8?B?MHVLczBJOWp2ZmRkZHFMU01rRkZteWJ4SmRYSEozWG12ajhZSURSN2gyUW5n?=
 =?utf-8?B?TksybzRBdngxMEwyZHJueHNwcURhQmo3ZjhiRitveXVieG9WWTcwZmdpQnla?=
 =?utf-8?B?VEtyZDQ0QWtKdGVVeWlwbEg0NVJ1UjlvYUpVR2oyNlE1WEx3UXl4dmVJRkg3?=
 =?utf-8?B?WkdWWWxQbW1ESGdvVTQyamxFUkFNZmNJRVFUQmZMeEUvZm1iL1pQTE9EbHRk?=
 =?utf-8?B?WHJDVGN6cW5FY2ZSM1BNb0hOVmFoaUo5NkUvVXlsVFcrWUdKOHpWQ3lmbkJ3?=
 =?utf-8?B?d1JQb3BSWkc5N3NYQllKMzBSZ1JMSEdhK2x6R3FUVWJaV200L214aEZDREh6?=
 =?utf-8?B?c2JIZy80aUJnNWZCTHdTcGxvWFJwOHVLRE9rVEwrMmN3eVV5RzVBanNvVFAx?=
 =?utf-8?B?N3ZSbGhRNDdxV0NHUDkyMjQ0VkVmQW1iU0xqQ1pCcWlsemFkMHNiSnNOUHlm?=
 =?utf-8?B?NXhVWFdNMUtDa2wyeGpKMkJDUms1eTRMM21VU29POHBMOGF1Z3RSaFljV1BN?=
 =?utf-8?B?cHlHNi8zekJ6N29OMVNhSlNuNXFDVUlXVTM1KzBhYWNiVzMrNWJRQm9UeHN5?=
 =?utf-8?B?NnFreWE5a3Z6S2ExamVoc0xDcHpzdDQxNTYxZWd6Y29SbkJCYVdwVVJpQ1Rk?=
 =?utf-8?B?bnUreHVHSlhmcVhablVGRFlINWJtY1JPWE5Cak54dDNjUHVyVkVXMDNPSEFV?=
 =?utf-8?B?eEpGYmJmMnhwdVhLLzVaczMrRlJjWmd4UjRQODQxL2hvYzM5djU5RmFkbTJ6?=
 =?utf-8?B?bVRWNlpKWVBURlpwdFJXOTRMWkpKRjNWQjhzT0VKbHZSNjB5b3hoWVJYbUI1?=
 =?utf-8?B?SWtKVUM4VHF6aUcvMng5eGc3VFlUWWVuekNHWjhPUXdhSUpxdG1JYzdoWDZ2?=
 =?utf-8?B?VzNTVlZIdXh0a0RqVkw0SFVZaVFZL0JxenJrRWJhTm03am1zZ25jRTFJc1N2?=
 =?utf-8?B?Qjhld2J1MktRWUdGMHpEV3hYdG11Y2NDTnRlUGY3L2dhY0U0QTllVWRxTnhI?=
 =?utf-8?B?R3djTm1tZFliTEd2RlUybFF0clB6MmdtU201Y1dWclI5UGFFUnJJYURlcm40?=
 =?utf-8?B?dFNJc0xyeVU4cE1Uam1scHRVSWJaOWJheGw1U1B4N1F4NlFibDZyK2IycGF3?=
 =?utf-8?B?dlErWXB5RC93TlFPNTB5M3hGby9PQmttQk1JOHZrQkp3N05SQ0RpRlJiUGVa?=
 =?utf-8?B?VUF5TVN5VTRlSnFmK0lRR3VyNmIrYjFuR2IvaXpEVUlwbm9BbHBaNUtvWlBk?=
 =?utf-8?B?YmpNdE9HeUZjNnJmK2d6azhuKzJCSXFsaFdOKzNkUnNCem9JZXRubzVnQVpK?=
 =?utf-8?B?aVY1Z2UweW5EVmRCK1ZFVVQ4MjY2VVZFTy9wajJXVlNVdU5xRHVwd3l5Q0tx?=
 =?utf-8?B?V3dybFVTN1lISFRQZkV3T29DRG1LNzhLenVJYytScjQ5aHN6ekhOR0hMU0pL?=
 =?utf-8?B?S1QxUHpmUy9GVW4wbmM5eVB3cTE3azR1eW8xT3ZGNUFzY09CMnNjaFRQZUsw?=
 =?utf-8?B?OFpSN0ZlNFdFSkVNSkJOVE1ieUFtalFJbzdydG1vR1FUS3pjV2RlaS8vWWh4?=
 =?utf-8?B?d2dYdmRBaS9BMnBZb0sxanA1bEh3eEtRdk1tZ3J5SDBQYy9KSnNNbFJFZmlq?=
 =?utf-8?B?S2ZZcVphaGVncElMbVhRWnFLbVVrd0lyS2ZBRWY4UXllTTJSVC9qemdLcmRy?=
 =?utf-8?B?dGcrWHF1ci9zWms0YlhFWElsenRDN2xHdURPdTZJZlZDUnh5eksxZTdOdWZy?=
 =?utf-8?B?QkQxR2Z0ZmVYRUt5a2NkM09wWXNLU3lwU0k1WmwwczFHKzlyU0liQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: c2dcc4e5-b59c-4d27-5047-08df5545ff17
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:12:03.1934
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kJMs+wdQcY7NnMF2Gncai6Ox92DmFL/nFaoASezNS2Z4R/VainzYP68DRqAooCnafFDJJ9B5qNMHVYpwrTrOHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO7P265MB7849

On Fri Dec 4, 2026 at 11:19 PM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
> warning only the first time the condition is true, and it returns the
> condition every time.
>
> Move the body of warn_on! to warn_inner!, which takes the once flag, and
> make warn_on! and warn_on_once! call it.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/bug.rs | 52 ++++++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 48 insertions(+), 4 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 6ca323051dba..b675b0654431 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -153,10 +153,10 @@ macro_rules! warn_flags {
>      };
>  }
> =20
> -/// Report a warning if `cond` is true and return the condition's evalua=
tion result.
> +#[doc(hidden)]
>  #[macro_export]
> -macro_rules! warn_on {
> -    ($cond:expr) =3D> {{
> +macro_rules! warn_inner {

`warn_on_inner` perhaps?

Other than that,

Reviewed-by: Gary Guo <gary@garyguo.net>

> +    ($cond:expr, $once:tt) =3D> {{
>          let cond =3D $cond;
> =20
>          #[cfg(CONFIG_DEBUG_BUGVERBOSE_DETAILED)]
> @@ -165,12 +165,29 @@ macro_rules! warn_on {
>          const COND_STR: &str =3D file!();
> =20
>          if cond {
> -            $crate::warn_flags!(COND_STR, false);
> +            $crate::warn_flags!(COND_STR, $once);
>          }
>          cond
>      }};
>  }
> =20
> +/// Report a warning if `cond` is true and return the condition's evalua=
tion result.
> +#[macro_export]
> +macro_rules! warn_on {
> +    ($cond:expr) =3D> {
> +        $crate::warn_inner!($cond, false)
> +    };
> +}
> +
> +/// Report a warning the first time `cond` is true, and return the condi=
tion's
> +/// evaluation result every time.
> +#[macro_export]
> +macro_rules! warn_on_once {
> +    ($cond:expr) =3D> {
> +        $crate::warn_inner!($cond, true)
> +    };
> +}
> +
>  #[cfg(CONFIG_RUST_BUG_KUNIT_TEST)]
>  #[macros::kunit_tests(rust_kernel_bug)]
>  mod tests {
> @@ -199,4 +216,31 @@ fn test_warn_on() {
> =20
>          assert_eq!(suppressed_count, 1);
>      }
> +
> +    #[test]
> +    fn test_warn_on_once() {
> +        // SAFETY: `kunit_get_current_test()` is always safe to call (it=
 has
> +        // fallbacks for when no KUnit test is running).
> +        let test =3D unsafe { bindings::kunit_get_current_test() };
> +
> +        // SAFETY: This function runs only as a KUnit test case, so `tes=
t` is a
> +        // valid pointer to the running test.
> +        let handle =3D unsafe { bindings::kunit_start_suppress_warning(t=
est) };
> +
> +        // The once behavior is not tested. With the bug table, a suppre=
ssed
> +        // warning does not set `BUGFLAG_DONE`, so a second call is coun=
ted
> +        // again.
> +        assert!(!warn_on_once!(false));
> +        assert!(warn_on_once!(true));
> +
> +        // SAFETY: `kunit_suppressed_warning_count()` accepts any value =
returned by
> +        // `kunit_start_suppress_warning()`.
> +        let suppressed_count =3D unsafe { bindings::kunit_suppressed_war=
ning_count(handle) };
> +
> +        // SAFETY: `test` is valid as above. `kunit_end_suppress_warning=
()` accepts any
> +        // value returned by `kunit_start_suppress_warning()`.
> +        unsafe { bindings::kunit_end_suppress_warning(test, handle) };
> +
> +        assert_eq!(suppressed_count, 1);
> +    }
>  }


