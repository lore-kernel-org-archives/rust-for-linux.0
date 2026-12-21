Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823842;
	b=m2PAzKgcfjZOsd9un2O63tnQ8BHftrbUyyLc5W7pZW3LtDMUmUhv/gnIDuojFrYZjvr+
	 9Kfz2DyTDM2ZLb2jcYbUVP8C8PkY35tavLTtO8xexBvXwYlB76rRXzevFJ3KXwhr/LAXC
	 450M38YlRN/5XpgplE8FXf7k3G9WNl/PcR6ZOeK7v/oTCJL/+moG1fBawxEZ1aQTuVxkN
	 fC8CeDLGbRFpsEkqxlQoYSL9tnxnvJbm1o8ke55PWuqJtjv657vio9CLClKY4ZZhCbyBd
	 tYtT95aqoQbqVuYvfFsNAV78Z77NEbi8JYJRKzBtq+dABZzfKq/JDF2TKBWrMEhLZlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823842;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=fwG84PGH0POrBE+PpjSz4aytCdxoWqEkwXfvV8iqGuY=;
	b=v1Cvqyvron8EC/Kg0ol0E5GmmsqN8o+RsBr+DltdfELqsMChPc31n/co9b337Pdm/vhb
	 UdRFRcv3Vo1UO0QWNGnPFYJ/UtG3K/6nLXoUXOH5K2pthUEauJ91uUCcOf1jdqzAuUOjD
	 cWtTZwkG/jVse/JyIBAdvKyvtMDdBEar+huO6CGmY3ytzWH8r+KR5aM0aayWMeDe6z5CL
	 mvJT/3QrUsTfYPHVpnyPh76U+GLMhlYaY9WF7pVTmxG7APnX1qS/vdmWSFt342rKNgy6I
	 RJXPv30lZ9hDi9qPoxbSmV4cdPWi85Wyk1FQsT2dcQvFhWUm9hjPiPRszeinVHq91wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="DxJja/iY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.24
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010024.outbound.protection.outlook.com [52.101.56.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B549606A332;
	Mon, 21 Dec 2026 03:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B549606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DxJja/iY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iz+lhbbiMp6HsUE4nVB2f1Sd69vDDwobfuP5ZOWrG8mZ16M36/A/31O6+PtCAqnGsn405xIeGkuyFnhVgLHXrlbsvvWrSkBGn+kLWm5SStX70YhvN6k/M7yIyd/4F0xJvpSWC2B2mRLeBSsyvxlvVTl9dzuDh21s1XGtwyEBt1/oANNvKUM3Ko7zEYfmrDWQ92nlO5d4FUN14EDRUVnpWRTadbyS3Q3UKKXScGu97A9n5v2uc6IAF88TTuQCmKQzJnyl52K3+45FwAxbyksZ4eUcBgnG5nYi5juo3pRt7/6d/aWEcrXjne1IBiiu6p2gjHTT3SpLc0SHjU07FQmHxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fwG84PGH0POrBE+PpjSz4aytCdxoWqEkwXfvV8iqGuY=;
 b=KMJO2kDg3I3ybLe+sy3StHV8LgHvKpb3ylp6XQd6G34ROZFljdmKkUrL8XAcAUMJSnLd8m8bBf/hoe9ZFTDXZZi7BUz5zVwQpMVCsi+A0sSwx8s9KC7PKBUXtBylbUGs0YrP6Ovf0U6QAMTe/uufnrcFsmCIrBi7BchfyhfFClUk2C+HexqMDuSbQ3dlHLazZIdZRXzSuB2wCZzwKA9qGBDj7rGIMh7ko4bTMBH1ywV8ZRfRLY1aDEGwB7zZoAUfuMQK1vIDhmkqtCfeteZA/H5OHS9RDC7d6ki0Xsd64ra8VsO1rN11CF2DKHBTfoyDICrhCoJmFgfyBJS5uCSv7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fwG84PGH0POrBE+PpjSz4aytCdxoWqEkwXfvV8iqGuY=;
 b=DxJja/iYIbwN8n8F/JQFUKygyOc9fmYEbCBeFtofk9NwFpfN7HdBKeDXwud6Oqlr6qLW5cl60L0O2rwa09fSYCWTQf+t3vXw0y8ifr16A6ModzRa8A8wyrwBtAPd1GWmhijOZnQiTpzVs0PuvgLY+DsEeZTpJOZtmPnaDaueRFJDKJAk0yfW6nAW8i7D+a12EuuYwOixdlALWI9t687M9mNO+cYKGDHZy5fAlS2CoAMlYWdkNKv4ua0KNvUucq6d1qRykOfhBNQr+WfOxJ+CtOtq5MN/0BM8x2gg5kZa6FIqG+9dd/QxJPmD3TzN9TM0A0XjIcBrXg+ocBjnlGSBOw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:37 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:37 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:12 +0900
Subject: [PATCH 8/8] gpu: nova-core: convert cmdq to use zerocopy
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-8-9d65b236783c@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
In-Reply-To: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0080.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::8) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|BN7PPF9E4583E15:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b21ec0c-0e3b-41c7-78db-08df5f12c7ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|18002099003|22082099003|3023799007|921020|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|261021123027099003|261021135927099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	GiinGR+KkrmkY2ee95Gtjmwbuf9Ryqr6ZEuLcfpj4CQQn5XYsQQX9sOradmI528bTPzTj9XfmB9e0PsF6xVpvdXcJrA1UgC5dxpmeG16+uw4FnvxoUVMVN2tn+ygfQrcNsiJbOsORQdTKK7vLBCRrjjrW7ZZ5mv0fQiCB0stNIQFgwDx7VPrgAFFohITsr20N0398bStOEb/P4oay6LTXQzGdc2RKoxNl1eaVDOZu4N4B8+HlGHN3ZdQrSaa4603UpKcniLuL4KuMwJ89P7PZ2ynljK8vngmRTNfQluJsWC8xkhNE6cirZtR0hzdngFlClaRWRv0fhKQDBpavHFwJAVigvnOdprUXbtHzkMHMqL/8i2ywIiL7HO+RYzupbQ0qeo8707zFZb3vt/prfUpTkxrR/VANh+WGsh0GLHxCpMPcf1LJMsfE/8MhVodD9s1jnvmj2o9tyrSkHtoPzn3CQOKU1LKa6vkwIpQB4eNVaRLlbMVotqS1XPl0RU6fR69XHLVEAgDmkBzInPR35126gl7H710GXg45mHb4EzpaUsy3vB4YLvis4yuoSD5y1AJHVAmYhJhtX4eQDYELVjkaKLS8lGoi/Tc1QAVNCQmdYyovp147ss5TClgJR0d8kpzFITKn2gmdit9zwCdEMEx5TYTRp/6gxK3CmB+2FphvdlpDl66brP/wStM/fyRQ6oU+IsSAwBQUCDBq2Kfclm07w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021135927099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QjNyck5RN05mVzVTejhERGRNR1dUWWNxTjNFYWgwdzFCdnRLSEQ0aUFLeFRZ?=
 =?utf-8?B?Z1U4NFpXeGJscTJ5Q3hjVnJQNkV6MWpOamd3MGJBd0tJQ2RVMGt5cXcrRWxz?=
 =?utf-8?B?aklZdnF0bko5TkhtRllaek4yTXNVNXhlWXVmR1RENXVpVVhPbnBZRDNxTjJz?=
 =?utf-8?B?bTlFSGFCTHFXQWdxTTVBMUY4NFdmazkrNDJ3cnJTMTNXQXZWSGd0TWJkYVFM?=
 =?utf-8?B?bWVqc1BqK0NiQm5iTzJ1RGNTMWVJVmx5RWdWU0NnOWNRd3JvcnJjQ3hKSmh6?=
 =?utf-8?B?ZVNFeEtQbktUQW1xejZ2bE5GVXJmV0FtLzY4a25xZ1g0NGFRN0tpdVJYN2xQ?=
 =?utf-8?B?OTRvOVN0SnlRVElXU2Z3LzNHcmxoN014dTBQQlBxYzlZNVk5QjNRdXhJV1hy?=
 =?utf-8?B?N1YzZ2dCcENDdlV5NXA1UnhDTTVOQzNEUXJkbmNQRnltWFNmajZvcXBTbHU4?=
 =?utf-8?B?RFpVbHlhSUNQSTFlYzNqNXhyZTZtYnR0Qm5hTjJoSUdoTlJVVGpyWUx0WHlJ?=
 =?utf-8?B?YWhibzlpTjBOS1kyQ1JmajlsNmdqV1lSZytsT2Nsa0tWYVR2UUxBZC82MGlB?=
 =?utf-8?B?Rk1MVUN1dEd0OE9HVWQvUko4L0tMWGlkbGt2d3RibmkxNCtDWER4QklDNEMw?=
 =?utf-8?B?MUYycjR4SE02MmpvbWlUcFpuZEFwdTZMQW50a25kL0FZTWV5TVozNVBndWVw?=
 =?utf-8?B?Q3FNT0xMTlRwVklwL2VteTVuaUV0UzJJQWNNeTluU0prWGlMblBaMjEzWkFE?=
 =?utf-8?B?Um4ycHd4NUU2SXRFZ1lTcndVdklxSEFjeXdmK0lWdWU1bDZvcmE3UkZwTUlu?=
 =?utf-8?B?eXk5SjY4WmVBSXQraWNrZXdibmpTQUNyQlRrdkZMQTJqQkFEY1VyNkhzd3dC?=
 =?utf-8?B?L3ZkekRVUis2eWJVdU1vUzg5blU0cVhpWEcvTWNhMTVsaHVXTVdzUWoyRXY3?=
 =?utf-8?B?VC9kTmpVdUQydWZ3Z3R3Zzk0OVVqNU9acXJRWjQxbkxObDY5M2loQW9oUXJW?=
 =?utf-8?B?MWxZNUtTaXgrTHAxeGdjTmE5bnpId0RUczIwVnFhRjBNR2RibkovRlgya1Zl?=
 =?utf-8?B?bXVremRWaXBMdmRhckdFcHhGa2VrL0ZDYi9hcWFsQWVVR2Z4OGpqYjROaG5v?=
 =?utf-8?B?ZENCbUJad3JRNmVnYXVKb3JIOFc5bms3SkdzQmtZRFFXZWlRUzQ0akduaGpa?=
 =?utf-8?B?Uzd6NnJFbnExR3ZyN0pQdk1qMWIxN0UxMHhrUFhGV0dUalBoUEdCQytEQ0dS?=
 =?utf-8?B?S3pRemI5b0d1MlEza0pYSWoyUC9RMjVTcDFFT3c3cHBlbnduZm80Qkp5Vjd6?=
 =?utf-8?B?Z2Q2cmc3VFR4NWlFYXFTQ3BpZzlpL0djb2pCQ2JCbGh6amg2bHpTK2pGUzJr?=
 =?utf-8?B?RDV4MDAxTFJFVS8ycVpxRG53U2tnN1poR21sU3IyeG51MTMwNHdCcXlodUVo?=
 =?utf-8?B?QXlsKzQzMFZWYnZ1TVNBT1o3U2tGekpENjZHUmRKTW0rK29UUmlXeDY0SlNQ?=
 =?utf-8?B?cUplVVQ3czliUlZJeHo0U3hKamp2VnViUUhnRUR0N0pYbUU3RTE1Y3czUEdD?=
 =?utf-8?B?cmtFQnFXK2g5Y1lYVnpkVSt5QjRJUkFjYlAxNWpGWTBvNlFGM3c4bTNCSWlK?=
 =?utf-8?B?YnRwbDdiVkFmeERUWGdNc1UvNTFaZHBldkh5QnlBa2FVL3F2VmtrZXlZUkkv?=
 =?utf-8?B?WmU1REc5VlBWQ1oxS3kvaURIV1RQMDhxTEJWYXlSdlBnYWp0T2M0OGtVUlE0?=
 =?utf-8?B?SzJEL29KOEJvcVZkM1dUblFZekNsbEJKeGc1M2lKaC9LL2pWdDluWUtrWXd2?=
 =?utf-8?B?bzY1Tk85ZUZCZ09UODhyVDRxVlBwZXNYVnhJTHEvZWVaL2syd2hNeldIQjlk?=
 =?utf-8?B?WG04U1hnbnNldVVZU2tXM05Id09aUXQ1eVc1YlJwenpLRG5iR3Y4R2JzRVM2?=
 =?utf-8?B?SHpKSmRSZDVxTy81RUllU09QMDR1V0dVNDVsdStaWVd2bnVCbkxGK1ZGdTlV?=
 =?utf-8?B?dkQ1b3prL3p6OWwzWTk0SDh3VHpLbVcycVNNb2h5UHgzaVJYK1hOTG9QV2xC?=
 =?utf-8?B?L2Zrd1dBcko3Ry9FU2R0QkUvNWpXVC9rZXhsbTZPc0xEbVB6anNqTnp0VGNt?=
 =?utf-8?B?TFV4bUQ2NkdZditYemw2UHI5Z056VEJjQzlkdkdGdW9TdVpOdGNnZlVVVldW?=
 =?utf-8?B?UWZtODBDYjZDcjlET0ppOXd5Zm5DYlE5cTRwZ0xNME0xWlgzSm92d2g1dlZt?=
 =?utf-8?B?MVZHV2hCTlpkL0NQOE9ldExGaXZRWEVRZkw2K3FiT0FvTlM4enB4cFJ6aUs1?=
 =?utf-8?B?YVdBbkg3a0VVdDhHK2NKaGh5Ums2aWJvWHdtN2FOam9WU3BlS3g1c0hRWGFl?=
 =?utf-8?Q?rWzV/qOWnhg7wZWFB0oYMaazfyegSqBjw4+9LNIkvZkz7?=
