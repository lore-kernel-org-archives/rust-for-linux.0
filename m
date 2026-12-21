Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823819;
	b=WbR8JCovs6iZhXIp8D2D8TU4VTDqowSsJFAz3g8qJw0A+NvStfiMy2o5RfZ8u1K6U3hv
	 gOcIvaqkiXJ9+n6wDFbk9rX/OOWcRsgkBDkAFQZaTuyE61Wrm+K+YP/BsIIIB0TIWjwhr
	 QSMMv6C2jRlvcXviqaOqLcJPvA9pNwX2kWuiQmiMiMVGf9sZGaSQhGfyNwBFrnzuy2RGC
	 pNYESg12fqdoQedR+ATb7y29he0GlpUFE9m4DyZBZ8wIESIkVXDbBSXP1oo0I+bET17Xg
	 naNzt1eBeA57Ni205eV4GgQ56So0ThLdZ75TV/NSNwV0nO4V17DAD5/qEsR0wZnoCzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823819;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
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
	bh=BLrSHoNMUm3ckQvxAIfXqn8oXlmBhgaAAx4YW08r1UE=;
	b=HimKj2WsJbdOFGUFegx6IPV4hUwNicDMy7dKqQktZnhNZ76TgH4whTBxX6ascaNg6Goe
	 ZHEiuzCLH1ai6LAdQKPSZNIGEWQsdG0hrFlvyn1JHjQ91K5LEyU67TFli3sh9HU2afaq6
	 on0jsGBaid56yM5v2f5zOdU8BhCvPz6fCaM4APVIlUb1WaaDPEFDQaukHZVxKHKnnyHVq
	 Dv9stWZyvXVVrSrzkbxbqYnmOj+60zcheg8MDgGKMiGEsJvxmgEcF/4LyUpSkQTA+uL8A
	 ctwpEUfAfGeWKb67j8vVh3Ww8j74bbOnu8ORYXn2RZzJcTMJTPyQDxvrnnnbX8TBfIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=syDG3lTp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.6
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013006.outbound.protection.outlook.com [40.93.201.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598C7606A31A;
	Mon, 21 Dec 2026 03:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 598C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=syDG3lTp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zvpwo6Y6CCaU6ckm4WCu4YIMUJNvHxipAQui8YqTuuf4qeiV4zvmNBVmcZ4CMW6Pvi2NrHWJEYkfh4Bh7g+o7t0xEbexkV2vSazyYgicPHe/PHJ3LXwv96lolPrD0a0lkD95NnOoTZB2U3ebGEXjBBUouvHdrsDNBtGONkmQx3SBg1pH8XWjU+4yulSyDGE6g9NoYegcN2bad/Jj3eah8WzrxaK7KHiUZqs9WJdOYQ4+xvPRA3pwUIZHulC7O2cjavd5OuY94zgcseGzJon39NUZwOTYMb0xv3Lo+tG53Em/5UnvFZYMCNKwVz3DgJe/qZTKuRUHBvLCM16o3U2m3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BLrSHoNMUm3ckQvxAIfXqn8oXlmBhgaAAx4YW08r1UE=;
 b=GQrsobb/iCLUJQljZrIUuAuNn/AIgrOAe30VMSq2dVnn1q+0/J/zcUCgiEHZPx9gJpd9vbzwo8G2RhdixC6JlYPtZ0siCi1DgmiNjhbxBhnHtZDZWgt+296hGitPBWsrrvrIaJkImrrzYLZ8yJw3VLHBKUbT+Oz5Zr+AzxbIhhY2A9XiaE6zxgtnoJKhceeyFwy7Uqn/WSabEnqqQeqZySInnLV6m8Mp246pyPqLRrWWxR3Mk8YAT5jd+rHjJQiRsw5YjA7lS8jR4fhu1kpdVAZQlVO2O8Pzw8VZa3PF/4LyZMpt4+iIX7PwTSHx81lyNmovRzKk9lEBXzwQ5F3Jug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BLrSHoNMUm3ckQvxAIfXqn8oXlmBhgaAAx4YW08r1UE=;
 b=syDG3lTpBN3uR7eIlH9ZvRxmLTqZ06mTX7ND7YlHp38IcsQ0FWttEK7zyyxhbZFMdBRDwgW2kqGrvuaNoU51hROW/bcMh8RAamtbHJ5fXercUAy/ZlRmqJu2QuTRGKQkWmHElPe5zQX6LoH8Wxt+rb+hn/WBJsOX9Sk9Q8th15nlShfEjLcpkvVaEsEC+WPp6smyU4m1QcOhtoxqHe+qTqVOaiMGWbZa56icWtuioKYD1ClQTlSE3BUmUgrc6+3LrwehgKavQC2b7RMriAgXbLeuis96wOIR7hWYcN83qRsEXxZ2cTfya4y64Ac64jU+FTBbGRHaQhL9UnT8KowcxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:12 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:11 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH 0/8] gpu: nova-core: complete conversion to zerocopy
