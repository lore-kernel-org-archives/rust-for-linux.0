Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905945;
	b=hhPDG1wbF4Uz/0IgEYYmbzhZ1/aB0qq7McR/suIFxxFlCII28j9pPODQUJ/Mr35ytTqD
	 yxvQicsWPFagH9je4RvkQ/jVg1i9amVtouz3PaRpQDNiwDUyk0Kn6/6C47cjcSMevZaZ3
	 U4luHS101eQYsgRoYaaLQxsR1D86uDvqC1+h7LPFmdb0jdkC3SjCWJJnJvY6adJOqdMWP
	 O6nkxa6XZ2WUAVxOil5vL9ffEaaXbEoxyk16qILd0Qu+pvypVhhJBNPTRs7sQKD/KtPLt
	 Q32W11PeiAIw02vQPNoGR6Y4CVo2YGzs4LhNGAF3d6WPa9UuXPlDygQFwN56Fp6lSGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905945;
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
	bh=9u9va1JjUZNFwcAfA1QMzURNm3CXCCFmHuJtTDc4hSw=;
	b=gbGKCX0esBTQkUjND8PM6SCwmGMIs8K/mkifRXXf5LRtTC9HkMDfWeSv+VhbLFhJ4tyE
	 tC5PugFNkXlZph2AyZIip5c7w5QkYu5WNYBMeI80S3U6oaBLoc05/AUG4aXR/i9nVizzR
	 Waaw+N/eyP/S0dFHoGKOFAqGmepoeSdouqg1x9qdh5y30LSe8mMVirXGixFSm7uaj8xu2
	 z6zRgHOt6ZlFLMhfnK1+id1/JCM1FCvmJBKDbqlo10KSYVMi1ax2xFUUNa6yMZqRi2VH1
	 TZYQ57LUF3LLCCLYxwOnRQXtEgh9/jV/aa5XyMYPRUxN5oeuFBsHRnbiMa4gvcTebfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=pK9iAbho;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.84
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021084.outbound.protection.outlook.com [52.101.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B5E606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 12:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=pK9iAbho
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sa4EuYdbYLqUFypG8IrUkqXuCnpt924eoPrvVk1xtphC/jvxS93xwiu8+CIc3wqfikBzQMumCm/keAdi0Ei9mH8e2jG2h6mYB8c6Bt25yqnDN1ypMh3S7NKhkDsorBj3J+iFCwMjY2rj4x0k42Fm3zeEFXRePsu2OsfCsbyx8aM2OZ8+A23jeeFFGcX3iqtjV/GMCy/eLdzgmY5Q6JDcVCjPuMMyqGbIxSc9wTYI+saNUp/8TR7XcH3o1Y/pPScxa8feLC5Ey6qRKgKc5ZcqqwRABO/TFZme4i/hkhR/virznKqzW8s+iDVluKyQ6cVWZxqgSBrNK4MIOJyvboIHJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9u9va1JjUZNFwcAfA1QMzURNm3CXCCFmHuJtTDc4hSw=;
 b=jxtGCDXX+gVEACSHuAyzktZZCHYAfgcbKSaEx0loHiv24KztdwQ9wqnSrXoz40jjuGXj0xn+CCDi+5PWp7+Mse4EM1Q4Ozc/GFAjeJGFNGX8na2nV/3GhDpnZzpkLG7uvP9VfV6pZve3CBFS1K8zZ3O/YbTz+z0TL3NXMGK4GJHl37HnH2+rOid28TG0pEOpe6zlWqeutaNJPcsToEiX13Wh+QWef/Hn0JNPr2/OvANFoLQ9whBolG90kIdmIW3SfE6cBteKQ570frGCKY6MKDhb0w+WJ2HMkzbiKxp3siW+nf1/RuFhL12o6+qazEvdDw2/8pYzeb/Rm6r0EGxOaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9u9va1JjUZNFwcAfA1QMzURNm3CXCCFmHuJtTDc4hSw=;
 b=pK9iAbho6pFoK5TwbNqmYxa7cMOFcgxRHpQI/NMM7lH1tR5b2b4qN0yUJs5YoVRk+jZf4m6Eq7PXF28rYVQ6MvrAokjqbkQgjJ88Ctf+/9G8Z4vnhW32qz+/cCHXVT4b4aC+LylxpGyyEs2gazjNNxszeNi3xN/bQ0McDGjWYfU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB6168.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:182::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 12:32:19 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 12:32:19 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:32:18 +0000
Message-Id: <DNH1ZS7IGU6Y.1I9ACA6S17UXS@garyguo.net>
Cc: <miguel.ojeda.sandonis@gmail.com>, <aliceryhl@google.com>,
 <ojeda@kernel.org>, <a.hindborg@kernel.org>, <acourbot@nvidia.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <lossin@kernel.org>,
 <mbkchelofficialdev@gmail.com>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>,
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v4 0/2] rust: bug: support WARN_ON_ONCE()
From: "Gary Guo" <gary@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261208221032.3473486-1-tomo@flapping.org>
 <CANiq72nwo02QVMeMHzivE+GqUbLrWrw0mUSY22qV4U_-4aUkRQ@mail.gmail.com>
 <DNG9U99Y8UTC.1OMHG1YBLQDMH@garyguo.net>
 <20261210.083157.1122059051737850989.tomo@flapping.org>
