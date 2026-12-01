Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138350;
	b=zoN4Ju2ZGCOTZFD/AKkhtTQ+XTF0OUxsOcRk/AjfQdXmkEAM6L0+Z4bjORSghyrXEyCY
	 5Tpu+KvSojtadUO3qLOSz50tZJeSBvZtAm1DEv17VKqdgUucY6y2SgOKAGD1yJom64bup
	 awoxa3QoolfmHNtaQS3+/katMk1ltMiI4lzvpxuOQLrDKihTJUg7jqkJBNSp+oeyjFNx3
	 uo+BYW79zxzFCvKgV2GvaAJHrw+nLdY+uY2R5Kq7HYgcHeYsGKFu7QXwsXG5Bs6/AXkdd
	 qNzXeyOkgJbFuqMHQi0LcpGJamVlqF9zZButaQPc5OvW2JnJ4sokwPGw55Ezl2JQZig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138350;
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
	bh=TPY28oB7GFms16obZj1l43+tUTA3iY3ygEICLC6I8vc=;
	b=HiVhV84mqbxbbh6xgEoFJV0xVtM3gNCp3Xxs+809mmTuifR9z5XQFeI6RVaTnKgd9idP
	 nMIpCqfql8Kiz+b6drP9jawG4fV5dRkvjxDjBnZdWych0DO5MiIlt8cdMBUoRJH51gY19
	 JK15Di12QyMFQ32KVH1hLJFvRMa11eACjfuqcJwWFRKOk1wVTOiBHeEL12etuzww9k/sI
	 rukBJRT8UEUz/iK29pwaeizc2XeHMs52PmZG3+gPApPyGlANh2utYI9MEe6euKe7CfZfD
	 4qckKTFy0GCOPF0iNh5oI3N3WAOVMcdx6tAIQFTPbdGyy3EzNkrtlPzigQTjplkWHqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=fkHSKOTJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.136
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021136.outbound.protection.outlook.com [52.101.95.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2E2606A331
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 15:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=fkHSKOTJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HLysGe+fSZwXMRGIFzFyXM9uHa5wPhrVDieMW/UmBUrGO+CmEbAZZfyelyCrN4HqtzeFW1FgHjMKisfiCHhulP+ghssCN90CbUwcA8yALAQec9YS1zLBUTByn0brb2IPxvq/JpBwPh+ujMM+7SWCpEzvfGFcXkXomy+/67Yla4ZB74OxsF7qK6t1JklhWXXidduoU/soZTGRj48tv3qHOmgaH6CdzWahXbTwoBys2+fqeUruHH2GLDxCTxK+xokjTxgHoU+mkJDONo2seYdKkkTSKyHS3WIsRnQV5KDClBSCHwXClWFfJ7KdAETevG38T1gPtZOkrxGar7YCfI7GPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TPY28oB7GFms16obZj1l43+tUTA3iY3ygEICLC6I8vc=;
 b=auFG6GHtl8MvlFpyBj3HVu8AqT26zfVxTTkOsWGbjE5ZhteCGdvVPj37CpYik+ViL/sZCHBbu6zpjCgXSgzQpUiDqz3m74FS7vsdwQB0GKKI40lS77z+EkaM8Q4zSszsWVoBAxkrVYP+xBkvyV1ZTDJ8iPTsqzxjjSafmbYTbtDDUs9azn7v60AsxbJixpUJbdlDek5zWmtvqkw6kV+rhf8I1qZUfrHmKZsSO9pteiOjdgbg/kqDbqBzULEgCoByl87ZNEo+a9l6WVv8S8FinDAZ4EadIkm1zMJ34HG/SSaD+FEiXzY3Mq+y5IxMIPhAXNp/qVDtehDDch+0exmtdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TPY28oB7GFms16obZj1l43+tUTA3iY3ygEICLC6I8vc=;
 b=fkHSKOTJsWwkILINtPF87TxT8/5u2+tbS4HCgnMIhycW5ZdL3wWd2u1T+6mOxJ+klqIfjeD5wH5Xcds0a9OWpwuYSTopWTj9vD2zHx0ksuu9IJ53IUa6mb8yMzy+D9En2IY+Wbre5Ls9bkgjYNZ2S5nWSv37x9ZOPSqWxD+RE+k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOVP265MB8630.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4a7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:19:05 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:19:05 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:19:04 +0000
Message-Id: <DN9HWKFH73XE.2QBO5RYJ8IQSO@garyguo.net>
Cc: <ojeda@kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: pin-init: remove `pin_init_internal` from rustdoc
From: "Gary Guo" <gary@garyguo.net>
To: <sashiko-reviews@lists.linux.dev>, "Benno Lossin" <lossin@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261201-dev-init-doc-v1-1-ae25195f7880@garyguo.net>
 <sashiko-outbox-243543@kernel.org>
In-Reply-To: <sashiko-outbox-243543@kernel.org>
X-ClientProxiedBy: LN2PEPF00020274.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::558) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOVP265MB8630:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ed873bc-2f70-4582-8ef5-08df4fbe7000
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|56012099006|10067099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261102130727099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	lBg+JyR+toyuQ8xy49NF7N9sNFWSv5fk4a3E8SRXjlse1sW0/4lFXXvKaz7umchBSoFugniZHGOyPdbp+vqTYvmN1NruxF9UVQrCrj9OeKe05KQR32WhiTM3Vo33OqrynGlsixBGMCPqaiH7xhkWY9Zov/D2qVH0PF7JI3U24zNY6EebLz1BdxSX/6ewtP7XX/3H1Gm3MFbtFFU64gcKwpItiw9pjiEJPomyiP+ppCIAd39bch0VjKl4aZQ//z+uOA6hTDEKjBD7KG1PzmX4GR9aVV1LO7ZfHw4gU78R3tLuzsLJf8eeBJ9ut4D5m+g+2oxdJ/VGAOLZdD52Y78z2z/dKDaSudkBAYWwVp06ZWUl8JP6xWGnEhxLd7kpw5ABViFpHNZQyFk25covoEBkW6ePr7/DF+uEy6GI2jjxbvIC+tnirqpEQ8wCZYWlgnCyn2RdQwYNZprCD5fduAMD2fjjNuSFT3V+sKNTjIeEBU4HdlaP76lToFFWo7+ZqdjCLitjWxzytik2QWtSNC4tZPrRtj0ZarRUgI6vjzz3eLyQITlUB8WfwzwjLqqTCtvi3a1diVBwidJPP1y+kVeL/VT6fOAI5RqbvCW4979/EovmPkcHYoEl8Rc7eHGhPlC3yT7v6Rl7wNv6emgm1YwsRhyjjTxibJHX0Rmwqe8SQ18=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261102130727099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ejNJSDM2QnFraHNBZExwMGdLZjhGeFF2OTRxUDEzNStYazJZQUhwaW1pR2Nn?=
 =?utf-8?B?dlVoZkd1Sm55NC9mbXVSckdQYnVWVUZzeThMbXNsd2JaTTVaV1VXQmYrU25L?=
 =?utf-8?B?b0Z5eDVYbFQ5SEE1bjZsazJYS1BiVXVEM3FQd1crdVY2NkJtTU95bHozbkNK?=
 =?utf-8?B?dnRvQ3EzQzg2MHpxUGVDLzRIL2xvRHN2eFNnT09iemRteHNEOGY2aGxWOFhU?=
 =?utf-8?B?VlVnUXFPeWgxemR3dXhSZ1N0aXRXdmRrZnBMeWVtMCtxVVFJTWdyZFp6Wmtk?=
 =?utf-8?B?aHQ4WGlZdUpNU0R1RTRlMytXTHlzSzlhemFGempVQkNKKytEdUZ3ZVRsZEdX?=
 =?utf-8?B?TEZlYXYrbUQ4Z1JBZUVJUzZSMVAxK1g0eWdjckFNQ2xYNHpJWHF3RFd3NnZr?=
 =?utf-8?B?UTc0YVY5MER3OWgwT01Va0hkUVFiSHg0bXFqb2czMFVkNmNPTk9lUTJZZzdQ?=
 =?utf-8?B?TjdxRWxsWG1LN250dXlvTnVDeHFDei9oemlYckxQQXVQdVU2YnFKNkc3Sk05?=
 =?utf-8?B?RDk0YnExM3RwUVFteFphWGY2WnlIM01CNVE3SlBkRGRqbUR4QmF5Y1Y3T3dE?=
 =?utf-8?B?L1NnVGpqWGd3alE0TFZPUUQzOUc4RGpOVzNrdUdzMVp0RGlHaXRLSjQwR1Nr?=
 =?utf-8?B?bFFBeW1qeDlVUkRzbFlVYmtHd3FubHY1OGJSRjArUmx4ZVFHaVJ0Z1VtL3Jt?=
 =?utf-8?B?QTF6dFg1cGh4enJmOVhyUTdDSVZ0ZjlOSjRISnFaeXBXdk5hSi96blZDS0tL?=
 =?utf-8?B?MlRreVorT1FNUnBLQTFCTlFSRlF5MWtPajFIMDJFQXlsV0xtYjJkOXQ4TmQx?=
 =?utf-8?B?eXVGOTQ1SmJnSzkwWUNiMG5YVU4xdFhnVTA1V1NmeWZCVU9paHNpU3RmdDda?=
 =?utf-8?B?cW1yeFdNcm9jK0FadE82YVk5RkVpTlliZEJzdnE2UHFJaVQ1d09OSmh4aEtY?=
 =?utf-8?B?enZEQkw2YmpGME1PZDdCS1B3Y0tNRnVkbXZnZjRuMUh3WWx4clUwa0sreEhS?=
 =?utf-8?B?YzdMRzdmQTJiaTc2L1g4clBNZURrcHpncjh6bjU5M01uVjZ5K09wYm51ZXdU?=
 =?utf-8?B?S05uWEl4amJ0dnMrMnRjTnZWeU9EUWZnL01qT3VpVVVqdEFvRmNvaUJGZ284?=
 =?utf-8?B?RWRTRVh5YzBucklwcVRWSXE1dTRjN3FvdkVDcjI1T2xjSWpNZHUwbi9qV2hQ?=
 =?utf-8?B?Y1JoQXhaZFR3R3k3Y1J0WVJ3cGpwaVVnSGhadlBWMWRRdUx2SXl3OC9rVmll?=
 =?utf-8?B?c2VUU0RWL1dDa09GZzJncGYwVXZ3aTBVK1Fub21jenZoTHZLWUxOYlVjclBO?=
 =?utf-8?B?SmVnTHY0Z1VLVDAwUTFIRFIyMy9tTVc5blBTcUZ1dXRma210TmRtaUIySUor?=
 =?utf-8?B?d0EzN1hBckVtRituLzNFbEN4ODlpQjlYTTlwR3NvWEdaVDl3enJmMWlsL3Fv?=
 =?utf-8?B?cE81ZlA1bnhtZkVid1IrVDB6aDBOLzlEQmV3dXlTcmlPS290UlVUY1ZlcWFr?=
 =?utf-8?B?YzVHWWVwMTNVSmJNUEUxQUxuVUhLVHJMdTdQUUkwZFloNkwxTTQzeFJJcVcv?=
 =?utf-8?B?WVdSMHV4TDVBTGNnL2VQcncxQkFoekFIMXIzYWRDVHNDb0RnajZwbzRCTGpn?=
 =?utf-8?B?NjV1TXhXczBXU1VUZFVtWEtpa2VPVVNNdXBHeitPdE5TNkJwTmFiSlhBcGRP?=
 =?utf-8?B?ZGx5MGZXVnRGNlN4bW16MWsrNERnOGwzSDBsbmNvVFlrenh1a1NueWtPZkQ4?=
 =?utf-8?B?TEtBMGZrWVRVYlgzU2VCekRIOWVxZWk1NXArMVduZE9Lblk1bWZiTHhYUzI4?=
 =?utf-8?B?T2ZNZUxIa0NkUkR1YWwvKzhtM1BZNnp6Q0E5cGlRdzYyRVI3VDFmMmUzTCsw?=
 =?utf-8?B?UmJ1OU8rQmxWaE9sc2sxUklYYTBOS3c1VitmMUVJS0V3TXpoYkNvSmw2WE9n?=
 =?utf-8?B?cXdnb0hFbSs3NjREOXB3MEhvbnVLNFVKZVlKbkNTV214Q3hYTFdrNVNadzNN?=
 =?utf-8?B?SDk5cDFncWVLdHdkZFNCQ2pwLy93MVMweWV4cWFXUWltQzJxRm9PMUxNY2Vs?=
 =?utf-8?B?c3JsbHNqVzdIOHp1aS9yN1lSdUZtSyt6UzcwcU9oWXZiNXRNQjhqcnNrdUQ3?=
 =?utf-8?B?bWVFUEVzYjVINDE1RlFEL3UyK0pIUTI5T3F4MndJOWFwSXpMbFpOYlBQNzlK?=
 =?utf-8?B?RmliMnFOWWgyNjEwNkFna1c3bWgzNS93aXJ0azUyUGg5WGlKdk82WVcwOEhl?=
 =?utf-8?B?ck1yQ0pETitUcnJLY1lvMERLNS9tMHVycGw3TFVqOFJSc0JsaVdzZzRGZFRP?=
 =?utf-8?B?VnJRaHNNQlZlalhHSG1DZkx3UkYwNFI1b1ovMHB1QlpDOHc4OE1RUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ed873bc-2f70-4582-8ef5-08df4fbe7000
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:19:05.2980
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bhbOQpDXge6tivdSj7Njm5AcDzQun2BcDjWzCo7tgrxnA2AORCQRXWXuMp2eKiUkB/HXHxTZiKvIzhINUU/W8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOVP265MB8630

