Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950608;
	b=rgr9c5M33ay0ujOHnMcU2FyNBii02LlCF5rdr1JP7xdJ52VoAUdFByv3Q29MeAw4G+qV
	 FCPJsYJA8ByVvzXjUrnn7sLJfAHRhTfZrOMbTFFElr9A9XHWzCt4Q9JfELqbVNCwD0WB5
	 6IAGNByECSmJjW+q82WSlnXoAJI/L1foJPJVjQkr6MO1C4/B4xAicAH1TQCIdb2gMb1CG
	 RnQ5/YerAHF3xtWbL/dppomvjS2w0PLx3l8oy1v5jAVO0wYC6a/aiXCOKy9flO+7J3LEV
	 sD8s4x1dHIJNAHQo9TFCN6gCJO+aqZ8Z4tAWMvKTgqiskzT4T9Kej7/4ZKRQihY6IEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950608;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=LpXyvbt/nMNAIPzvyaNHQkrnIRFW9vR4iOag6Udn1Ho=;
	b=MDJU8bfSPndS3APyTuCHld60lUgVg/+3VGKMTS/XuLfna5qcUhWNzds26NIDYqXPAZkv
	 h5qvLzlE12gc+LQ6E9JmKnldC7qJuOR8yiDb8s1JkOFCBBQl0azep3385YkwNzfbm02N/
	 71mJLKgz82UPwlPTMyWd8Pr/eBR4+fooQkLm0OjhL4cOwDcN6pzMNvYx21LEzP+LLN8Ly
	 q3/Ve+iKYaqwi89D06edvQPuqJ3zYY0fOl+Qx1G7J5D8/n/c3Wc1BThR9dJJmLPb7WrZ5
	 mX5psajRbD89aVulfPBPkhZeIMk5y49ndeC/8lIGudkRAlMyTXgvNP+648iSis4/uWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uj5VaVHU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.62
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012062.outbound.protection.outlook.com [52.101.48.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B0A606A31A;
	Fri, 11 Dec 2026 00:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uj5VaVHU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QAmzDOgYDYCa7KN2bTO/Hh5GnP/PSTrkIPsTDvianRLtXT9odF0tFjuuL3sBqY3TVbp6Cl8AOgZPgiUGhHVaWxwzxR8ZSL6CkSTFXOK14mdzqLlOtZIfLqYqI0zCVMXTo0hyJp5kUdTN+NKFwKfZv+8RKJNTXm5AoOCwOHdCD7Yq4CanZWRD7Zy0t8zbVfqMuI6QxNeaG1Am/yzlhexg3UaFdQOs4bZgDFe3ubbYLZIhT4ZsmM0HyID2mZ7b7+j6bMdulfiIfA8o2cknY07F3PZchBDoDHPdVRjbQ2/oECY7JHMzbgro1D5A8I6b0xaJs3j2vLQcj/YR3JjatnBPRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LpXyvbt/nMNAIPzvyaNHQkrnIRFW9vR4iOag6Udn1Ho=;
 b=hVkxtTv7JOZOLX4coznvG8z2ODfjB4tWvaY10MuqdwX9kfU1W/aWOR7cPNpPNQ+uxlPEwdPeCftvUjPN9ZnatYartT2kxln9kBBRCnk8xme2Y3esn//udOt7m7QvtXiSEuz8ITuEAT4FVpIQe2iVA7bP6GBSFQ+InkXu7/9oaBFZC0yWYOoogRyNgHE3oikAWrwqCj5brbl1GX1y7esiHkq0HJPxPhAjb3BV+UKJn4kvraKUhu8/zCNrrPbNaG5zqh809JEPzaS6U5hnbhfwaBk9BbBH9/Pa5NGDQ6rmEfqeUdWUThv+9A866ZUooDSjVOeP4PQocw4Djkk9/7RLWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LpXyvbt/nMNAIPzvyaNHQkrnIRFW9vR4iOag6Udn1Ho=;
 b=Uj5VaVHUtrZhXTHVqoaUb9oham2JJQZ9Q9r2PB0pooTDbagdqb7MEUS6EV8CHEablWvlhSINwV3l1NF2PelwohX1Kt6AJkKBjwVGbTnG7rmPEMUrHHM6betsiDFrdNQFWTgLkyRp+NxBqIl9U482Xawg1WZ0bJAChXXU5L29nN/mmJVZL78fBbJLzp6bHTau/9ejZ1Ztala/2ivFUC17BPfx0E3mP+qLVmkf3Ecfy5wrEK5fBu7ymcbyZij9sTFdCOSSTucCyFnZDWTKc1ia1K81BF1VD5eFoxBAxmVrJvCQ5AWN0S+toLgUacYf0k98uXT4yDqkiVTzYQ5rLoA5fA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA1PR12MB9467.namprd12.prod.outlook.com (2603:10b6:208:594::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 00:56:43 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 00:56:43 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 09:56:37 +0900
Subject: [PATCH] MAINTAINERS: add tree for the Rust num module
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-num-tree-v1-1-1279b0f807f7@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3bzSXN2SotRU3VQL07TERIvklETDFCWg8oKi1LTMCrBR0bEQfnF
 pUlZqcglIv1JtLQAfTx1ZbAAAAA==
X-Change-ID: 20261211-num-tree-e85faa8cda1d
To: Miguel Ojeda <ojeda@kernel.org>, Yury Norov <yury.norov@gmail.com>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0126.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::7) To PH7PR12MB6858.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA1PR12MB9467:EE_
X-MS-Office365-Filtering-Correlation-Id: 487f2aeb-7edb-427f-0469-08df57219f3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|10070799003|366016|1800799024|23010399003|11063799006|261009223027099003|921020|18002099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XMFNQhvtYXcZxJsLnoqEJdASWhdiRhM05o+IYm5Vguafhpx08psrAOd9sNPDHASfkNoOUYoWL/qxBYej6ikeNhsw21wLXMBKXO2x1fCpg0f/ITDiMJs8nhwZ6KX2AbP2dt5w5/cnizPW5h18SRP6Lz2PDu14FCIYWfsqobJ0npmWBZjBmj8+rPefUdCG6iofPcYvEHXuldHTnOidIAad1IYsoeTYIecfObTZ5ZTcM3xodIOcrbTY1z244Nob/nz8EseZ3LVyJeVJK/RJQARkYCZB3+iocbcLz2WbtXdzSMmRQKtiJz6SsEK+e1X2mbYgdqi3RVxHqyYv71wXnKNgQ85tPJ7sd5qr/xIR/Xhejyfx9B42C7EDfHdLcdkEMDlHjG1ohFTq+ZY/tUnUohgJA4tJ6zykgKxpsXP7vniVs7or3G2CtqUzyXXhNg1WTscRpa5/1fPw4Q+GWg0998825/VAypRox147SGZAp8ojU33zQEGnsRDUfbybMRL7nsNsbGcqRgLpIHtwIWsvtnNgeLhX6nlNP6xZnAkjCJJ2v3LLj8V4ODzmglMCUDbtuaYjsgtB/WbTU/LZFPpUBg28aug29k6qXjiU9RoWg1a4PGwa0yi5vLOwrwoOxXtN+kADHYUBEPqUMlQWBmxtY+BlmNf7nReglLC3jbRlxh/7Jd0riMKEyV2cnJaMgehETHtfFy7zPsC60IW5zOsgyH76nA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB6858.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(921020)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2JrZUswTmJhSjJkSjcxaDhjcWlQTlVCZkhxTVdxWXdmUXA0eHEvaTAxUUM5?=
 =?utf-8?B?blFaZTlNdGgrQVpSaldYT3l2cGo3dkFpM3F2M0hEeHJPTzE0RjMzbi9ObFY3?=
 =?utf-8?B?TkJYUDlRekxPb2pmelU0S0NhcCs0OHFKWEhGTVhDV0tCZDJRZGcyNzFtRkpT?=
 =?utf-8?B?R0ZYU1ZWL0UwalVxVXMrcmpWRi9hVWNvQ2lKUTFPWDl0M1NGR3VjOTdQdnJh?=
 =?utf-8?B?VlVPcEV1ZzUwcUNZeTJ0UlRHQmJTZDByd2RzU2F2ZCtiUUhGQ0tFMTZJM0xp?=
 =?utf-8?B?dDhqOE5hRUpRRDBneFEreTBQbnBCVzZTUlpkcVVEeUxGdmVMcGhLZHZicHg0?=
 =?utf-8?B?UE01VUJXNUUreENTRmxUclRsVWhqcnFtWklCa1FZUDA1WmQ1UmtEejBzV0wr?=
 =?utf-8?B?R00wWUZrZE84QWsvVy9Qb1N1WHJ1bWlUa1FROHRCam9UTW9rT2NVL2R1dGRX?=
 =?utf-8?B?NHBrUlI0aDllbk9SN2hHOHFrVE5COWd2VFpvaFdnazhTeDJZNXVXV2Z3cURV?=
 =?utf-8?B?S0xTcXE4eGN1THRTRWEvb3dDZDdKV3RDYnRNMjRQN2hkMzFPYlU1c2tSMitW?=
 =?utf-8?B?cXpQdkdYa3pSdG5JNkF3UDBEeS96YW5PT1hGekd4TnZXeUFzaGpJOW5jNlYx?=
 =?utf-8?B?a0xkeDdVWVJTbTV0c2ZNUWVRTW05MUZqQUc5Z25KYXFVcXhTQUZBbjgxc1By?=
 =?utf-8?B?d0dSeitWSThBWFRVZkhRNHRad1YvKy8vNFVMZmRPWWpuSzhiQmhZbkdpUHlI?=
 =?utf-8?B?RzE4Yy9ISWx4SExFUkNQc1V4TngwWHVid0thRXNaZ0I5RVRFMzF5L2ExVVNj?=
 =?utf-8?B?SnJHcTA2UkhKU0xtaGY4OVZzc29JZXpEKzVXZmhoeHh6b2NGY0NxcU5wVU1x?=
 =?utf-8?B?b01rQk5ISG1pRWVtbURXL1FYSTJoM0dQMkN0YkxwS2wxQnZsSEhPUE1Melht?=
 =?utf-8?B?clhlcUo1V09wa3lFRy9lM0V6cXNsZzNDMCs3bUoxTXlFVEQ0SWo4NnlKRmkv?=
 =?utf-8?B?dk1qdENKdTU3ZHV3TWFSL2lQcjZKUU5BWnJUUS83QWpIZUZ2b3IydjFPRHF5?=
 =?utf-8?B?NkJ6S29aV3k2NHpmNDRDMjVEYVIxMWliRFIrdGJNalNvdVNJUjBhamljdzZT?=
 =?utf-8?B?WHpEWHFvYk1GSUtJVnJsM2E2Y2t1S3Jod3IyblEvL3dKdW9jNUhEanNoY3Fk?=
 =?utf-8?B?bHBrUndQNnljYWVCTXltRTF4dTRtangrd1BxTmxYMDRTb1ZmazJQZXZLQk1V?=
 =?utf-8?B?OTRDcUJGbUhjbm0zKzQ5SkVWcFFnZW14anVUYVkyaWtQclhEVFlBbVJob1pr?=
 =?utf-8?B?MDRTRHJRNE91YzJ4c29BbXZ0L3l5Q3c1QUFLUUc1K1VZdVFVNTFUakE5aXV1?=
 =?utf-8?B?aTFDUGNxb284UDBBZ3lPZWJwcS9UWGtiU2FtdUNEcmZtUHlzanVIYm5OdDBz?=
 =?utf-8?B?YVFWMUM0Z3hGUDQ4TkNXdm92U0cwZHBSZG1OMUZOR3YzWUErdjA2dXlYM3NN?=
 =?utf-8?B?NUJuSW5tbUh5cnV5ZU9JZ2VhS2NOVTR1TWRQNVNNTXRkRnQvOUNCbnJtYVdt?=
 =?utf-8?B?Qlg2Z0pmT1hZcThSMTBJaDFMY3VNYWVSKzFpQ3JtWkY5T3k1YmVTN2N3MHVq?=
 =?utf-8?B?RmkxQzJBOFl2M0JhS3BNSkFxRWVrSWJkeS8raWtNM3U5Q1phelhWZmxlUksv?=
 =?utf-8?B?T2FJYnFIOElOWEZWYkpqZ25VT1FMa0tWTHA3ZWJaZ24rR3JTaVE4TEdYUjBn?=
 =?utf-8?B?NEdVbXhCN1NDYWRZZmNadStjNWxLWHNMOFRvN2VBMnp6VGNqdWVNcXVIRUVa?=
 =?utf-8?B?VWcxWkllSlF4L0lOcFlmRk1VUWUyVWRPZFE1dmxESkRnZVJHYUxZRXYxcitD?=
 =?utf-8?B?NW00YVEwbURDWSt6bHI2ajdxenkxaGNjNnhDN3ErbGIyY2tQK1dWV2I5ZmEx?=
 =?utf-8?B?SW5hWitHVWpvUCtWdStlNFNDd25icFhpVitzU3I1WUlHUDIvM3FpZmE0clpZ?=
 =?utf-8?B?amF3M1dSRkNRVVBvMjl0U2pzM0hZSVpDMUhNVDIzVzNUdStmT3lqUUxpUDRM?=
 =?utf-8?B?MG5JRlJscTBoNVppbGFiTjZiTFlOWURDL0RvYk8rWldLVGZlZXFLb1lrODRU?=
 =?utf-8?B?eGdCdE1rYjkya1BvYUFwUTFiRXpNWTN6bXQrNW14dVNmTDNiSnQ1N3RKZTkw?=
 =?utf-8?B?VUNVWWxyeGR6SVErRUcrTlNhcE1Jdjg5U2ZlV2UvckV1dWFJSUdFY0xRUUJp?=
 =?utf-8?B?MFRWT29icVBrZW5scjJZcmQ0VUV3TVB5eVVtVUNyOGNmMTVIdFJUMksyZHc2?=
 =?utf-8?B?dnRNWW9pRE1ZVmNIUjJvTG5MeFB3YTFZc1NBUzNtZVZzMWNqRmEzaGtSQnJp?=
 =?utf-8?Q?N89528nZSNNNBCXGRX2HUcbKErL7YSfPdwbmfE7k3Z6i0?=
X-MS-Exchange-AntiSpam-MessageData-1: NS00XC/IzBn9eA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 487f2aeb-7edb-427f-0469-08df57219f3d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 00:56:43.5980
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0+022lrckaBoDNk7AZ9QZrLImQx67qVDQv2qYX6IhxeizVOl1l1IAjfpgwbrBayQqAcWW1gUBbfkhaJxF+2sYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9467

The `num` module now has its own tree.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5f59c08e6f15..3833fcefa1e6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24671,6 +24671,7 @@ M:	Alexandre Courbot <acourbot@nvidia.com>
 R:	Yury Norov <yury.norov@gmail.com>
 L:	rust-for-linux@vger.kernel.org
 S:	Maintained
+T:	git https://github.com/Rust-for-Linux/linux.git num-next
 F:	rust/kernel/num.rs
 F:	rust/kernel/num/
 

---
base-commit: 47af928073f8a29c20925e6a78beabc5b654724e
change-id: 20261211-num-tree-e85faa8cda1d

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

