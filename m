Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349862;
	b=LxRV9TuMZVqfVBQwvh6bMIkXiWODh0deO9TLEgUwOCx1Dt1D+zkBDtVTqgLviuKbHrQP
	 ErDkE39imzR/+hUL0eUvNpr11/dp0aV5fUdWcA7RlKwpDDEYbu7V3S3HKzirTubwy57oD
	 86NAss/wxRKdguOIkcuAhj4PZRbV6yEN9E6J8SggGMXS2wQ5sardlrEq+7JUVbGaHZCNY
	 WAKMlCF+FrS6fhAYikgYdeHIac9GQbvHKvjdxPHzm8l4rxBpZEwQqaN6mdbFkyYXBXbD5
	 4BQRM7vc+cHOPWp6oYy3dzpetaz4/upKAY4WQZUJu1n6Q7P1VvzET4gAqblj1Vz5bsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349862;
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
	bh=Rz7KBhaPYiYma+wHrWs17Cg0LWJGIEC6B823pawYdjo=;
	b=TOpOJlpejRSH3FjPdGEKwndGZ1g/Vbxoln87/3mQwL0JlQoUFVAHYs7Pd9dcAD1vhIE1
	 IXg6W+416PJ88pkoej1hgS12oL7ffPW1i6FYGsgMeirzXzfb7SGgAoanpZ2Vmbd6I3WIc
	 8pyaLr8xPxBTA6xmgAagVqfVT++qbv8U09yNOgNjfGfAC1VaO2ipzbdEvbMqIYzTUXidm
	 sL8fgAR1O5dwcZvZKnVFIKUBJM4UwNcoULhlilreA5KPOLwMnBDo8AS1KJtdbIXOLg3sT
	 Dd9MFPQqSRTEBs8tBZKDUrnU03Z6ddeZxAMEXAuofLpAGKqTE3xJXEWkMWaN00pDYrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WK2Mmvdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.26
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012026.outbound.protection.outlook.com [52.101.53.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F567606A322;
	Fri,  4 Dec 2026 02:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F567606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WK2Mmvdf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qu1mdJV/+XpjCYmz5cLPJCuhIfbIivV9cmW7+sLDJmzP8VcJNuVt0UDtNwOuEHZjANftCnC8k7rTadlwNbrjd4IpHV/asNBUlRzDbR+Iu+0lQbqAp0piLJgJHSCtjzo7sD0m7XwsGgw9vTJAvlVz5jQSVmgVtfFYSlgnK45LQeP/aFRagjWVs3McFVl/FzxzZBbGZslb6cRttEbMgvtV5ZB+RWMV12nES5wtf8cjQ9yPGVeTNTd+ftEb2SCCuZY2XEI/ZezMMoXtXJOGMhusIGR46sncyDdsNXhbInpbnhb/pZuHFCN5eFU+Kniv2sqfJfHjsXXfqTryK+gsS6wq1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rz7KBhaPYiYma+wHrWs17Cg0LWJGIEC6B823pawYdjo=;
 b=PITDuRXLa493TBgin2qKeTeFrD0Ydd1esqw8BRWDF0n4gaBQytM/wuvK4D4ghJexbdrt9gIMHJcD7iwmrk7o2a/blHzUKa0F7aehdLabh5aAZBYEzfwiSWc2bq8CfsW7cCpNfWF9l8+uExXWfnEbf0CMuV8YnSNAUbMxMoZBwhdP3Cry2oeGgu29KI2fz+iyAkIyNi1ODqwtCbQ1zOiE0Duu+C86h3IyOxps58OxPWcwjHpNRuYKg62b3If6U54+ByGxvw8bciDJn4qZ19APaAqEOkwTLftzYH5CfPVc+nrAIRzcHutjz6ib5Xqesdg7nnvSfyBlt8zF7VmoRbvC4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rz7KBhaPYiYma+wHrWs17Cg0LWJGIEC6B823pawYdjo=;
 b=WK2Mmvdf1G36+YOkfKsT5Q+0HMwaGa+45QY+IDPhZgkWuL1GMW5XlGeF4OvAZqeRvTEMevckNNvQy/iic9rR4RdzwS4clQjqrOTPQJ2/oYQGtjx1TAiUiJUSVsJHrWchLfD4ytXXww02BY7Z+nza6mJShVqOP0zB6Mlh+CDn1sU6Ad9LN3nliNLRSo4OaAqNs75KC4WRj3hXD4I1DZBCpGzF2ZLVeIZAU0+f/AFzmh7DSZwTOHWljWBgZ3coAHDCrVSGqlivJjBMQL1ws+T+vkHUUKKkJuNBCFpyL1V0gHQTrIVgDLNCaEQ5sm30PWQnFk/6qss/YlstlB424mdIhw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW4PR12MB6973.namprd12.prod.outlook.com (2603:10b6:303:20a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 02:04:13 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 02:04:13 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 11:04:11 +0900
Message-Id: <DNBKVL3QL7XO.3F5PAQD13SCZH@nvidia.com>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, <a.hindborg@kernel.org>,
 <airlied@gmail.com>, <aliceryhl@google.com>, <bjorn3_gh@protonmail.com>,
 <boqun@kernel.org>, <dakr@kernel.org>, <daniel.almeida@collabora.com>,
 <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
 <rust-for-linux@vger.kernel.org>, <simona@ffwll.ch>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <work@onurozkan.dev>, <yury.norov@gmail.com>
Subject: Re: [PATCH] rust: bitfield: add conversions to Bounded of matching
 width
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Gary Guo" <gary@garyguo.net>
References: <20261127-bitfield-conversions-v1-1-2f0b127c0857@nvidia.com>
 <20261201211840.12778-1-ojeda@kernel.org>
 <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
 <DNAAETZEGJ9W.1YF1X0MD57ITF@garyguo.net>
In-Reply-To: <DNAAETZEGJ9W.1YF1X0MD57ITF@garyguo.net>
X-ClientProxiedBy: TY4P301CA0017.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::18) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW4PR12MB6973:EE_
X-MS-Office365-Filtering-Correlation-Id: 70b37033-1f54-4eda-f858-08df51aae482
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|10070799003|376014|7416014|23010399003|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	XteP49hHtMEOm/TiaOgaTfZNmukEM4rtr5aMvttxSgYgsdL3Ax6vrpqvF0MfI0GWf4HLXf87+CTxQNd8aILdVJLoIDUxSJ6pcUAdAIQf4L0hi65QK1jX8fPNggj23FYFU351ofrfa/qURx6Cfh3buSZeylpPRr0ALYC2rDwgEVYlfTmbaxKkxv703fRB4xFuAQ9tghVtAXkb17Hg+qYGwqe5CiMZOFtbH5G6F+6DqWJowl4zpMfiBYtjImKet6JcevaO7b0ShZJu3i80A2dWQ3jwFC7en6cnaRBTCzEmAPW994lQDcUIT09JtiZZWkJ1dT1DQ8u0yCFlZxQi3cT3CfOjUTKnj/bnZr9Djixd5AyD1Lhpt7dBxGHQtsxlGFrJejX/Lx5i7ClImVf/BfBhwo9y8L0xitl8mMj/OE1Qq60GbibtLp6xFzuhCSnohmslSKIjVX3mjpfP3aOhk4/LjSc3v5ZI0lTWl+1+V30b6kcYSJk17SjDY7laDifPDtQiHrrAxktFPxjmnaMUaJlFA/f7qMWZvy4vx2zYBUMDmLyHHGdwVVejE/ylF/wVrv2oaX0Q1qHcMFdr2/JJWui3OyFfK7dhr9WET1ajkS8NEw19ve3anT5tYPYhBJ1vcfePycnjdolND1At1qjTlwPOmmZzmsjLFbdzHC77GCK3qfo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB6858.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(10070799003)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bU02aWJ5WkszenlKSUQza1YvRUdoeDRPczZxOURZN21MS2tFNVBmQTV4b2oy?=
 =?utf-8?B?MHlkY1VQeERtU243L1cvNktFcFlMVDZueGdGbEF0ZlBuaEFHdEZkN2pHZGc1?=
 =?utf-8?B?VC9vMVhZaGJTMUJzSGdHTGxwSVlnVk85ZmFlUUJuVVdxMkQvRGRCOXNKNE9x?=
 =?utf-8?B?SXJaMkwvdGVlT2xIZS9IeTBGR2RjSkhKcnlBN05IOTlwUGt3c0xVd1RnU1dC?=
 =?utf-8?B?ZlBxOTlHWkZQcjQxaXB0Rk5FNStoWlJvcSt0ME0xODBjVkVjK2RvaHBoNzRk?=
 =?utf-8?B?NEFpcWZMQVhUS3paZzF5NjU3ODdRZGZRT2libUVRV3BSckwyR3lEQ25XUEYw?=
 =?utf-8?B?K2N1Tm8zeUtpL1FYVjM5TkxOY0VFZ0xHS1RoWG5uQlJONzYyQ215Q3E0SFVF?=
 =?utf-8?B?THFONzloOVZqWHA3S2RwUW1TVXNBdFhFaW91c3dHR2VtMjNnUjZwQ1JhdmtW?=
 =?utf-8?B?U2RseWx6MklNNW0wS0pYMGhZNGUyQkNXZnIvZUplQUhrNlRTd01VTEgvVTZT?=
 =?utf-8?B?TXUwWGJCVTFLUTk0RTh2MjNadFAwcmdpU2NORnF0V1R0ZzRrSU1xR2NHdHV1?=
 =?utf-8?B?aXlUOVpMYzg1UVJPeENFdFRvYkhIazRJdFpDQkRuL0EzZjdhaUJhZWtnT2pa?=
 =?utf-8?B?OGRKczlMMWFiRHdKWEV5Q1N1SkdnLzNHdlJOWXVMOERXTVVTQ1V4R09nb1FR?=
 =?utf-8?B?bURzTmJaK1ZldXVxSWo3WUFOdVA1UjBRaG9LaFdlV0hhNFB5Y0t3MlNhN3dH?=
 =?utf-8?B?QXlFWjY0K0ZManU5QkY5d21mUGpVV21jR3EzclpMUTVUWTgyaUhEQlllWkdJ?=
 =?utf-8?B?ZmVQcTN3SUlUcmxqVVFuU3B5Yy9qSk14clkxRVM1ZUdFUEhaV3hNeisvWXdV?=
 =?utf-8?B?SGxOTUsybCtTUXo3VWpyMEczVTkySWhUSVRSVGNqb2VIbVZ0VURxWk1FV3Y2?=
 =?utf-8?B?UzgrYkFnbVJsZHl1WVdYL1N0b2ROYWRiUktMZjBCMDY1TEVUNWloQjNteDFj?=
 =?utf-8?B?Z1hRc0lIU0FtVDdNazdkbno2eWVGZERJTjZNdHVQUHZNb0JDUHA2L3FBbFFG?=
 =?utf-8?B?M3lxWm1sQUVYd2hJK2VSWml0N1J6aGYzd1BaMHExemhzNGlRZUFKbndodzk2?=
 =?utf-8?B?UFhvM1Iwd0xseU43dm1SRWcvem9TWDJzTURiTUc5T01yMUlVRW5TNmNVa2pI?=
 =?utf-8?B?bXVReXRsOWh4M3d1NyswMjF3RTNUai9Dd0lrcGl3dUcwbGFGU2QrdkxiSVhZ?=
 =?utf-8?B?SmFZM1o0YTcvaUNCODN2aFhFRFMraVhJYVJUTXVxRW9IczF1OE8xZ0xHUUMx?=
 =?utf-8?B?cWtBZ0VNN1l0bEtVdzlOVHRLMkFMVzJLYzVZWFlLVVBDVjZnZzkzVVFYalhu?=
 =?utf-8?B?YkM4cVc2Y0IzK04vNUg2UExSRVpJeDhrN3dEWXpyWjF4aGxzMzN0UVVhc25X?=
 =?utf-8?B?aVAxOG56bzNvbXdXTUpKNlZxVU9tV3QzdUFqRVRIZlFkcTVZWVNZK05VdFU5?=
 =?utf-8?B?aWlvME9NS0tJUEhzUGpJd2lqM3FRRlFlelQ4Q3Q2TkxJaUo4WjNBdThxVS8y?=
 =?utf-8?B?bFF0MGdtS3puUUNZWUUvMGYzN0I0NWV5bE9xbmhOVkJoRWZQRjM3Z2J5c09u?=
 =?utf-8?B?b2JjY1hLRGJiejJrZVI2bGtBVWRQWU81QWZUZUsyMVl4aUdYZDlML3VmRExa?=
 =?utf-8?B?NG9zWE9FbWRNU0paMENxSmZZZW55UEJNNzZVekhJeDBLOFhOeVZ6RzZpMlZJ?=
 =?utf-8?B?Y0dYb2NreVdrTGlHWkUyN1gwZFo2NzlMa3VTckdtVDM1UVAwODJKS1htcHlv?=
 =?utf-8?B?QXFSdGxwdVZ3a1RuZXVwTmNDZmdOelFKOWpIYzB5RVZ5NVJsTjJxLzFpRmVw?=
 =?utf-8?B?VXdmWDlJam85VXZHTlppc3UyaHBJcGVQVEFyMjhFOXJvc2I4dytRTUF2ZW96?=
 =?utf-8?B?dkZhTzd5dXFsYVQ5eURjQXQ3alNwY0RVQkFJSjVocGo0bGFJQVAzY0JrSmp6?=
 =?utf-8?B?Q0Z2LzM4czFpTEZuaXkwK1k3bDA5M1dGaVpWZ0kxVnl5QXBKM0l0VmJDMnlk?=
 =?utf-8?B?eDA4QlBxQk9kMVBqc3g2SWI2SUtKRG5TdVBDQ0lLZ1UwVzBZbHNZaFF2Wi9W?=
 =?utf-8?B?TWRZOEJDQUN2OGdBODNqRlI2d1FERW52MlRpQzIwcGMvZkhTSmJPZ0RBOWNO?=
 =?utf-8?B?amlpVzkwRHZhSCswdjQzTUkxeGorekt3dURkci8zVDZlYXF5Wmk4MVNEYWVK?=
 =?utf-8?B?ZDVVRnd4QjUxV1E4SmZwV0Ria2dKV3NWd29vWFhVTEFLK2p0SVRkeDNKNzlj?=
 =?utf-8?B?R3ZmenhTZ1dHMGJDaHpxdFFOaTFLc3lkYUhlaGR6UXlwWVN6U2pwelJ4L0ZR?=
 =?utf-8?Q?GcvUTh6QLzo7NJYkkHa6lNxkq6lfnY+ouSNfJR4hL/gt7?=
X-MS-Exchange-AntiSpam-MessageData-1: ncRLpL4kiNdUSA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70b37033-1f54-4eda-f858-08df51aae482
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:04:13.1809
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SUo4C5dDLUhPAq7nS74O70/KOAAX/pJy7qLv8G7s+xgkZWmX2Xeq+AORuq5HmYu3c55gucqbxuiYjxM0zJMb3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6973

On Wed Dec 2, 2026 at 10:39 PM JST, Gary Guo wrote:
> On Wed Dec 2, 2026 at 12:21 AM GMT, Alexandre Courbot wrote:
>> On Wed Dec 2, 2026 at 6:18 AM JST, Miguel Ojeda wrote:
>>> On Fri, 27 Nov 2026 21:05:40 +0900 Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>>>>
>>>> `From`/`Into` implementations already exist between a bitfield type an=
d
>>>> its storage type, but these are not enough to support nested bitfields=
,
>>>> since every field is a `Bounded`. This resulted in some ad-hoc
>>>> implementations to enable this kind of declaration:
>>>>
>>>>     bitfield! {
>>>>         pub struct Version(u8) {
>>>>             7:4 major;
>>>>             3:0 minor;
>>>>         }
>>>>     }
>>>>
>>>>     bitfield! {
>>>>         pub struct Id(u16) {
>>>>             15:8 vendor;
>>>>             7:0 version =3D> Version;
>>>>         }
>>>>     }
>>>>
>>>> Generate these conversions automatically through the `bitfield!` macro=
,
>>>> as these tend to be useful.
>>>>
>>>> Tyr had such ad-hoc implementations, so remove them to avoid conflicts=
.
>>>>
>>>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>>>
>>> Applied to `rust-next` -- thanks everyone!
>>
>> Note that this is going to create a merge conflict with `drm-rust-next`,
>> some of the Tyr code has been updated concurrently. It's a single one
>> though, and taking "theirs" should solve it, so more trivial than I
>> expected.
>>
>> Which makes me think, there are more patches affecting `num` than I
>> initially expected, would it help if I maintained a tree and sent you
>> PRs, timed to avoid such conflicts when possible?
>
> Do you expect continued traffic on `num`, or it'd quiet down a bit once t=
he
> features are there and users are converted?

Unexpected features seem to keep getting added, but I cannot predict
what the future flow will be. The module is general enough (all things
numeric) that we can expect it to grow further imho.

My proposal is in the interest of making things more efficient/less time
consuming for upstream Rust maintainers, but if the current flow is
deemed to be fine then that works for me as well.