On Tue Dec 1, 2026 at 3:01 PM GMT, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] rust: unupdated pin_init::pin_init intra-doc links in
>   rust/kernel/sync/
> --
>
> commit f9d343231a3cdd9ae9202fa683bedfb32478a878
> Author: Gary Guo <gary@garyguo.net>
>
> rust: pin-init: remove `pin_init_internal` from rustdoc
>
> This commit removes the rustdoc target for pin_init_internal from
> rust/Makefile and updates intra-doc links to pin_init macros in
> rust/kernel/init.rs to use relative HTML paths to the pin_init crate.
>
>> diff --git a/rust/kernel/init.rs b/rust/kernel/init.rs
>> index a8df7b6a27493..fcd4270542e33 100644
>> --- a/rust/kernel/init.rs
>> +++ b/rust/kernel/init.rs
>> @@ -23,7 +23,7 @@
>>  //!
>>  //! [`Opaque<T>`]: crate::types::Opaque
>>  //! [`Opaque::ffi_init`]: crate::types::Opaque::ffi_init
>> -//! [`pin_init!`]: pin_init::pin_init
>> +//! [`pin_init!`]: ../../pin_init/macro.pin_init.html
>>  //!
>>  //! # Examples
>>  //!
>> @@ -218,7 +218,7 @@ fn init<E>(init: impl Init<T, E>, flags: Flags) -> e=
rror::Result<Self>
>>  /// ```
>>  ///
>>  /// [`Infallible`]: core::convert::Infallible
>> -/// [`init!`]: pin_init::init
>> +/// [`init!`]: ../pin_init/macro.init.html
>>  /// [`try_pin_init!`]: crate::try_pin_init!
>>  /// [`Error`]: crate::error::Error
>>  #[macro_export]
>> @@ -271,7 +271,7 @@ macro_rules! try_init {
>>  /// ```
>>  ///
>>  /// [`Infallible`]: core::convert::Infallible
>> -/// [`pin_init!`]: pin_init::pin_init
>> +/// [`pin_init!`]: ../pin_init/macro.pin_init.html
>>  /// [`Error`]: crate::error::Error
>>  #[macro_export]
>>  macro_rules! try_pin_init {
>
> [Severity: Low]
> Should the intra-doc links to pin_init::pin_init in CondVar
> (rust/kernel/sync/condvar.rs), Mutex (rust/kernel/sync/lock/mutex.rs),
> and SpinLock (rust/kernel/sync/lock/spinlock.rs) also be updated to
> relative HTML paths?  Without that, rustdoc still resolves those links to
> the unrendered pin_init_internal crate instead of
> pin_init/macro.pin_init.html.

Hmm, probably better to do something like

    /// Proper doc-comments
    #[macro_export]
    macro_rules! pin_init {
        ($($args:tt)*) =3D> {
            $crate::__internal::pin_init!($($args)*)
        };
    }

then. Really hope that this could be solved by rustdoc...

Best,
Gary
