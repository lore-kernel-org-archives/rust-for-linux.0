Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826519;
	b=ZrZInK9T7TTWqhATxJ66LIfxMPQb59xiqeBeC2Ip1HTlYVq6ehxeV0NpA0acZsR6cJ3o
	 5e/Q4tC/nnTrKHI8raqEIWxy8hKi9qAPspTG0P7Ya+t4dDPGC7aXFLAnjUFqgp4u3274V
	 z1nMkafhyTef+6vfStBrRcE0VRLiRsL7H3dmdx0jvWVknSz1LlhnVIHDqxODIOsY+aPdi
	 T9efmdjc0QeCW4BMu/o+/Wnvc9XiRLnfNknlBRBS7sJtgENq4nJllGQYwdeszqZFkF7Ux
	 haxdga9AhPEsVuic9JsllzSy7CUo4vHhgO8E4izQ/RH79i/EQyFl9/SlL5B0t1xIe2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826519;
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
	bh=3wG85kYo9GPQXsFtTQs4/1ubJOtasv+Gc1nFDP43xzk=;
	b=4iGY/qKmcdf5J5371DUtpzDlM1r27nfZmYQYE6R4EwzDw/6FdNBnOs3z5Rn7KImB5kGm
	 QSgZkhs1GH2si7SeHhF9IrOWVPHYgFH6qVBj6jPgV8g/1kOYYvg7nfWq7ZhIJSnP/J7tW
	 s4Wffi4GQZ7PURdJ6DW5SaepG7DljXZzYH44qkIQq7R/5JBL4kUSJcLgCPkD3wzKHAXI+
	 DgR6+Rxh7+OCSgraQgLRJxY2kTQdqVh7DB3sYA1fJuBwKmUbg/Z9arkF6eFNx/ZwVTElj
	 +xqRJPj74K45FG4RbofBM7dWUuYCBxcSqa7p9FlUPNOKzaHPtcJTPWEHA7HokIjs8dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=QRXli0gC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.89
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020089.outbound.protection.outlook.com [52.101.196.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08FA606A32D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F08FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=QRXli0gC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ttNXN9TZNO3dayOX8l7UeKiPEkxiwUjPz7Z1jZ7DOv8iQyrMISbVTpEP//Ws2vXwe5YSEWynNWaWLk462uU21ZGICE0OcZWEEb9ABOMJ1qgJwA0poUfeQl+w3LOVugXIEMqX6onsSFhmTDIMGvi5GZZW53SkpSP1hb+ro8jvVrE+2M695TDh0JZVXZS0WiejXBx9nbMZgsano1TIds4ZU8uEOcpeilnkvwOEjRdYd+hj+aSGYly8ijpO34FiaxzM++iqMcrBaTMmnvMM6jS581huFs8/iuqBOsN5lg0zSrE0miTX+LtOEVzSL3dzXXA+6gNwwcX4JM6DewXMg7SsYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3wG85kYo9GPQXsFtTQs4/1ubJOtasv+Gc1nFDP43xzk=;
 b=sz7Iq6rqxAa9808rKhkeHSOSCL6emu7Es5akeDoFhkCsQnSPzaZmRzKzMuz+L20jkXzcOMqRrA1mJ7wAYVOsXVMtu9FGWLlGLZsu6sHL1xim0441seXGWF7SccIIPeKHhHrqQJUzc58AVqDmNp9L9Euepdsb5aA5FKrVsnDLhhVto+MqBm3b7ShwYc84bWFasd3arpMhRyNTdZgV0Mvc8ebWJ62xcS/aMEqy8QGDpXOTj/T9HUYyH4MsBI0Cf7lk5C936FXZwnGLFjfgR9xkQLKqXH5ep0jNLq+leL1A7pKuKAyiSa9UQReaK2jwqWsmLY+IfQpXMHc9IVBNrm3DCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3wG85kYo9GPQXsFtTQs4/1ubJOtasv+Gc1nFDP43xzk=;
 b=QRXli0gCpDN2BDpH9KmJPlM4CG22U9FOH803M00oNf8NggB9dAfXVKSBU7nJN1CrfkzkMNofCRVQ46rQ5spMuX7y0+bIX0BUT+9Q6iPDazV82F31Lc+EaqlGqWOaq1W7rhPJ7C3zWktQJWHVwsKP0qIJrf1TLBVnLESfpsTUqYQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO7P265MB7798.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:411::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 14:28:35 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 14:28:35 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 14:28:34 +0000
Message-Id: <DNG9U99Y8UTC.1OMHG1YBLQDMH@garyguo.net>
Cc: <aliceryhl@google.com>, <ojeda@kernel.org>, <a.hindborg@kernel.org>,
 <acourbot@nvidia.com>, <bjorn3_gh@protonmail.com>, <boqun@kernel.org>,
 <dakr@kernel.org>, <daniel.almeida@collabora.com>, <gary@garyguo.net>,
 <lossin@kernel.org>, <mbkchelofficialdev@gmail.com>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <work@onurozkan.dev>,
 <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v4 0/2] rust: bug: support WARN_ON_ONCE()
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "FUJITA Tomonori"
 <tomo@flapping.org>
