Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911177;
	b=gUJ3wSYkQjsFY1BHaBhnCb7rxBfyd7Qa3Y2dG37JiKXW5LHeaJdZ2gCdNjDgX/BGt0AJ
	 rBIf0pDZwPixRfY+KL4VEagi6r6Fe5sDcUMydzkRkzo9bJ/6Jy/v0PDeUKYZ2mWf2Mtbe
	 lAhNpqil3VD2scTrrcCG92j36Spi7xX2QiQSLg5G6C9ixF7VuTkWZG75BBUfLqUi/0Eqb
	 /eD60fXQU+dTvA2+g2Am2a7RNFCBxtJ7lP9eKlC2eTzcNeDkR16jjJEn2G2KGSxx1b3SM
	 FGZ1HztMjuImnQfo2g/Bb/DDOMNwcjSkSoYOHuvSaySBlAK3PBD1OVaIP9MZ8W6d+Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911177;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=rERtQuOICZx9s580ZNY2aSKwgUjA84HyBs/IMCMIDi4=;
	b=J0y+1ZHijXbbwJwfCie3s/G4P+BcT9YV1C4/l8yt2yHtfKvsZDq9o5L3FpcyUqbczJEN
	 Nc6zW3TUocu99xAdO7n71LyyFhBOHH2OqpsOkbqoUSNM126RSpoxXjg0HsaCB5+5W9Zrt
	 0mjXDNvEGgGzook5Wve3C5TuqdUJ1RmH0YcEhWxIkoTM3AjMpex0SPept83efO0nfShgJ
	 u4F0odK5fDGG2aMLsuFynnvSSTOq3G5OWrBu3mNXxr5kcyb4B6SPl1Sjt+YAWgEjce8rf
	 7VoaFNwCrgaGhYb2Am563/bZ1OEgvs0/PztBp0/q0+3mCIa2W7kDhx/LLtMQwuDIxxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gjn7OyIJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011039.outbound.protection.outlook.com [52.101.52.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0C0606A31A;
	Tue, 22 Dec 2026 03:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gjn7OyIJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XuAeKuKURwXx6CEdCHFd94AsEJgjz+J7BGYxF+fE550wXJPeKkrMV5++SRkgxzN+F+ModOO/0TzHQWu/V8aWDRZcqJNlOniXOQ2bjj1lYIBqrHzJOvmAI1mSjCmbC4yuxZ6+Lv7OFjvQL3Dwn2y9x09JOYbiTVFYi1FKlBirJV4b0S5WW2WXsRT7h/Ozk6i0b9igZNrO0jcvvHn6ZnP+A6i6ubC4Z8pjXGAjJnmJlAKqX6v1DUkv9DRaLfC29IAA+gkr9zuhUKJZEqyXWtKEIO4CddRPwNeuFER9YbG0cL3IDnhUE62wPwruVqJsLnEBkk6qfqjWUj86Apc73156wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rERtQuOICZx9s580ZNY2aSKwgUjA84HyBs/IMCMIDi4=;
 b=xPSgVsZ5OBEDSSbXspcCB5On7dBf8TYyLj//yimGLWGjpZbqMTaR38uvcC5SmRYmR3tGlorTh46z71tQiYOULDquw0IxGJf7KpkjnfLtXUB6FQF+bM/YhTX3GOALEN7v0LOZalhaIH1/Ch3b63gHS/jtjKkQ20YYM2pkpQHRa/9y1KKghkxnCoUntPyl1fHXYlMh7I0eS/jq8YicJhmIqelG0s/qOViJ8zOALhixEJVn2o81ShOACnjoKYAIXCATCQfAzgm+2w+ZvYSQ2cIJKsG6nwu+3dCmvoFlP9JToD3Q6EZ2rqRNLVk1PA2XLpYeVmAGq4JRk8eeWI3FDWj7jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rERtQuOICZx9s580ZNY2aSKwgUjA84HyBs/IMCMIDi4=;
 b=Gjn7OyIJ9Z7wxj5fzy1vIWm6bGem1edYQ/KYAUtjF8Ng8ObBVa9XTSG9WEhrKVfjwmTmJHc52LtNybrLDqR3mK0DdS5OxB6eY/72pMEbaRk0WpHGUrFq+n6TAgjPiiUwYu7X6w/2hLVZsvyxrpCtg335Idq/BC/rpcpfFgTE23dm8T0SO8ptBTZs7HyFaj2Y5PyPPZ3xJqHzcP2LzZH6V4QTRGNMQfxZhZY5G/4xf9002ftKHSXZ3y7taT5chGJ3/M1onDj582eNBL1FJ+JaaTw4Z4UIAXaZdhhCZQlLTKSnN2u61AV/LFHFdLGg4G1bY5WtC+DtLThHeiKqlj4E+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by PH8PR12MB6914.namprd12.prod.outlook.com (2603:10b6:510:1cb::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 03:46:12 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:46:12 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 12:46:08 +0900
Message-Id: <DNQYBGNXYNY4.5K4A4QSHVWN9@nvidia.com>
To: "Miguel Ojeda" <ojeda@kernel.org>
Cc: <a.hindborg@kernel.org>, <abdiel.janulgue@gmail.com>,
 <airlied@gmail.com>, <aliceryhl@google.com>, <apopple@nvidia.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <driver-core@lists.linux.dev>,
 <ecourtney@nvidia.com>, <gary@garyguo.net>, <jhubbard@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
 <nova-gpu@lists.linux.dev>, <robin.murphy@arm.com>,
 <rust-for-linux@vger.kernel.org>, <simona@ffwll.ch>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <ttabi@nvidia.com>, <work@onurozkan.dev>,
 <zhiw@nvidia.com>, "Joshua Liebow-Feeser" <joshlf@google.com>, "Jack Wrenn"
 <jswrenn@google.com>
Subject: Re: [PATCH 3/8] gpu: nova-core: enable
 zerocopy_derive_union_into_bytes
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
 <20261221145024.26126-1-ojeda@kernel.org>
In-Reply-To: <20261221145024.26126-1-ojeda@kernel.org>
X-ClientProxiedBy: TY6P301CA0009.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3be::6) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|PH8PR12MB6914:EE_
X-MS-Office365-Filtering-Correlation-Id: dac3b14d-6ef4-43e8-c048-08df5fde1eff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10070799003|56012099006|4143699003|11063799006|3023799007|22082099003|18002099003|261022105027099003|261028144727099003|261026140227099003|261021135927099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	z8MvXxVoBnkuiq3KyX6yad2G6QZ7LrbKZMp5TFgKzICVD7KLT8c2keT4N1O19MrZQP3S+IfS/MboChf/4Nb2m5UBYwK4ZBvDyXhrWRxvv6S5NppOmAXyFBcuVeX3SZeZZqGy/Zy9pl8OM+LjM2A9+olckYTS6PRUMaFuiqLrFWGDtriIm4/crJltM5eumbcORoqOYrzGbp8tF7p0mcG6WgmCDFPAkyDTx5E7ioA/gROJ/kDojgsjwt0WkbaQD/0oov5n+RX8lWQvvd2mvyd7aSAE3ZeWkxsLmvX5gs3mnHenYbzk+2Oh8Q3nfgGWUWgJvqqFnVH8XiCL3DDfiQ4/EZrvqUK788Cf8KDXUXDHZ/kFaliHgkYjUwbBT3QBF79+NLB+UByFmmOzdOkOM/+44xMd2Jw4udvp873GuwzFvwa9SyfefgrrC2w5TMn3OEczoQirTuYyUGGgw4tXj03WtP1vO0WqcKM9hvLqp7pHq/co1NMTafLbQZm7q/y6fPtVzPNEmHcTFO99BwuEth9XrYdzzn3L03QbzCXLApPfbtIDooaxjs1si5lMUnMqeO2vAVcBCuPc2pSwtdPj4XyOe+HVDeB+yfi/VPNmbk9bhBYsYNWU0627zf+EYo/YI/5I3R3CPPeXNuHoiYR8tdLKMvykFcaQHMqfsfjW2Nh3BAQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10070799003)(56012099006)(4143699003)(11063799006)(3023799007)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021135927099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SlZpQXA2R2N1dExyT2g5aDdnU2VadHZwUUxyOWExT1JWemNRNUZSeUo4OFhy?=
 =?utf-8?B?QVdUSXh3UFQ1VDNhVEM0bDU3S1p5MWlxdHgwRHpZaDA0UHhENzJsYXkwRWk2?=
 =?utf-8?B?dXFDK1NaRnE1UFNqN09ONlJCaThSa1JhMFBBOXJHMlFRRUZGa0wreE9qZHl1?=
 =?utf-8?B?ZDRCVWdNRkNLeUg1OFJEWVNFRjZjeDVhMVdzdWM3aFF2UzZKbDFtYkpqY0k4?=
 =?utf-8?B?RCtmREEzd2twQ2MvTXRWczluY1JoSTkxazl5MGlYVmtkdjVHZloyS0hlT082?=
 =?utf-8?B?Uit1UkRKN3lTQS82dGF4aWxHSkIvaG5vRFlGOW9lMkN2K1ZSdEdzTlJ3OTVB?=
 =?utf-8?B?ZnBrRE0wVXRCOXhqOTI4VTFSVXZudW1iSXlLdXdqMnFFQW9aQis2aFRSeitX?=
 =?utf-8?B?cUwvMWN6S3kwcFRzWFZMcWlTZCt2MEIvOHpqL2pPaFBBekN4U1hKcEdOWjZW?=
 =?utf-8?B?ZVZ5MlpuQjVTV3FYZVM4Z2lSMmN3NGxTRXZ4V2VwUnhtTHU2TkdjRDVZQ2JC?=
 =?utf-8?B?SWwyTVMrcW03bE5mbFhIazB2Z04rRU9qK1pBZkRxbVVVTTV6SXd4dTMyc0Ri?=
 =?utf-8?B?VGdGREVZYjVYVVVjNEFYaVF1T3FHWHhta2krTTBlRWY0enlUeGFvTGljOG1V?=
 =?utf-8?B?WEpOVWVJeE8vUm9QTDVPUW85YklpNk5GVDdhK1Q5SVlvMGwwRjhlcmJ5bGxi?=
 =?utf-8?B?ZUQweGlZRyt2WXk0dGUraWVzVjY3UGhuYVlYMkR4ZXR2RnlKNW9LVEdpUkVl?=
 =?utf-8?B?cGJLWlMraTNIQjA3ZVhlM2M2UURSZEhSb0JRWXNYZXJnMjlZL2FLa3ZTbkpD?=
 =?utf-8?B?ai9Va0owSWJlbEN5V09wL2k1eTM5R0R6dklONTlKcWxwdFNyWXE0cnpETEV1?=
 =?utf-8?B?MEUyMmZhMkJZVXUzTjlENnR6MWgxQ3g0NW5DVnRyTDUwekhOU0ltdFVxUTZG?=
 =?utf-8?B?V05vQm1nbFZwS1lGVHcyK0VzbS9oNEVBYitmb2NrVHRKa2hUUmY2NGRwWTEx?=
 =?utf-8?B?UHh1Lzlrd3FBakFQWWNVa2psMXJobXR4eUI5L1lVNzBWS0Foazh1OXR2cndP?=
 =?utf-8?B?OExFTDM2QXI0QTIrYjRWajI1Qld0TEpyMFNoMElKMUErcjRxN0NpenlCMnEv?=
 =?utf-8?B?VnRaSlh4aUtxR1pSVG9LaWhRY1RqclF0V3k1WDlLMlpXMG1aNjRsb2hZT0dF?=
 =?utf-8?B?YXcvRlJTbWFrV1JielZ4dnRMOW5la0g1OEU5aGVpRUFSYitnOURKRzFldUVS?=
 =?utf-8?B?L05ndUw2a21SckFwWTBDR2NFQW8vU0VXMjFsOUJxazRyZUhINjR0dnpuV3Fw?=
 =?utf-8?B?SnVoc3UyU2xIbnAvL0pySHFNT2MzZUN5N005MGdSeWpzLy9DK0psSzhwME1Y?=
 =?utf-8?B?Ty90T2hZR0ZFdlBxaHpSSEc3Qjg2aEJTQmpmTmVGYWxKQ3VpNCtweUpaQUI4?=
 =?utf-8?B?d0tMWElYWmVXVk5Ic3k2ZHlpRm13bkcrTm9GZzRYL0JSSHZTVVlpVUI0YVhO?=
 =?utf-8?B?bys0dEV4TUFTSEpUbWZJY0t0ZUF6ellUMnpXQXMwOWhyL1NTbjIzd2VnL01G?=
 =?utf-8?B?aDlBMWQraTZLTTNZNUpERVkwMnBjVEw2aVk3eXNEdWJ0NDVMRmQ5elA5NHpo?=
 =?utf-8?B?aHFUWjBab1ZmaXpnSG9oSFhNWlNFdzE2cDBsRWVVT2doYy9OYW1USlp5N3lt?=
 =?utf-8?B?OGtGcUg1M2prN3Q3M0xLRHhTVVB5WmJEVHlLVUdTU2E2WGJFd3BTaXJOMXpa?=
 =?utf-8?B?Q0VkbUQxRTN4NDdGS1F0M0hsNUltSlNVRkRLUCs2UjVTb1pBSmhmZTJ3Qm5E?=
 =?utf-8?B?eVhVQk5KMzl1WERSeW9aWGtiU2UvZGxGT0dWOTFGajlIUW10cExtOHZHOStm?=
 =?utf-8?B?VXVCYkF2a0RMbjlXR3JrNkdVZUpuVlhRYlp1MG9RUVFLbHNMQ0UvdGc4cytV?=
 =?utf-8?B?NmRGUng1cXZkNWxzTnJvUWc0eTVWejRyS2g0d1NRQmg3TFZBRVNzYU43VTds?=
 =?utf-8?B?MVhMb3BteTdLbitaWVgwOTVrR3Bobk1BNkRxbWFFR2FWblF4THN1NDVEWU96?=
 =?utf-8?B?K2g2a1VkN05YTjZhUTNaMktrSzhrbkdDOFRReGlWRFdYTjVGbGNXbGhuVmhC?=
 =?utf-8?B?R3ZZaGxwLzlrRzgrLzlLVmdRa09hSDYySGZXM20zVWVWM2o4eGZPR3I0U0VW?=
 =?utf-8?B?VWRKYkJUOTZpNzBFbUkwaC9UN0dBOHBHQ1lVeEZLQ0ZpZmhUTUxZMmwrWVhN?=
 =?utf-8?B?ZFlUR3NTRWsyMnFkenI0VUthZmpJMHI3YVI1N2hWSG9nblptbTd0d1ozTHlx?=
 =?utf-8?B?SUxLdmlXQnEyMkIwc1ppOGVRRS83aWtNeGUvZy9jeXIxcXc2enYyZEo2Njl3?=
 =?utf-8?Q?SymNmAn4L+fYnAh+yI7UPZ6AXBZ6JryuPHWN8pJoffbAF?=