X-MS-Exchange-AntiSpam-MessageData-1: qWukqRVGWVfg7Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b21ec0c-0e3b-41c7-78db-08df5f12c7ba
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:37.5849
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pny27o4/IKhazUxH2e3Uvvb+CsuroQRy+7/pyYnlaaTFMOnton5qPLAse/qnpogDpFr3ItPWbohPomTFREkuRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

Now that the bindings include the required zerocopy derives, convert the
remaining command queue types to use zerocopy instead of the
`kernel::transmute` module.

The `kernel::transmute` traits are not used anymore, so remove their
implementing blocks.

This removes 18 unsafe implementations.

Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs                  | 14 ------
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs              | 16 +++----
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs              | 23 ++++-----
 drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs | 13 +-----
 drivers/gpu/nova-core/gsp/fw.rs                    | 54 ++--------------------
 5 files changed, 24 insertions(+), 96 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index c6b36876a1b7..e876d78fb6ae 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -35,16 +35,10 @@
         Instant,
         Monotonic, //
     },
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    },
 };
 
 use pin_init::pin_init_scope;
 
-use zerocopy::FromBytes as _;
-
 use crate::{
     driver::Bar0,
     gsp::{
@@ -142,14 +136,6 @@ impl GspMem {
     const PTE_ARRAY_SIZE: usize = GSP_PAGE_SIZE / size_of::<u64>();
 }
 
-// SAFETY: These structs don't meet the no-padding requirements of AsBytes but
-// that is not a problem because they are not used outside the kernel.
-unsafe impl AsBytes for GspMem {}
-
-// SAFETY: These structs don't meet the no-padding requirements of FromBytes but
-// that is not a problem because they are not used outside the kernel.
-unsafe impl FromBytes for GspMem {}
-
 /// Shared GSP queue memory and BAR0 pointer state.
 ///
 /// Queue pointers are monotonic `u32` element counters (empty when equal, full when differing by
diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index ef1684ad0271..05eb35174d93 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -8,13 +8,11 @@
 use kernel::{
     device,
     prelude::*,
-    time::Delta,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    },
+    time::Delta, //
 };
 
+use zerocopy::KnownLayout;
+
 use crate::{
     gsp::{
         cmdq::{
@@ -59,7 +57,7 @@ pub(crate) trait CommandToGsp {
 
     /// Type generated by [`CommandToGsp::init`], to be written into the command queue buffer right
     /// after the GMC API header.
-    type Command: FromBytes + AsBytes;
+    type Command: FromBytes + IntoBytes + KnownLayout;
 
     /// Type of the reply expected from the GSP. Can be [`NoReply`] for commands that don't have a
     /// reply, or `()` for commands that only expect a status code without a reply payload.
@@ -141,8 +139,8 @@ fn write(&self, dev: &device::Device, seq: u32, dst: &mut GspCommand<'_>) -> Res
         // above, the queue element header, the GMC API header and the command header together are
         // guaranteed to fit entirely into a single page, so it's ok to only look at
         // `dst.contents.0` here.
-        let (header, contents) = GmcApiHeader::from_bytes_mut_prefix(dst.contents.0).ok_or(EIO)?;
-        let (cmd, payload_1) = C::Command::from_bytes_mut_prefix(contents).ok_or(EIO)?;
+        let (header, contents) = GmcApiHeader::mut_from_prefix(dst.contents.0).map_err(|_| EIO)?;
+        let (cmd, payload_1) = C::Command::mut_from_prefix(contents).map_err(|_| EIO)?;
         let header_init =
             GmcApiHeader::init(C::COMMAND, u64::from(seq), payload_size, C::MAX_REPLY_SIZE);
         // SAFETY: `header` is a valid reference, and is not touched if the initializer fails.
@@ -229,7 +227,7 @@ pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<Gmc
         // Per the `static_assert!` above, the queue element header and the GMC API header together
         // are guaranteed to fit entirely into a single page, so it's ok to only look at `slice_1`
         // here.
-        let (gmc_header, slice_1) = GmcApiHeader::from_bytes_prefix(slice_1).ok_or(EIO)?;
+        let (gmc_header, slice_1) = GmcApiHeader::ref_from_prefix(slice_1).map_err(|_| EIO)?;
         let payload_size = gmc_header.payload_size();
 
         dev_dbg!(
diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
index ffe8b950c1d9..200b4b5d9693 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
@@ -7,11 +7,12 @@
 
 use kernel::{
     device,
-    prelude::*,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    },
+    prelude::*, //
+};
+
+use zerocopy::{
+    Immutable,
+    KnownLayout, //
 };
 
 use continuation::SplitState;
@@ -55,7 +56,7 @@ pub(crate) trait CommandToGsp {
     const FUNCTION: MsgFunction;
 
     /// Type generated by [`CommandToGsp::init`], to be written into the command queue buffer.
-    type Command: FromBytes + AsBytes;
+    type Command: FromBytes + IntoBytes + KnownLayout;
 
     /// Type of the reply expected from the GSP, or [`NoReply`] for commands that don't
     /// have a reply.
@@ -125,8 +126,8 @@ fn write(&self, dev: &device::Device, seq: u32, dst: &mut GspCommand<'_>) -> Res
         // the RPC header and the command header together are guaranteed to fit entirely into a
         // single page, so it's ok to only look at `dst.contents.0` here.
         let (rpc_header, contents) =
-            RpcMessageHeader::from_bytes_mut_prefix(dst.contents.0).ok_or(EIO)?;
-        let (cmd, payload_1) = M::Command::from_bytes_mut_prefix(contents).ok_or(EIO)?;
+            RpcMessageHeader::mut_from_prefix(dst.contents.0).map_err(|_| EIO)?;
+        let (cmd, payload_1) = M::Command::mut_from_prefix(contents).map_err(|_| EIO)?;
         let rpc_header_init = RpcMessageHeader::init(size_in_bytes, M::FUNCTION);
         // SAFETY: `rpc_header` is a valid reference, and is not touched if the initializer fails.
         unsafe {
@@ -170,7 +171,7 @@ pub(crate) trait MessageFromGsp: Sized {
     type InitError;
 
     /// Type containing the raw message to be read from the message queue.
-    type Message: FromBytes;
+    type Message: FromBytes + Immutable + KnownLayout;
 
     /// Method reading the message from the message queue and returning it.
     ///
@@ -207,7 +208,7 @@ pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<Rpc
 
         // The queue element header and the RPC header together are guaranteed to fit entirely
         // into a single page, so it's ok to only look at `slice_1` here.
-        let (rpc_header, slice_1) = RpcMessageHeader::from_bytes_prefix(slice_1).ok_or(EIO)?;
+        let (rpc_header, slice_1) = RpcMessageHeader::ref_from_prefix(slice_1).map_err(|_| EIO)?;
         let payload_length = rpc_header.rpc_length();
 
         dev_dbg!(
@@ -384,7 +385,7 @@ fn await_rpc_msg<M: MessageFromGsp>(&mut self) -> Result<M>
             let function = rpc_message.header.function();
             if matches!(function, Ok(f) if f == M::FUNCTION) {
                 let (cmd, contents_1) =
-                    M::Message::from_bytes_prefix(rpc_message.contents.0).ok_or(EIO)?;
+                    M::Message::ref_from_prefix(rpc_message.contents.0).map_err(|_| EIO)?;
                 let mut sbuffer = SBufferIter::new_reader([contents_1, rpc_message.contents.1]);
 
                 M::read(cmd, &mut sbuffer)
diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs b/drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs
index c4e169429969..985ec0ce71d3 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs
@@ -175,22 +175,13 @@ fn init_variable_payload(
 mod tests {
     use super::*;
 
-    use kernel::transmute::{
-        AsBytes,
-        FromBytes, //
-    };
+    use zerocopy_derive::KnownLayout;
 
     /// Non-zero-sized command header for testing.
     #[repr(C)]
-    #[derive(Clone, Copy, Zeroable)]
+    #[derive(Clone, Copy, Zeroable, FromBytes, IntoBytes, KnownLayout)]
     struct TestHeader([u8; 64]);
 
-    // SAFETY: `TestHeader` is a plain array of bytes for which all bit patterns are valid.
-    unsafe impl FromBytes for TestHeader {}
-
-    // SAFETY: `TestHeader` is a plain array of bytes for which all bit patterns are valid.
-    unsafe impl AsBytes for TestHeader {}
-
     struct TestPayload {
         data: KVVec<u8>,
     }
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 47e08ea66b1f..d336bc4cd0d3 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -22,10 +22,6 @@
         KnownSize, //
     },
     sizes::SizeConstants,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    },
 };
 
 use zerocopy_derive::{
@@ -127,13 +123,6 @@ pub(crate) struct GspFwWprMeta {
     inner: bindings::GspFwWprMeta,
 }
 
-// SAFETY: Padding is explicit and does not contain uninitialized data.
-unsafe impl AsBytes for GspFwWprMeta {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for GspFwWprMeta {}
-
 type GspFwWprMetaBootResumeInfo = bindings::GspFwWprMeta__bindgen_ty_1;
 type GspFwWprMetaBootInfo = bindings::GspFwWprMeta__bindgen_ty_1__bindgen_ty_1;
 
@@ -340,15 +329,8 @@ pub(crate) struct LibosMemoryRegionInitArgument {
     inner: bindings::LibosMemoryRegionInitArgument,
 }
 
-// SAFETY: Padding is explicit and does not contain uninitialized data.
-unsafe impl AsBytes for LibosMemoryRegionInitArgument {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for LibosMemoryRegionInitArgument {}
-
 impl LibosMemoryRegionInitArgument {
-    pub(crate) fn new<'a, A: AsBytes + FromBytes + KnownSize + ?Sized>(
+    pub(crate) fn new<'a, A: IntoBytes + FromBytes + KnownSize + ?Sized>(
         name: &'static str,
         obj: &'a Coherent<'_, A>,
     ) -> impl Init<Self> + 'a {
@@ -405,9 +387,6 @@ pub(crate) fn new() -> Self {
     }
 }
 
-// SAFETY: Padding is explicit and does not contain uninitialized data.
-unsafe impl AsBytes for MsgqTxHeader {}
-
 bitfield! {
     struct MsgHeaderVersion(u32) {
         31:24 major;
@@ -430,6 +409,7 @@ fn new() -> Self {
 ///
 /// Follows the [`QueueElementHeader`] in RPC messages.
 #[repr(transparent)]
+#[derive(FromBytes, IntoBytes, Immutable, KnownLayout)]
 pub(crate) struct RpcMessageHeader {
     inner: bindings::rpc_message_header_v,
 }
@@ -479,13 +459,6 @@ pub(crate) fn function(&self) -> Result<MsgFunction, u32> {
     }
 }
 
-// SAFETY: This struct only contains integer types, including inside its union, and a zero-sized
-// array. It has no padding.
-unsafe impl AsBytes for RpcMessageHeader {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RpcMessageHeader {}
-
 /// Header opening every element of the r000 GSP queues.
 ///
 /// A queue element is laid out as follows:
@@ -678,6 +651,7 @@ pub(crate) struct GmcCommandWord(u32) {
 /// In a queue element, it follows the queue element header and precedes the payload of the
 /// command.
 #[repr(transparent)]
+#[derive(FromBytes, IntoBytes, Immutable, KnownLayout)]
 pub(crate) struct GmcApiHeader {
     inner: bindings::GMCAPI_HEADER,
 }
@@ -746,13 +720,6 @@ pub(crate) fn status(&self) -> Option<u32> {
     }
 }
 
-// SAFETY: This struct only contains integer types, including inside its union, and a zero-sized
-// array. It has no padding.
-unsafe impl AsBytes for GmcApiHeader {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for GmcApiHeader {}
-
 /// First word of `GSP_ARGUMENTS_CACHED`: `"GSP "` in ASCII.
 const GSP_ARGUMENTS_MAGIC_VALUE: u32 = 0x2050_5347;
 
@@ -791,9 +758,6 @@ pub(crate) fn new<'a, 'b>(
     }
 }
 
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for GspArgumentsCached {}
-
 /// On Turing and GA100, the entries in the `LibosMemoryRegionInitArgument`
 /// must all be a multiple of GSP_PAGE_SIZE in size, so add padding to force it
 /// to that size.
@@ -824,13 +788,6 @@ pub(crate) fn set_ucodes(this: &Coherent<'_, Self>, ucodes: &UcodesImage<'_>) {
     }
 }
 
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for GspArgumentsPadded {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for GspArgumentsPadded {}
-
 /// Init arguments for the message queue.
 type MessageQueueInitArguments = bindings::MESSAGE_QUEUE_INIT_ARGUMENTS;
 
@@ -901,11 +858,6 @@ fn new(target: GspDmaTarget, libos_addr: u64) -> impl Init<Self> {
 /// Magic value opening the ABI-stable `GSP_FMC_BOOT_PARAMS` header: `"FMC "` in ASCII.
 const GSP_FMC_BOOT_PARAMS_MAGIC: u32 = 0x2043_4d46;
 
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for GspFmcBootParams {}
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for GspFmcBootParams {}
-
 impl GspFmcBootParams {
     pub(crate) fn new(wpr_meta_addr: u64, libos_addr: u64) -> impl Init<Self> {
         let init = init!(Self {

-- 
2.56.1