X-Mailer: aerc 0.22.0
References: <20261208221032.3473486-1-tomo@flapping.org>
 <CANiq72nwo02QVMeMHzivE+GqUbLrWrw0mUSY22qV4U_-4aUkRQ@mail.gmail.com>
In-Reply-To: <CANiq72nwo02QVMeMHzivE+GqUbLrWrw0mUSY22qV4U_-4aUkRQ@mail.gmail.com>
X-ClientProxiedBy: LO4P123CA0026.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::13) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO7P265MB7798:EE_
X-MS-Office365-Filtering-Correlation-Id: cb14f3ad-3b4c-483a-d77b-08df5600b546
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|376014|366016|23010399003|1800799024|22082099003|261026140227099003|10067099003|261022105027099003|261026121527099003|261028144727099003|18002099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	a1IWkcxY7BDV+yU4kAXRtLlFiCw447bydhQIePoVn3tPr6x/MccjfXaOW0GreN1rvDMbVmmwqRsv6bpSmUyzDEGuidF4aE37qPfCMSBkGVW2wYCRixPos5Do3IAj0UeNA6Lx4mcW1JcupKkMk2egyW3JKgEtq69NhbXrQxHyrFKZ9QKvXPbs6mNRSOxwrHkVxs0dua2DpvYp9brfnAf+WgYsL3qV4FXhI6rLI1yXgHQoKr7N6cBhEmyqwySdzogmWlIgy6cfHfCLVi0xsSZsNldf0tj4YataecQ1nJpOcRjqEiMDfWEWpsnytnd+ByGPSODQaWTWy/d8nLUFf9goLJjp4OZhZtSWAMyzVXDQY2z3MGB5KuP/U8hYWCsSur1+1W8YT7ttRha//lMmnObpNdbvhfsB1JKuuTj/4mqg35tP0E8RLTstksnSVkt0C6LcLrdUvBgc7Ebamq6+MEIcHywKBcJnJHvm8wRWyRR5spAjImypwANqYk8bTD6ypqrtI73ENcZKZABRwnT6CZx3DvxcCXNx+Q6N+JGNfRRV1OH30fCdAwyCOhiYIpJ2DybvtxlFwSH4uyBvK2pUwZWwxnuO1+4WQESnG0ZUrzf4HpX44Zr05SEpcjeqyURuAVyHWW2JNMYUeHePgpv4CQ/KB4jAAvVXQESrZGg/EkQzJO8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(366016)(23010399003)(1800799024)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(18002099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OHRqOHVRTVFTcnVrTlBhaXpXNUhlQUo5Z1RZdk9vRWI5aFNIYWlpeVpyNGNl?=
 =?utf-8?B?dW9BN0hCOWVmc1JjVk94L0dwM1RpT3IzVGJpTlpzRmlDaFptVUkzZ2RvbmYw?=
 =?utf-8?B?d2xPUkFBMlArMmN6bzczdGYrb0c2d1hYRGFkaHZ4NENPTWNpYVBiVVZnTk15?=
 =?utf-8?B?aG84RjZFMzBqZXhVQ21LMUYvei9sbFdqNWljbEcyOG5iUFlLbnJjYllJS3hL?=
 =?utf-8?B?S2RGQm5lRzFvTEFSTFhHRzNqZHQ3amRzVk5lUjhZcGhsNWw3bHZ0WHJBcklE?=
 =?utf-8?B?YkJFSmFiSTJmRDh3cGVXL2ttS3VLVzNtd2NOemNIYnE4bTZMeWxtbTJMaGNW?=
 =?utf-8?B?VEJlaVpXUXhyNEdTM25CZkhobktNTnNSdGdhTS9YSkZJTm1WQmdnTTBXaDZO?=
 =?utf-8?B?dmxIKzNKMEVtVFJFcGpsUEMvWGg4Y3FISmNac2VqNGNCQ3RFYVpSdXdnckpa?=
 =?utf-8?B?RUczeUZqcTU0cDc5am4wTGZmVjhnYTRnT0ZsUU9JQmlxWHIwU01PSm43SWxp?=
 =?utf-8?B?NWlnUXNORFlxMlVDOERocjF6QjFRTncrMWs3K0ZrRjY1TVc0MGthVWlCd0Rt?=
 =?utf-8?B?bUt3VVhzZVFYODVncm1qenVnRFNnaUNSOXVkeWVqUWhXMnNxQlRPSkYxbkdL?=
 =?utf-8?B?WFhKejhLcFRNVlNwbGJ0VGhwcW54UGpyTHp3VmxndC9vUDdYQkFzTlE2TTI1?=
 =?utf-8?B?eXhmT1lneGJHTjNyODFKK0x3MWN0S1daaVJGKzZaME5Qb2ZLVTYwQm5qQWFw?=
 =?utf-8?B?RFY4bFhEVW0rbm5yYlVFdURzVkNaVnh0YjJOaVkzMWFpcmo4c1NJUHh3Vmh0?=
 =?utf-8?B?UWhaMllXeHVkejdtM0Vxa0NndXNzRXlwWEJVR0lDTnI5eXFaN3ByRHNXcEoz?=
 =?utf-8?B?WklJN0JJV1F1UkU2OVlCWUxySUlEYXlOQUhBeUV1UUZlSVdMd3E1SEJMN3p2?=
 =?utf-8?B?VTJ6dEVoelRnRCs3V3NKL0RHVjc3T0dQUmdPYmxPbGpQQ0RrNDhLR0ticDY3?=
 =?utf-8?B?ejZBR0NBMllzWVF0UzBYR2dMdGdYaGhiT25ZTVUybzBMT2hmdjVVUHVzTG84?=
 =?utf-8?B?bXE2c2FtUXgyUFVQUnRxL2ZBaWVESGpvUHU2d2pTcEFVZmZMNTJEeVdEdTdB?=
 =?utf-8?B?NGU1VVcwUlBQeWI5ekw0bWtUUzJueFd4c0htOURMYU1sMHYrWFZGd3pWcjFv?=
 =?utf-8?B?VXJJZmlFS1M5cmtzU2l6SEl3VC9KaVgvbkhmdEl2U2RlSDA3RXViY0ZQS3or?=
 =?utf-8?B?OHZmVTN5OU0wUUNkUXQ0aHRDaHV0UkxaZmlXYzBUcXJuaHB3UzMrYTdGeEZL?=
 =?utf-8?B?Mk8veHcvWS9tVFdOdzlHbXFYU0ZVUzBTb2tnTjFLdmFSTU1lVTJWcDZPck9I?=
 =?utf-8?B?eWNBckNFMlkrbWpaMUVHVTUzQTJxaHNMcmh4Rm44Z05kSmFLQThwdGw0SWZ2?=
 =?utf-8?B?dGRsK3dsb2x5QjdGdFY4SWFHOUxvNmh5SWcwMDJvZHc4ajlCeENmSnl2Y05q?=
 =?utf-8?B?RkZNa0ZtN1h1Z2JlbVc5WWNSWjhsbThGRTRrRmQ2dlhHdHphYUtzaE5jN2cx?=
 =?utf-8?B?WHhxMzA4MEVoUHd0czZNR09MeG82MEdKSVMxb283Z1hpanhHakJBSGNvOGZZ?=
 =?utf-8?B?QWNyei9YT1BnWUk3ZHBhUVEzbkhidXdwYjBPWmdZOFlkSVZaWkdNRDJKbThH?=
 =?utf-8?B?U3B0cjBxY1RTS0FEWUtnWXZJclFUYWI2YnVqQXpYa0l5OW5XT2tEOFgrTGlS?=
 =?utf-8?B?VVZEYndhZnZ1RjkzeFBwSVNoRXVGdVlhYjBKUTk4UFIwLzZuMS9VWkl2NjZZ?=
 =?utf-8?B?QW1FOXorQ25XYjB3SDh5Q2dOK2lvS1ZmdEd0bWFJK0tHNWNSZEFXNTkra2pD?=
 =?utf-8?B?RTd1cmJtSEVxSEZjbTE2Nis1cjRtRmRCWk5ianJYOWRIbjk4YlBvNkl4QzJB?=
 =?utf-8?B?b21OSU9YY1pJMk56RHlVdlgvQWtuZUY1R3BvU25NdWFTWWxzSklXaEtRd3JT?=
 =?utf-8?B?NXIzUXpCZFdwaGEwMkNDK3RsanplUDdkUFE1R28vd0xRdXo5bndQSDM5SDhr?=
 =?utf-8?B?MEppbVBnczhhTzVnTHd1STloZzN5YVp4cVloVFAwQ3o2Q0taWDEvNk5RM1Fq?=
 =?utf-8?B?RVdSclpxWUNlN08ycDExeHJOVjlJWEtiVE9OTDV1djJpR1lNdi9nMGxaY0s4?=
 =?utf-8?B?VGZPYXJ0UWhYaEt1a09zRTBRenpoTzVITDlndWwxb3FCRWlTcnN6bVdCNXVF?=
 =?utf-8?B?ZUxtUk02em9xeGxoeWI3Y3J1REFPU2hzdXdZNnpkTy82Wlo1dXpIOWRpQjhY?=
 =?utf-8?B?Q1pRa2gzbGtzbnRXNDFxeVpnaWQrUDFDTXllS1VFMGJaOWdIaEw2UT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: cb14f3ad-3b4c-483a-d77b-08df5600b546
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:28:35.2071
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DLxe/yijUcPewPJIbxdY4pgEEfo6Qi9AKqdh8od6HqSBhEFe+PGF4QlyeiziWjBo4W1mQM8umWQzRzIbnnvfvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO7P265MB7798