Date: Mon, 21 Dec 2026 12:30:04 +0900
Message-Id: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBBA0V+RWTvQiaLor5Qu8hh1ChpJbPGB/
 25al2dx7wGRg3CENjsg8Fei+CmB8gzsoKeeUVwyqIeqSClCU6IbNe4cvPXzhqYhKgqqrXYNpGo
 O3Mn6Pz5ft+PHvNkuvw2c5wV2UCSIcwAAAA==
X-Change-ID: 20261221-b4-dma-zerocopy-b9113317cad9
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
X-ClientProxiedBy: TY4P286CA0078.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::19) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3b840a30-532f-43bb-ce75-08df5f12b7b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|10067099003|261009223027099003|18002099003|921020|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|11063799006|56012099006|261102123227099003|260925022911599003|260925021911599003|260925021311599003;
X-Microsoft-Antispam-Message-Info:
	Dhh+wQ6Pg2Xxti69QjKLSdz9FXw/ED5II1SFBGeSqCaqNN2MZ2YTWaMrzEt1Fc5n2UqWQG23F7sn1pb4SoYzR0H1KUQdKzyi1hyv+Ki8rC9mzKNp+PiLYr5bptUuENA5SDeHfv35vCchSl1XkoS3JMETKGUI479pB8XJjZWYRbjjZd2LOEu6kkRtS2ehuUrTUlopp9U+4POI3YjeWqodkfw1NWx6mGhZlLhK4rDu0rY4Y6NhYu42/Da3/y0IBSlCimc854mMrPJPRBkoS0oObynDwvdPo5KHIR2lzCKTx5r5CEtnNvwvHSk8HK3IABIkwHqU0S/A9+CRDDDjiCcVPQW+eFl1m9RlGyWTGkbfV17vKeetYU5syNENF9fOH0RNRD7VqcB5+zPiQTXmylToHaWMmnSNw1XUn2I3jEy5lsoTbSN5FDVbuM0WbVLTZUW2KaJ8gYWgCD1WpyIXwtwCqO0L5vglsRNmBx9lffZtdKQ5mmve+jj09WvhS92SjF5xRkRXRLQw/1OIyyTFoocSNfklnXLyeuAF45SE8XboUs6S/TUu13NQi8mcCJZVCtO8fmbN1S3WYTYu1zdVzB9uQ5YZWxsUKX+A6CBxG0TFLJxoQDe93l+/pVRWaNwdmnDmBxX7GDrK8FyV1/P8bQQCQsVqnkMgoTkZqHwiFRtETX2GiXCHZU9n90vGshvEFhRyhAZK72AZU0aSI3AKIAnWeQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(10067099003)(261009223027099003)(18002099003)(921020)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(261102123227099003)(260925022911599003)(260925021911599003)(260925021311599003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d3J2SGlRL05OQVYrKzFuR2x3NXpGV05NVEN6eTByd1RhdUNRNnZuS3FXYjNZ?=
 =?utf-8?B?VTBlRkFoRmdPMkdaQ3loNFNSME1XL1ZhYzArUEt0MUwvMFMzdmIwWjJ6SXdk?=
 =?utf-8?B?UzBFV1NhYzdzMEhuQzFFQnpXU0tKeEIzRUVXeXRUY1FoT3hCZXpkYW02cmhi?=
 =?utf-8?B?MEw5U3ZiQ0o2Y3B5WjcxM2N1V1Y3aFpkcFYrU2hDZ0Q2L2hOeTZGQjdieVZm?=
 =?utf-8?B?bG1RYVhSeWFkWGRGd0wyUmZtZHZnL1RjMnc1cXJpWXpEY2pRdXhsa3ovMzJt?=
 =?utf-8?B?OUtsUUlqU2w1NkExU28zejJPM0ZlbUk5dWpKS0NEOXZKajg1VXpYL0RmaWtY?=
 =?utf-8?B?bHc5NWQ0aW9xdlpjTGc2UU50MGNnOFRaRFhKdG9YVElBbGV6SWphS0cyQ0pF?=
 =?utf-8?B?S29MVXZxS0M5b0x4N1ltTGxkMDBKQ1czNjJXeGFDZ25LejlDQ3NEb1Bxem12?=
 =?utf-8?B?cUZUSTdHbVc4eDZNS2NzMFlQMW9sdzdjbnBvYlZ0NGxUZjhxTG96Yy9MM3Bz?=
 =?utf-8?B?N2JXVncxUWtrdGRqWW02MkhSZlBGRWc2cUZuZkhLUFhuTEc5UmhnT3ZTWmFl?=
 =?utf-8?B?YkdvK20ybVg0SlRhUHVXMVZUN0NadDhpQmNUOXRGZDdIdU03R3k3NVZIb2Yx?=
 =?utf-8?B?dVc5WGhZWXNES3dPcnJFL08xaXNSQllrS0g3V1k2SkZNcGh5YzhNemFPNEJK?=
 =?utf-8?B?ZHpCZDB1SFhmUjVMY3BVOXI0L1JQeGZ6M013STY1MmZFb1ErL0lZaGtJRHhP?=
 =?utf-8?B?VERXaWV1cndhcWFZS1BIRXRKSjBSNTBYQkFPbWlyQmVRMmNSQWZOQUtuRTRQ?=
 =?utf-8?B?L0lHLzZVRVU4SDdZT1k0V0NPVkVaTWROd1FBMGxPaXJSKzk3cVpXOCtneEFW?=
 =?utf-8?B?b3MwWjU0V2pENEdXVk04dS9RZEI0cVFuVVpVemdhbyttc01jSjF3VmI0bVpB?=
 =?utf-8?B?RWN5V2p2c2oyOUFFSk5qOWVmT0NST0NydG9sUFRtblFJS1Y5Z2FvZGlpckVu?=
 =?utf-8?B?dEpESUFhMXBFMk9ESmJxTmYvT2h3RGFad1ZtQVhaS2NFYWptanEyWXQ5ZTEz?=
 =?utf-8?B?YUFTaW05NHR0LzNKOFpwWkFvc0V2cTZaclhnWjFmT3kvbkNsVUd0Q3lkTHBr?=
 =?utf-8?B?K3BDSXFtQnhiTWUxN3g4SmpDc21pUUR4dEhGTkd4QTg1UzhCTzVydkdHcE96?=
 =?utf-8?B?ZFJZVjl4WVIrT01tZ05adHplZzlXcTF0REo2U0tsOEZFMlZmMmdYbDJHbkRG?=
 =?utf-8?B?eW4veEFLTFcxcWxzZGJkcENUcSs1MnZZOU1Rb2pJcTIrUXJIV0grM3JGZUg2?=
 =?utf-8?B?OVJyV2liRndjQUtzdzVCdHJsN1ZvS3JYcjZReWxZSDQ4eXo0MzNhUnVTZzFZ?=
 =?utf-8?B?NVJxMXJ2cmdOWVlUWFhXczZ4eUVlZGRGblNUOEhwdHBKaVJOVzNtZnczV3Fj?=
 =?utf-8?B?S0RoWXpXN2ZwNTRaWUE3MDZOcnlxbnJ5T2ZjMGtPWHM1eVdPa2VnekhHRm9Q?=
 =?utf-8?B?SnlaYWpaLzdhUm52SHJrQmFZbW9oWndSVWlPTEUrTDVReG9aTEtyaVpTd25I?=
 =?utf-8?B?RElScVI0bEhkN0xRaHo2cjZkbm9wbHloZDhqMGdHUkp0U012eGQyRVhERHMx?=
 =?utf-8?B?d3g1RzcweStwNTZJbmo0bWtrdWFEdGJab3VyYUtJQW1Lb3VOdVpsaURlZWhm?=
 =?utf-8?B?Tm5SeHEyZ2NrR3U1T3hWRm9WQkxIZEFXYTNrMm54RjZTR1lMa01nRHZVSXFJ?=
 =?utf-8?B?Y25FVElPR0UwSkNyR3NzV2JGbkY1bU1YaGt5UjVYaEZWVUtoUEFWalJoS0Ri?=
 =?utf-8?B?TW9TQ0RlR0RJTkNwT283QnNrZFdRSVJqNG5NbjcxM0FtNTdXY2tXZVNKaUtt?=
 =?utf-8?B?VlZYNVg5dkppR2tHdjFmUmNjRUhWNGUrbVdZdmpVaGxtMWYreHQwbFRkSktD?=
 =?utf-8?B?NTVtSUNCTEtka1hvNFdOZ0hmcUsvK2EzR0xmSVFvSEdOVE9CbThVVzE4NXNZ?=
 =?utf-8?B?SDF4Qy84c3NaTkoyZjlGLzlsUDAxbk1GMENwSFJaVGxMd1F0dU5BNzhsUDVM?=
 =?utf-8?B?dFIrVE4yN0xtUW0ya3ovalJzT3FXbCtlV0o4UUV1ZXlmRHJDc2tYM0xkcExV?=
 =?utf-8?B?eFFXQ3dzci9QRk1yK1hoa2I3K29Qejd2UEVRUHQ4MXIzUVdGOHdQSk9adDlj?=
 =?utf-8?B?OHlUdjdWTmxaWDFCbHplK3dHelBjQmE1NnZ3M2JYYXBFMGR3RDNtSVQxdHBp?=
 =?utf-8?B?ejV3TWRWR1ZXajZVbVk3c2FqUlBQR2l2K01pejZRaWhrR0J1cHZUTUtaVmZP?=
 =?utf-8?B?eVV4NlN5dFlCbEpOc21tdWVCUmtuTlY2RkRMZGFYc0hxeUljOHpRTG45bnpr?=
 =?utf-8?Q?yG+Amu0iPxierYGU5QCE3mAm1H3eqDEUlr593n8THPgcN?=
X-MS-Exchange-AntiSpam-MessageData-1: NQBhpt+sqg8jzA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b840a30-532f-43bb-ce75-08df5f12b7b8
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:11.1582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d4yxIAzApuvbOj1/TwqchysXstP76qxW0C/s3L/vZD5fHrJpMzHpLRQY4Sz/IcM1pJjhyp4AlZhlxfonimhGsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

This series completes the migration of nova-core (and DMA's `Coherent`/
`CoherentBox`) from `kernel::transmute` to `zerocopy` [1], removing all
remaining uses of `kernel::transmute` and 25 `unsafe impl` blocks from
nova-core (plus 2 from `samples/rust/rust_dma.rs`).

`dma.rs` (and to a lesser extent `uaccess.rs`) is the only core code
outside nova-core that needs to be updated as part of this series so we
can remove all traces of `kernel::transmute` in nova-core.

After a minor bindings refresh and a self-contained conversion of
`fsp.rs`, the series enables `zerocopy_derive_union_into_bytes` so
binding types embedding C unions can derive `IntoBytes`. The series then
adds zerocopy support to the nova-core types shared with the GSP using
`Coherent`, converts `Coherent` to use zerocopy itself, and removes all
traces of the `kernel::transmute` module from nova-core.

This builds on earlier work by Alistair Popple (firmware bindings).

Based on `drm-rust-next`, tested on GB203.

[1] https://github.com/Rust-for-Linux/linux/issues/1241

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Alexandre Courbot (8):
      gpu: nova-core: minor bindings update
      gpu: nova-core: convert fsp to use zerocopy
      gpu: nova-core: enable zerocopy_derive_union_into_bytes
      gpu: nova-core: gsp: derive zerocopy's `most_traits` on bindings
      gpu: nova-core: gsp: derive zerocopy traits on types shared with the GSP
      rust: dma: convert Coherent types to zerocopy
      samples: rust_dma: remove unneeded FromBytes/AsBytes implementations
      gpu: nova-core: convert cmdq to use zerocopy

 drivers/gpu/Makefile                               |  4 +-
 drivers/gpu/nova-core/firmware/gsp_fmc.rs          |  4 +-
 drivers/gpu/nova-core/fsp.rs                       | 57 +++++-----------
 drivers/gpu/nova-core/gsp/cmdq.rs                  | 19 ++----
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs              | 16 ++---
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs              | 23 ++++---
 drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs | 13 +---
 drivers/gpu/nova-core/gsp/fw.rs                    | 61 +++--------------
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs   | 79 +++++++++++-----------
 rust/kernel/dma.rs                                 | 28 ++++----
 rust/kernel/uaccess.rs                             |  2 +-
 samples/rust/rust_dma.rs                           |  4 --
 12 files changed, 111 insertions(+), 199 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261221-b4-dma-zerocopy-b9113317cad9

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