X-MS-Exchange-AntiSpam-MessageData-1: 407HL6Km1AoFSg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dac3b14d-6ef4-43e8-c048-08df5fde1eff
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:46:11.9958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7mJVxvOPD5JlSoq5eG7lQMmeVAnvujvYnmbSV6v+TRsMbE6UXvGFAz/9CvuMZGtknwb6U+yS8DxO7NcIN09InQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6914

On Mon Dec 21, 2026 at 11:50 PM JST, Miguel Ojeda wrote:
> On Mon, 21 Dec 2026 12:30:07 +0900 Alexandre Courbot <acourbot@nvidia.com=
> wrote:
>>
>> Enabling `zerocopy_derive_union_into_bytes` is the only way to switch
>> these types (and the code using them in Nova) to Zerocopy. The reason
>> why it is not the default is that the rules for unions are not
>> formalized yet, but it is believed to be sound on all current Rust
>> toolchains, and is actually safer than manually implementing the traits
>> since the derive macros at least statically ensure that the types have a
>> safe layout (no padding and variants of equal size).
>
> Cc'ing the `zerocopy` maintainers:
>
> Cc: Joshua Liebow-Feeser <joshlf@google.com>
> Cc: Jack Wrenn <jswrenn@google.com>
>
> We discussed this recently with them, e.g.
>
> Link: https://rust-for-linux.zulipchat.com/#narrow/channel/605308-zerocop=
y/topic/x/near/637500993
>
> as well as in a call.
>
> If we are going to start depending on this anywhere, then we should
> probably mention it to upstream Rust too and consider enabling it
> globally.

I'd advocate for a global enable, the alternative is not using zerocopy
and instead implementing the `transmute` traits manually, which as patch
5 of this series illustrates makes it very easy to not maintain the
required layout constraints (e.g. no implicit padding) that keeps it
safe.

In the meantime, if we could first enable it locally for Nova it would
also prevent new code (notably vGPU support which is getting ripe) from
adding more uses of transmute and thus technical debt.