On Wed Dec 9, 2026 at 11:54 AM GMT, Miguel Ojeda wrote:
> On Tue, Dec 8, 2026 at 11:10=E2=80=AFPM FUJITA Tomonori <tomo@flapping.or=
g> wrote:
>>
>> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
>> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>>
>> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
>> and a KUnit test.
>
> Applied to `rust-next` -- thanks everyone!
>
> By the way, while testing it I noticed that in x86_64:
>
>     for i in 0..3u32 {
>         let r =3D kernel::warn_on_once!(i < 10);
>         pr_info!("{i} {r}\n");
>     }
>
> warns three times, since the loop gets unrolled. Perhaps we could
> improve that by generating a non-inline function? Something like:
>
>     ($file:expr, true) =3D> {{
>         #[cold]
>         #[inline(never)]
>         fn f() {
>             $crate::warn_flags!($file, true);
>         }
>
>         f();

That'll defeat the purpose of having ASM-based warn_on_once. Perhaps try to=
 just
add `cold_path()` on the failing path and that should prevent unrolling?

I think _once in warn/print is always supposed to be best-effort only, so
printing multiple times isn't a too big deal -- and I think C code has the =
same
issue; with the only guard being `unlikely()` that prevents unrolling by th=
e
compiler.

Best,
Gary

>     }};
>
> Cheers,
> Miguel


