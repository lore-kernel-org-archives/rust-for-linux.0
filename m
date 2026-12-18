Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590719;
	b=jpuAuF+TkCevnmH5xbiGfVK97tvDblgXE9uAYJ3iO5F5fjgBBIQf/TMxCBemtvjl9eoy
	 bmmGGWrjCNhJn4KIbiorkc10ouTLBFS+ycftALJEZoig0anM7vtJC30F3cd6zLJcaL78K
	 Xt6OuT+E02q2CWjsKbP6GabY7rTJ7Po/A77juZXIYzMtPaTmeL+kSW5Cwpk6yMyTZOGVX
	 4c6MicXFSHFsXtAjflKw1lcBNCkJk1/KirmsrFa5OGkYfJ9/c9LjCKvWKo1StSX0fPPJQ
	 7QBXu9RqfnckbXqbd/otUa4KpPvrpBTG3ciSdjcncMRfESxwXLzb7XJP/BsCD426dyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590719;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=2A8zUZGwnYLLAMQAkxTxEdyZbkC1Th2dsNls3AhVlog=;
	b=2ky1XeTp9J4o8E9OyYNr2U13VGwmC06xP4WQnu+xOlEwe1ZXXcA0rcQQ+S25c7BakwxC
	 d5UgCFhEPpUUFouqFnl2rLaIMGDbqEqCfFw70io+UHdhfH9Cz1hHsjuPhlE3/j9vxSnYK
	 oeef9n1QkD/vYp4ihYLlZsoyabXN0vlfRQlHywSdcqpV95AyV+HpKNxeIKf8aksvDgTdQ
	 elZA0SIeXnrDPN92plzecs8TjusFfN/L6/cVRZ3nphnwTDwPTBuZtkOAYG+r0Zyu+Lb2o
	 tXkjgZxrsv6G4XH8ELCSmqikfnEAMOBWixSZFwyBr07a0pYXIQzo8lgKGRJyNeJKYrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ualJcQiH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.64
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010064.outbound.protection.outlook.com [52.101.46.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A181D606A331;
	Fri, 18 Dec 2026 10:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A181D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ualJcQiH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L/F2LhFT+bBY7ZzRWmK8sW5RWgGC7w0xRK3JRR9UsCBcOjV4C6yFh6R5IvvpnNUseV/LgvURZc2YAcLtkaHmSCN6zn0CMhUGkR26s3INu8vw0kOLhZp/AMiRRkB9AFbbQyghZCsXBJym8X6kfrZ7ieZZZQYbej1Vb265H/Wfj0x5vWB4WkIyoY/ZdXxZoooA7xKoJlVcO6uH9Cwvskpj57Bg9/+HzhEu+nAWEfHc/EDt5eYEgGfHOIrmvTvFn5FVPOP3+MY4YC46UQfLwO9d+OrJm1pJqnXx9ius2edZN1rxp4vpHS9lc43+OoH/zE83tSYgsgtwRSYCm0MzfIM9Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2A8zUZGwnYLLAMQAkxTxEdyZbkC1Th2dsNls3AhVlog=;
 b=eQ7n3gKtEhqRzJw8aenBwsg2yXpiivpy7dVAUN5apsIWoPQWPusPWqk2hHgkfAoULRBdyJr55ooT/ltqqVst8OBYtQW3YW0ucgtSQtn7zQarCi1Ht079qYujUmHSb59LBlCya13ao7SBoazxyIowX4BVGPjF0QcqlHaO5H/t9XSER+loiRlDrR89nQdupoalbzTp30Qh5jcJZFILM59c8CAI108/3ur0upR2WpPGxxf2ZN4kKAABFp/8TNvjuebKxpW1pIHhkwnsIzvFpaLpo4sCDUe1PYzh3jYe0YsF1S3Dfi04HiLJyDcO8ot0v7FCGVRr8cwbmKfsrvaxbYVtoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2A8zUZGwnYLLAMQAkxTxEdyZbkC1Th2dsNls3AhVlog=;
 b=ualJcQiHOJFPQxagkrxBr1gbB7G62kkvFrtrT9XjO283oZglb9G4LMF2gh86axNQrQV9bqcQODWrRn5Uz6m6rKE9ssNVzjyUWeiu+gOScc9kn9RDxTi4uzR9iQi7/Byy8FDW+4qGqsI9oDtwXqYtOouVtfokDSeQ+KjUUx/MuW9gEXguW4/YO+AQ87T3QoYtaK83XggaAOy51yeWufApM5Vq3cLnNWcanOhSNK87zyF/sMesI6Gbnum41yf38cF4nNedNZ+liw/WDEnueCtfFcZzZd7pIdVy7P0VmmbUvwcvye3GuL5te1HjalbwCy7DhH4O1R+0658u6OmdMAbJSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA6PR12MB835995.namprd12.prod.outlook.com (2603:10b6:208:600::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:45:15 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 10:45:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 19:45:12 +0900
Message-Id: <DNNSQ4TWBST5.27N0F46CYYR8U@nvidia.com>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, <rust-for-linux@vger.kernel.org>,
 "Yury Norov" <yury.norov@gmail.com>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Georgios Androutsopoulos" <georgeandrout13@gmail.com>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] rust: num: Enforce bit-width invariants in
 Bounded::default
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Aayush Khanna" <ayush25khanna@gmail.com>
References: <20261217034809.97544-1-ayush25khanna@gmail.com>
In-Reply-To: <20261217034809.97544-1-ayush25khanna@gmail.com>
X-ClientProxiedBy: TY6P286CA0041.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::18) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA6PR12MB835995:EE_
X-MS-Office365-Filtering-Correlation-Id: 1838f837-e2f0-46c6-3214-08df5cf3ffb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	/u8fJRTfsvYngJJVPbX0qYLBHwk3h8p8R3IC/jDILL6P7sVTiNFbbBLK+I6Cy25QIY4vNBX1aKsLgaANl8paE1/TMGqMK3NijUMCFUMQCGMnU7MOf6ac4c+uDse/ir+hSHkY/Nt/vJ3fXyOI7CG6NCL2EXVKrHb2+K4O1FMEx+O6SNpmImKUe4dGFR81p9X+88lJxhsj4ZZBuCesTdUXbwYxG1pBbSYxi9MTqSKnRT+8nY62yt5CErp1/3dlO7viHWT7hciG/Sh73lbCB2XxlqvLvjuI0Me6HXW+On2nfs1UkmOLYd05AfJMJaFAy7R5tIKBeuqdzBOutdP6wcufanirymfftdJ7ztAwrvjvDSxm44wjVGqIdowXKKtFTkVvSfl/xWWuJWXsgvlbSQZIbUzBZ/7pf2SW0DMOgUr6/7nPaIjJuWeiFziTihwYjXu4QTrKuHzVnspnoBxLki51QQn1C1netnCY0LY8Jfv828D40up9e7e3S24ccVW+KMvM+4bUSGYac98xm6EiWngqp8l2j7oKaSC9sgEc22j5vBP3sftD2qtrfhh2LJ4SgummKtFfu+55MpUXbKBprgDqm6DXzuTR95SwnzibPlRPxRS6QPXU433gfzn6dCvhtJiKrovaan0diKY4sAmotAvhUTsbf2Gv/rzeTbc5BWMhztc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z25BbXVQUWg5STlZRnNkYXBVTzNNZFJxZ2hzaHpIVldhYTI2c0EwczBDRFNj?=
 =?utf-8?B?Z2piYUxzdUJvM3pTWExBd0RQdHRVejVnZExleVliZUlMSjlXNTZhUWtoUUF4?=
 =?utf-8?B?NFBjUytWZ1A2NUpzM2RtUm9YbDZqdHBndW1Yd3Uya2l6UEJPOFZsdEpBa0Qy?=
 =?utf-8?B?aTgrQ281TDY4VDFWMloxQkZ1clF3YkthcjJHMVhPV25pNFRldk9jVjg4SWVE?=
 =?utf-8?B?M1hQMzE3VkVRbEcvTTdmVHZhUHhQaE04RU9yZSsyUi8vbXRnbjVYUzRrbmtJ?=
 =?utf-8?B?eTV6aXROUlVNMU5CQkJic3NyTitLdnFaT2ZZKzg3N2tCSnc0eUxTM1VHei9u?=
 =?utf-8?B?dzhLOXE2QldUQWUrcU1wbytxeGVUWWE3SVFVYzNzc1M3TFJuc0V6R1R5Kzha?=
 =?utf-8?B?TkNuNHE4azRUenpnSVFPUHZkOEQ0ZXd4MVQ5eG0valFtQitJTzZlejBNbzVa?=
 =?utf-8?B?eXNQSTJ6cFk3UVRsVnRSS3E5WmhZSFZucWxaaU40R1dRSWQwQTVsNEVkekR4?=
 =?utf-8?B?SFBKU3dqZlMrOE0rSDVaSXUzN1k2OEhqNEVSbGdnL2FQRXlLOTVKRVNzeXla?=
 =?utf-8?B?V3pjQm5FbUdMdVA2amtDS05peWZWRit3YVE0ODM1RzNaVktha0lSSDY5RklQ?=
 =?utf-8?B?S1dCZmFzMjg5WVVoYkVyQTIyQkRyeU04elgwVUdxckhSbWxibU8zRUJhZ2FP?=
 =?utf-8?B?cy81SmhEQlpwbkhvZFI4ZHhPdXZuc2FoOHNxNFQ5MThPUXliOUsxVnAzZkxV?=
 =?utf-8?B?eHd6bWdtVVM5WTByM3hDVU5BU0gvdGZzTHNOZ0FWQnh0eVN6c2dLOG1Jdkg0?=
 =?utf-8?B?Y0o1REEwVW1zWVNCdGFnSENmQU1HeDZ3aTlVM3dJT3dqaHF5NHArdkU3UlJl?=
 =?utf-8?B?YnYzeFdXQzRjSU1QMy9DWVB6eUZLWnEyQmtTTi9FVWJBY0RyWHRTVGlkYitT?=
 =?utf-8?B?T0xEZmo3OWk0QVluUWdPd2xNUGhtNFZ5bFY5Y01DL1FpNVdyNlJzb21LUllE?=
 =?utf-8?B?QVRvVmovSU1KenhKUkFHZXFFbFpZallYTnRwL2dtV0Q4ZzhnajdjZWVpS01S?=
 =?utf-8?B?ZUtjV2dGK3dJczNaVzcyZ1k1QkdJNExzZVkzRm8vU2tiNlN2MmhEcmlGVTlI?=
 =?utf-8?B?OEVvOXlSZ1luNlFOYWJBK2pJUXQvL1FsSUhYMkRwcnBKTnBiWjdBdG9qTkZQ?=
 =?utf-8?B?K2lCU2poeXlxWTY0RlRtWkNqbG9ncjNpb05nY05kalZoNG1kVEhZNzF0YnBX?=
 =?utf-8?B?UFowZFZlOXNYNC8xN3g1anM1c3YxWkJFY3JlNmkvY1FKdEh3QzF2QVFkYjg2?=
 =?utf-8?B?RjVYUGZTcG12Z3hlSFJBMXNtZS9zZ1g5ZHp1NUJXYUNEbzJ5dzRSeDA3aHBs?=
 =?utf-8?B?T2Y0YU95aWlGMmRycndzT20zVTNZYVhnSXBCUjdaQmhXOXlaejM3WGFxeGxQ?=
 =?utf-8?B?NlJyMWUvb3pJTW9HU3FlVHpMRlkxazZSQjF3RnJEK1ZUQStnU0FCSVAwayti?=
 =?utf-8?B?VERUa2FLREN1QlNENkZsNGdzTWxTS0RxTW1ja3NNVTBCcktGWkJFbVk0UTgr?=
 =?utf-8?B?cEtaRVpzanhJY0pQeXZXWHdFTWFwSDU3eFpBckNRRFNJMTQwN29GQ0JvVDgy?=
 =?utf-8?B?SmVwY3ZxYjlGWHBkQlhkcldmTDBEMEs0NmM4NTJtc1JwckZyQ0FvdjBiWksy?=
 =?utf-8?B?RmhFc2xFeDAraUxpVkwvVE1mNE9Bb0k1RE14VzBzQnpjeWZaK2pDWmQ4QzZV?=
 =?utf-8?B?Y2lCaWJVajZBWFRSdDVZR1VMdzdmNXBralFqWDJqdE4rYWQ4NUYvUHJmenVr?=
 =?utf-8?B?YVQ3UWVwNzROVmNmdzM0WFY2WWNuSnYyMHpYVngyYldlZGZrdCt6a21jeFcw?=
 =?utf-8?B?UTNiVG9SZithZzcvb3E4T3k0Y3M4TzVqMHY4Vkt6RXN2Ky9EdmVEd1hVUDZY?=
 =?utf-8?B?cEdFQlVpQTBzVWk5clNyNFg5SzV4NXQ0Q2hYWk5XNFdMVDVnbGpBUStiMEZO?=
 =?utf-8?B?TUthSTYzMUZPY2l3VGRHcVdNbXBrZXlxSk5sK1EvMUNUNVNHRzYzYXF4bExh?=
 =?utf-8?B?dFZmUE55Tks3dXF5RW8zUHM0bWxIWnBiMXNvT1NZZ3p0MlowSjA4S3k2UXpQ?=
 =?utf-8?B?Z2NNYjRMRURtSGxZL01UKzNDc0lybDRUc1o0THV1a1dmZm16NTJpMjZ0b3B0?=
 =?utf-8?B?Yy9mOWoya2pwR0twMnNseGhmV3pvT3Y5UTFlRzgyUkE2WlcrWmV1bU5yYU5X?=
 =?utf-8?B?djk3cm9vRFV1ZFBkRWczZkFZeW9KcjJpUHoxQmpQNnprOFhwbC94YlFsNldS?=
 =?utf-8?B?RVQ4dE1mNkpZc0piZERoUWRnenFkd3VNQkRJQy8zaG95TVVkSElWRHdsN2R3?=
 =?utf-8?Q?++jyVPterWkBXX92G58EAbyPwhdy4bnIUaYq94Pcad5W8?=
X-MS-Exchange-AntiSpam-MessageData-1: bQ/cNwQBncQ+NQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1838f837-e2f0-46c6-3214-08df5cf3ffb6
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:45:14.8852
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7a9KvMwAwZdZ/t781nQhVS1KG1cnCVj8N18w0tbN+fTe5YH2Kw0+ghNeNyLOwRxtourBiMnRSM5rhookFdZNQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR12MB835995

On Thu Dec 17, 2026 at 12:48 PM JST, Aayush Khanna wrote:
> Bounded<T, N> requires N > 0 and N <=3D T::BITS. __new() enforces both,
> but the derived Default implementation sets the inner value directly
> and skips them. Safe code can therefore build invalid values like
> Bounded::<u8, 0>::default(), and dereferencing one can trigger an
> arithmetic overflow panic or break the type invariants.
>
> Implement Default by calling __new() instead. Invalid bit widths are
> then rejected at build time. The default value of the backing integer
> is zero, which fits in any nonzero number of bits.
>
> Fixes: 01e345e82ec3 ("rust: num: add Bounded integer wrapping type")
> Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1280
> Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>

Added a

  Cc: stable@vger.kernel.org

and pushed into `num-next`, thank you!