In-Reply-To: <20261210.083157.1122059051737850989.tomo@flapping.org>
X-ClientProxiedBy: LO4P123CA0082.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:190::15) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB6168:EE_
X-MS-Office365-Filtering-Correlation-Id: 33a00992-156b-413a-3135-08df56b9a1b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|10070799003|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	dln1AMeqhsTSYQQXc/z+VGnMAh7ZlOGMMRkSQyWOBUTFy+oN2SWH+uw1VuyUwsT0Xzx8x3YPeUT1H2AlIgoQ5VtTYPlz6j10JjxTRvLhRqUJ364bbmZ9cVWssAPBWJNh1trvQtqldPvbiJY+MviOIwNZpnu67mBvDCKWSs3BspZwtHFMDyESy3zYR/ilgznODH89YvcPyAwJ08NCzKTsEz/NUJ/I0tu6KPVdIn2ky9BLcNhc/I/mCpiE9OL86TYh2N+GHHbcitojpGeS1Acn73KImzOTUWgmhnh/4ELxK4syviQhc9QLeIfBxIMDnP+wYzwo37oT9/jad98u328bJGOCBsghlk5YkUy9ePcbdG0V7i+znW1vQLblUITq54sMx1rTyo3AYnvyXIt2DxFagdxbQQDrIfVxjCbT8340q0u4aWoSg/CcWD+SrtY08oTWgzJES21v907iE8oPtkfy2cNLj+O0Pu0euZAYKxZzCr4eVuIw0mxobjTTw9WcdqA3YP3lOQi65iSOX1LCRHC1b66tUfkc1AiVZFSpDTHp/Rp8fEB0hfZA+4NpnIUz81X942bI9aq83pMul1j1n/CLGLFaFuIfTjpQjF6j+dzSbhYdQUhVsnHRtvB7ji2M61iJwwG6a8jN5dybSUn0yNWtXV8jeTqwtirVLLeCs3clQlM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(10070799003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RGh3NG55eVp0OWRzSk5VTmJwb2NPOWdoVmZyTnpIRHRRVU9Nd3hUbnpVd3BQ?=
 =?utf-8?B?cHIvTFM3R0l6QVlFN25mNXAvWm8zdjU5RmxRb0NjOVpPYW1Vcm1zcnFIdVla?=
 =?utf-8?B?ZWxnVzFoZVAvUzBHYUUyUzl4V21iMFFzd1pvSmhMNmRUWmhvalpqVzVZUEZS?=
 =?utf-8?B?QWdDSGZ5OTQxT2ZyV1ZKSGFOUmd5OXViQjNrdDNPTzY0QnN3OGlaZ1dyazh6?=
 =?utf-8?B?bTAra1kzczFqRHFoZkN3cFkyRk9wMHZlTE5wR1JSMGo0WFpROEdhRzZlMDdm?=
 =?utf-8?B?cEFwNDlMUi9MdmZKVWlkQ0hjUE5PbUJwSHJyQkF4YmxpblZBV2pyNy9wNGNa?=
 =?utf-8?B?Ui92YjYrQkFjdktFMkg1YW5ydHFncy9hNnNucGthTFExU21RR1Azd1Q4dWtI?=
 =?utf-8?B?elFwNkRmTm5HT0NSSk5TWjdpV1EzM3BrdjVWYTdDNVAvaVhuMjZNSlVDRk5L?=
 =?utf-8?B?RzZUTmIvcFRORXZva0ZRQzdOQ2JCRjUwSnBwL2g3S2Nubk12L3VUU0RaYzN2?=
 =?utf-8?B?Sm5yLzJ1ODV0dUJrVU5jMlMxVzd5K2ZEdHBUMzI2RnBoaXo5WE9UdEUvVTJY?=
 =?utf-8?B?RDVwblY1Rmdva0QzLzVOaDI2SDdvUFF5cEJuQWYydFJIVklnMUJsWUx5SERa?=
 =?utf-8?B?ZHJqQ1NrNzJkRnM3TGw5QjlQNTZSWEVMQWZoMmNkRWxSZlB5VUxNQUJERHNM?=
 =?utf-8?B?VTZVdTNtblZNa1I5eDk2K0RsUGtqazFNYXQybkYxQ2xWRThjMUNiUDdma0lB?=
 =?utf-8?B?MUhaQS81Z09lSGFnMkRRNjlBQW5ObWJ5TzlUYWxvdXVMeFNjQU1XdmJoQ2Yy?=
 =?utf-8?B?UTh6dlQzQ3M1ZWlodi9vYnhraStmRnlOLzEyb21CTEtFb3VzY3J3aTFuUFhl?=
 =?utf-8?B?aDJyY2FQa2ZqUDNIazE1UWwwT1VvbzAzdmFmWXRJTytTOGxKZk42QXZVaWdw?=
 =?utf-8?B?UFloaFpTK2c1Q1BURW5vckVLMGtMcmlGRXdOdEFwVFI3MFZwS3U0MC8vUk1L?=
 =?utf-8?B?YWszTTRXM2ZFN054dVFONXlZSVdQT2xJWEVRUTFneHlMbk03V1BmMVpldlBY?=
 =?utf-8?B?TkRFNmxHQTlTdFMyNk1LdVpkaWpMc1h2b25BVGtuRE9QOEpVUTVYbG5KWUEx?=
 =?utf-8?B?L0ZOYU9yRm5VcE50UDRIUnhjOWpOa3lSbDh4TVExNXd0RDA3S05ZdTB4cmor?=
 =?utf-8?B?Q0NZaHQ4Vm1VU3lJQXQ2THNDVDBHQzRZSnhTdUxaM01LNkZNTlZYMSs2dllI?=
 =?utf-8?B?UjNKTHFLNzZLYm1wZ0hZT01BWUJSNmJtMjB0VERyQkxzUlNrYmRjZ2kyUk5P?=
 =?utf-8?B?Y0phNVBpMXNlOVRiMi9LM1N1bXo5UUZ6cTFxazVOaFhVUzIrcnRJQWZHS3la?=
 =?utf-8?B?YjdEVGdPWEpUTWRoalBJekNYdzdvdk1Geks5cHFOQVZOVEJ0QU1JMXhkMDFx?=
 =?utf-8?B?V25mMi9ETVg3enU3bXVMNS9zcEpiZWJzQzFqbHRKTUpaZGtmZzBKV2JiKzVT?=
 =?utf-8?B?aWZudHFaRVpuRW56d3BnemUwcG5VZERaMFdSbElaeFNkbXA5RWVCb3hFWlF4?=
 =?utf-8?B?ZEF0VXg1Z2ZmZ012Mm52WnFyaDI3UXhPRW5sNURtRVZzN09FbHg4YmV2UUw4?=
 =?utf-8?B?N0tnL3dFU1VKOUttdmxkVVk4RjkxR2dEajRBdzYrRE40MnNZUEZmMlF5N2Yy?=
 =?utf-8?B?WS9xdkN6elR2RWU1Qk9iOGwyY0JtTytHbkxNTFlERjlkY2U0bGJuaTlxUDNR?=
 =?utf-8?B?SXhrM1BTZlZOc0MyTTVHSFVuYWZuZGlqUzM0RWt0aXJvKzVDbFNiKzVSdkRD?=
 =?utf-8?B?Q1ZOVGRDTWs5TVRWaFF3NU55NXZSNys4ZmtnV1hlR2Z2SVpzRGhGZFpXMEpp?=
 =?utf-8?B?cUUwUGU2VTQ1WWZXZWt2UTJvdmNuem92RTYxWmN1aVJ1OHdpaTFVcnhNYzBJ?=
 =?utf-8?B?OXpkcW4zL3Izc1oyYlpLTXVZUFJTTDFrUGdNMU1zR1BmRDlaTm1YV1FtRXlY?=
 =?utf-8?B?RGZ5N3JRTUJQV05VeDVPeUdpQm1uMHlkaEVQOEVCTmoxaHNwSXhOM080RFRo?=
 =?utf-8?B?bllRVWx6aTlhM1VVN3ErZEhlTWhFMXo5T0IyNFV2L04yWmhFVmY4Y2YyWlhI?=
 =?utf-8?B?TldZdTNwQmxvT3NWOTFJMEUxNytxQ1pQNUNtdk5paXdHMWVzV0RGQUVFSXRY?=
 =?utf-8?B?dHBZalZRendSS1dvOGJUMHZiVHJ4MXEzenN0SDcvN2dIdjlYc3owVFVXMVNJ?=
 =?utf-8?B?UG1oMXFjZnpYQjhIRE1NVlJoN1FxYjlhU0daTmorTDQ0RXpEclZKTUFCWVRa?=
 =?utf-8?B?dlNKUXlwSmkzQjVEUXg0UXo5eStkUDl1SFdPMllLeVpkNXVLT1FxZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 33a00992-156b-413a-3135-08df56b9a1b4
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:32:19.2793
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EQ1fYem+SBDsgbrJuNCuiNCw7O4rG8hEt6XS7zLgJA18MdXuuDC19DKM6IJGbmuCusXVC+f7E6AD3WjJWnm+GQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6168

On Wed Dec 9, 2026 at 11:31 PM GMT, FUJITA Tomonori wrote:
> On Wed, 09 Dec 2026 14:28:34 +0000
> "Gary Guo" <gary@garyguo.net> wrote:
>
>> On Wed Dec 9, 2026 at 11:54 AM GMT, Miguel Ojeda wrote:
>>> On Tue, Dec 8, 2026 at 11:10 PM FUJITA Tomonori <tomo@flapping.org> wro=
te:
>>>>
>>>> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
>>>> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>>>>
>>>> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
>>>> and a KUnit test.
>>>
>>> Applied to `rust-next` -- thanks everyone!
>>>
>>> By the way, while testing it I noticed that in x86_64:
>>>
>>>     for i in 0..3u32 {
>>>         let r =3D kernel::warn_on_once!(i < 10);
>>>         pr_info!("{i} {r}\n");
>>>     }
>>>
>>> warns three times, since the loop gets unrolled. Perhaps we could
>>> improve that by generating a non-inline function? Something like:
>>>
>>>     ($file:expr, true) =3D> {{
>>>         #[cold]
>>>         #[inline(never)]
>>>         fn f() {
>>>             $crate::warn_flags!($file, true);
>>>         }
>>>
>>>         f();
>>=20
>> That'll defeat the purpose of having ASM-based warn_on_once. Perhaps try=
 to just
>> add `cold_path()` on the failing path and that should prevent unrolling?
>
> I tried it. cold_path() does not stop the unrolling in my setup
> (LLVM 20).
>
>> I think _once in warn/print is always supposed to be best-effort only, s=
o
>> printing multiple times isn't a too big deal -- and I think C code has t=
he same
>> issue; with the only guard being `unlikely()` that prevents unrolling by=
 the
>> compiler.
>
> Right, C has the same issue, and unlikely() does not prevent the
> unrolling in my setup either.
>
> Miguel's version warns only once. The change is that the warning
> points to the inner function instead of the caller.
>
> - Before
>   WARNING: [true] drivers/block/rnull/rnull.rs:50 at init_module+0x50/0xf=
f0 [rnull_mod], CPU#0: insmod/9
>
> - After
>   WARNING: [true] drivers/block/rnull/rnull.rs:50 at _RNvNvXCsex9BBqEVn1F=
_5rnullNtB4_13NullBlkModuleNtNtCs2OFc1tBbM2P_6kernel6module13InPlaceModule4=
init1f+0x1/0x10 [rnull_mod], CPU#0: insmod/39
>
> I can send a patch if we want that.

I think the former line is better. If C is also having the same issue we ca=
n
just declare it as working as intended, maybe?

Best,
Gary

