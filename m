Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823823;
	b=3wPOKI9sY5JgPTBQcQnmcmZ8BNVvQgVhyzuu+MAkZvrLVQqGJg7LIhIFeSZ7BoIl+0mG
	 be19PW6nOFdrG8/YPQiGA8BpjqiiqCHhQV0yRV/9DlK4uGpXBcQFlpQU8FRrvcespVMo0
	 eH++oZQWzZ9gFGq7d2FQ13GIho+69QUl3gPxvS4mMiRpHbwGSemBpF9x3YZ0qTUkpjsHW
	 4VyLzW044fl1CNeSi5CZR2lcmKpb/yeMs+G7zVAdwKyRvzN1yWa9emwT322O67EJfLmX+
	 2PFZqyiu/d4dbYz5cVICfvB8HRnm0fG/KCzStEp0r/xVVQEuEdpthcEhryMylawAcJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823823;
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
	bh=cox3Tildq2AF/zLtLzdcWL9who1Gxn/0OUN/Po596S0=;
	b=DwPfIG9YGKXxKLPu3GayM3ysVTUiQNiBHNWdngdt+x2GYWu6a/IM2rrwKSpXir5+/jd5
	 5WPcT8h+Ohdx7alOZYDLlBSJrU36FKJf52+pX1Nr2zJABd7JUjQUSNTTBOhU7yaj/coa+
	 b3ZpDSSDImOvVPw+olQiraacNDfpZ65l8LEEOUQtW1rI1RHuTtSIEkFF+PfWVJ/gPI7er
	 TbC9kcoDmu+dHUec34YXs1E/GbnWBPF5Yh/fAVRg9UZOClurmjCdtpwj4gf+vpnDC5AOM
	 /iSy5RS9l79fYO9OTBysYsdv+kpFYcZcIa+hcYCAz2sw4qgOPM6OrwAW9um+YLLq8wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GtoaAhNW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.58
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013058.outbound.protection.outlook.com [40.93.201.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EB6606A332;
	Mon, 21 Dec 2026 03:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33EB6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GtoaAhNW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N0WSlH9fM1ncmiAiS4EhlEi1vW0YkkrNVF2zw++fBLCRYv89nTExbCTyaGRiNC+L9ygh03vM2Y28OBNYZoEPkJ0fPgZOKHuM8j2EJtvsNECh2c4a+n5f9ByMs2Bllq/E7R+WE/0ikvWjxTGPogYbyMoWpwgihooJ6LmkMmZcxq/+/2xgYtCStDXJ8ARPVUSQ/iKUr9Tnh2BpyJRp7EyBn2m5WFkV3UQpnZRsdJ/HhNGsGcXfNYf08+4gpvXBpphNQUtTJf7Qm8Sv6AOj3BmCMMUgZx/9PI69Sxp3YI3o82Fmia6zmfMjgc8nnwxUJgG2xeYyq5iV2ZcbtomPaZcqFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cox3Tildq2AF/zLtLzdcWL9who1Gxn/0OUN/Po596S0=;
 b=rjb41TmZp6lNZfnrBDjnD962Lb+85u1XSxsVXUL0Ts2A7THHST77ZYo1JF2rOya0gYMoTit05Yk7wmpvdGLV2OP2PbtMeB/JXPw0jUpAXQu+PI0ysvaEsrnq3nxOcIvK+7iqeEPLrKC5bOkpcnKTqA773A7ufh0qcHC1i5oI7iy3yvcLfsPfGeo9S+BshPcV0rImn5nt6O7L/AEDrk913FHxDN8t3J4Lwh/IC9YJhtJpC1bE24j2cmOJCoUfYHRBIjD4dWlWW+enFPFSCceGlDcvZ0HmSq3Nw4q7MDcCc7M7eK8EuXraVlsOc4nnfKnwFdo26zzVI3l9FZ7dlnMa6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cox3Tildq2AF/zLtLzdcWL9who1Gxn/0OUN/Po596S0=;
 b=GtoaAhNW9BChQACKcmWSDl6ii9tUJ0U21hn7fGPqCAEWc7E4lMceoLCx4mOSKQx0N2atPOAZ5v7N5QGIfweMH2bMcqfUlPJ5trSUGjOGjwiHakKBHG4frA8q1t/ig2ntHFmeNQ2GKVfw9NOKWAt+sgl30c0zdPfqAYWfdGQeLMyiZZv2Jsz5opCDFfJ84cY8Eu48hcoHntEtRADGLa3D4zGMxXRXJs+fzDBycJAxQV/VhL5yRw5pUYjDx5CCCYKa3qrB5fIuKxyBvmBmS0sLo1XQuYQGtxCOZp4fK3zn3UaNkV1yXQG6kfTYEaYLNkh20pVOvOfXFjLUnBqbuDrAKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:18 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:18 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:06 +0900
Subject: [PATCH 2/8] gpu: nova-core: convert fsp to use zerocopy
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-2-9d65b236783c@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0091.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37a::14) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cda78cde-45ab-41e2-2985-08df5f12bc43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|18002099003|22082099003|921020|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261021135927099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	rTuRdMZ+2POtZFKwHasaX9P2z4/ajjDTMKhIsfpIuNKTxXjPwdOziQX3X4EvgiKvZ+47Fep/t3mIee+xP+Ll1Q/DAjyIORHqOyM6AUfNH5rHui9q8JDBPHR9wdK/zzPoBb8fNPiSSoyrhXUWmumEZRb5oCHmpXc3f/+LGPoqzQdI6+O4jDU6i6+yOmKEUnS/sxEndo2IWcXbRy9vfB/UjVzCQOpZ7Z2egzYGQbJ6ZPeIFPmaBz3MHBNLmixHA1m52zSQ75O20zlSWZA+/EEBfT9O4pHiU/uZfhE15DkYLNtabkvotShmYwJTPXQfVOmchoDuZhB+ZZnzF2w1WeV2TTNI0mjM14YobbNlcfUD/uXvgp6jb9b1pm6wn0AvdcSSCZbK2rf3C6h7FxiEX04vuOF3QQyKJRia8e7sD1bg7l7+iiAtjlZediUdEmGiNeIvyrPqzDEjZ41+G8USdE5DrFf2g4wPVn5juFqLgjxsUrPhXZpe72mfk57EiqimAJp47+5Bm4soqQI4bdTVF6Mb+iK9vpWus+fBFDt033H6U7lJuI8nMNu6sjQ9ikg/A/cftZp8AfncdPngiwsFVOIWMdJ3LrT7JwueIxgeMbkHpq5Kfn2XMLwNQvxKI05rvQTqZIi8zS77OPrseCs0m7EYpRMvnXBw4/QUsfCV+lzY5QVmuWfjL+TR+UQIwVqKrY74p68Ub84aUjK/KiEjxOxbdQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(921020)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021135927099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d2FhWkluU0R0R3VYVFgrNlZtN01hdUlyM1BjYU01R2dsc2Z4QW1xMXluTmhC?=
 =?utf-8?B?RmZQTzNJSU02UTNqaVZTTDZqUjhQblM0cXY4ZnptYXRlcDJoMERsLzIzcWw2?=
 =?utf-8?B?WWIyZ1c1R3EwVFpEN0Qxak5Md0haNGQ3aUlFUGpldzV0TlVtOUVZQkZFcTNx?=
 =?utf-8?B?eGxaQ2hWTnR0MXFVOGxidVo4Z083bUZyM1h5ejREVUZmayt1Nll0WjJMRk4v?=
 =?utf-8?B?ckQ1ZXRzd25vNjdXdWVYYWtwTEwyaXpoZWJZUElZNVlBSnJ0V0ZwZUtlRDYx?=
 =?utf-8?B?WFd2RzlaRUNYRW9yWUE4QjhCQzN3YlVuWkd5VFNrZXBJYStlUzFwQTFid2dW?=
 =?utf-8?B?dk9Lb1Rqc0JScnlWMUMwYlRzUTJIUGdsZ3J2R3dNM1dJVkx6YjNXUHZ1QzVB?=
 =?utf-8?B?Q2hVUFNRVXlMeTVjeTg4TVhyZng4QVhUWkIySDFhOGVrS2JNaTJHbWpxV3M0?=
 =?utf-8?B?YXUvd1NpbXBxSzZHQzVDMG84WVZ2Rkh6NDJZaEs2NGZURVU0QlVzYkdiTk9J?=
 =?utf-8?B?bHltWThhMVR4MWpIR3Z2VGZaalZJdWplSktTcU84L3Q0dDZsTXphNWxPdzVS?=
 =?utf-8?B?aU9rQmYvR0pWOHA1WkJRZmFVK25YMUdkcFo1SHJtRFUvd0szUWlyVjd1TmVE?=
 =?utf-8?B?SVdmKzE4ODh5MXk3WjBDcy8vNzNkbnBYYzBXUFpUcHZ0S2ExTVlFMEQ3REZT?=
 =?utf-8?B?Ung5YTRXQ1k5UHBzbGJ1N2ZpeDVrekZRQTRKRERmUmVMdzBlOTFMenBKMGZ6?=
 =?utf-8?B?ZVd1Zi8wdVNUNkE4WnE1RUFTbDl3OG01dmIwcVNwMEI5WFk1YjRaSndXR29S?=
 =?utf-8?B?a2tqZ3BaNTdUdmsxcFBGWWpySVdXc0FBVXh3MHFva2NXTXcydjRWNEhxMThz?=
 =?utf-8?B?cTcrWUo0SGZ0NzN4Y0pVRDhqSW9pb2xYd3dWVjRURjlMR21KNVhzWXJpZ0tX?=
 =?utf-8?B?bEVFbFZaTmpHelY5UGkvOU9LaUg2Nm11VXNFaWZXK3lGd1NNYUUxTkVKYUNK?=
 =?utf-8?B?LytGenRRRjFLS0VmeWlSckdOSEZrTUgrcXhHLyttdW9HZFFvTmR2YlE2eWhK?=
 =?utf-8?B?a0lsWnNjUmwzVmVLN3hIU2N2dGNWY0o5UnZxZ0RBT1h1eE1TWUVQUUZKR0Ev?=
 =?utf-8?B?UldGOUJtUkRZTGFpa3RDc0M5OVBDWEZUekhjYi81c0t4N1hMS3dqdDhWSjdG?=
 =?utf-8?B?T0VoSmxCczhxSjFBRHlud1NrOUtrV2t6K0ZRUlQ1WDFrSE5DZHJrWit5OTNU?=
 =?utf-8?B?bVNmU013YnJtTUlxS0VHY1puRGhzVDZXSWZ6MVQrV2hyWFVobzVDYk5rWVZK?=
 =?utf-8?B?Lytnc1YrV3pyOFVKNGdQUEVzZHhGZklXSGZoUXN4Q2JRMkJHRndONDg2THZh?=
 =?utf-8?B?ODRHNXhxMGJvVUcrQ1ozNG9vZk5YMXpKSlpKZnNzZjZwa0lIL2I5OHlWU1ZD?=
 =?utf-8?B?UWZWako2aFc5QThvd2R4QXQwK05INHB3V3NYdWFPRzVmMHpudFlkSFp3NFdM?=
 =?utf-8?B?QTdTbm5OTDR0TVdxeXNsY2FjQkdPbmxpL21oL21iT3dYTm1DRFJ6TWpWZzRJ?=
 =?utf-8?B?TVk5NXBmYzI2STRjNXF3clIrRHZ2RGMyRlE1UXVrT1lLMFdEQ1Vzamt2THRW?=
 =?utf-8?B?bnptK3kxM1ZVZjlPZVprOTFkeHo5bUVXUDcwK05IV1YvQWYrT0JpRlZ1OTNp?=
 =?utf-8?B?T3laN1N4WERpa2F2cGFuSm9qalFIbSt2MzhiK3lHMWJPbmRzcjU1aytDbkZv?=
 =?utf-8?B?dkpUNzcrY1JSUmpVQXMrSmdMUnRZTXpuTG16dnhOd3lVMHJVVDBkNjFwYXZn?=
 =?utf-8?B?Q3hxa3pGUmtLWVhiZjlldlVFZVhENjcwVklaZWNsQ1pXNWVYVmUrSnA3S0FX?=
 =?utf-8?B?YndKSGdYQzRIM2dOM0VUMHFMbW1KVklLcm1LOXp5UmtFamhEMHllanFhRVQ3?=
 =?utf-8?B?MWk0Z01rL0tBTkp3M2VURUp2aG4rOU5kVVhwN04zVURSdlBvK2RsR3M1amVx?=
 =?utf-8?B?Vy95YXVyWjhFZTBrTlBPdkNDR1c4M3RhS0p5UVgxSDVrVWtBU1BBZGVGSy8x?=
 =?utf-8?B?TlBtWW94MlBMUm80dlJRdXlXbzREbEhnL1N1MXZValZHdDYyVlM5NU5CSWIw?=
 =?utf-8?B?NzdUREF6L0IwSHg4anRKem1PMGNuY25aZjI4RVcwS0lWdU8yZExoTVkyOEtF?=
 =?utf-8?B?a2FDVWE5dytuc2ttcyt1Smh4ZTlTaHpncmhsSjVWNnMzRis5MFlEQW02N2RU?=
 =?utf-8?B?bGROY1M5YnZpR255b0wyc3FPSU40NG9xcDJybFRsV3NuVVR4aCsrRDlQc0Z1?=
 =?utf-8?B?SjFVL2N0UmJXRHg3NFdGeHZySVVxbXFEUGpRVnErWnY4SHZCZmMrbHd1V1Ra?=
 =?utf-8?Q?CrJPzm6F1DYqc6FAaL68S7/Onq5mvt0CJyqqzIy1yLmwN?=
X-MS-Exchange-AntiSpam-MessageData-1: BsdeMkKJU3vGdA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cda78cde-45ab-41e2-2985-08df5f12bc43
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:18.4373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y8NFL06qX941Ds2mEL4KSDCG4C/nkGp7Wlt3P0KabtsfOG6QK1z2soCxOC6syhpdnQZR+NMqDbO5tXNlXxLyyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

Convert the FSP types to use zerocopy instead of the kernel transmute
module.

This removes 7 unsafe implementations.

Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/firmware/gsp_fmc.rs |  4 ++-
 drivers/gpu/nova-core/fsp.rs              | 57 ++++++++++---------------------
 2 files changed, 21 insertions(+), 40 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/gsp_fmc.rs b/drivers/gpu/nova-core/firmware/gsp_fmc.rs
index 94fcc86c7dff..118b9968002e 100644
--- a/drivers/gpu/nova-core/firmware/gsp_fmc.rs
+++ b/drivers/gpu/nova-core/firmware/gsp_fmc.rs
@@ -10,6 +10,8 @@
     prelude::*, //
 };
 
+use zerocopy_derive::Immutable;
+
 use crate::{
     firmware::tlv::{
         request_tlv, //
@@ -32,7 +34,7 @@
 /// Structure to hold FMC signatures.
 ///
 /// C representation is used because this type is used for communication with the FSP.
-#[derive(Debug, Clone, Copy, Zeroable)]
+#[derive(Debug, Clone, Copy, Zeroable, IntoBytes, Immutable)]
 #[repr(C)]
 pub(crate) struct FmcSignatures {
     pub(crate) hash384: [u8; FMC_HASH_SIZE],
diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index f4581eaca36f..44cac2013ad3 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -21,11 +21,12 @@
         Alignment, //
     },
     sizes::SizeConstants,
-    time::Delta,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    },
+    time::Delta, //
+};
+
+use zerocopy_derive::{
+    Immutable,
+    KnownLayout, //
 };
 
 use crate::{
@@ -108,7 +109,7 @@ pub(crate) enum VgpuMode {
 
 /// FSP command response payload (`NVDM_PAYLOAD_COMMAND_RESPONSE`).
 #[repr(C, packed)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, FromBytes, Immutable, KnownLayout)]
 struct NvdmPayloadCommandResponse {
     task_id: u32,
     command_nvdm_type: u32,
@@ -119,7 +120,7 @@ struct NvdmPayloadCommandResponse {
 ///
 /// Sent to FSP to query or modify a device configuration knob.
 #[repr(C, packed)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, IntoBytes, Immutable)]
 struct NvdmPayloadPrc {
     sub_message_id: u8,
     flags: u8,
@@ -139,12 +140,9 @@ fn new(subcmd: PrcMessageSubcmd, object_id: PrcObjectId, flags: PrcFlags) -> Sel
     }
 }
 
-// SAFETY: NvdmPayloadPrc is a packed C struct with only integral fields.
-unsafe impl AsBytes for NvdmPayloadPrc {}
-
 /// PRC response payload containing the knob state value.
 #[repr(C, packed)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, FromBytes, Immutable, KnownLayout)]
 struct NvdmPayloadPrcResponse {
     value_low: u8,
     value_high: u8,
@@ -173,18 +171,12 @@ fn try_from(value: NvdmPayloadPrcResponse) -> Result<Self> {
 
 /// Common MCTP and NVDM headers shared by all FSP messages.
 #[repr(C, packed)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, FromBytes, IntoBytes, Immutable, KnownLayout)]
 struct FspMessageHeader {
     mctp_header: MctpHeader,
     nvdm_header: NvdmHeader,
 }
 
-// SAFETY: FspMessageHeader is a packed C struct with only integral fields.
-unsafe impl AsBytes for FspMessageHeader {}
-
-// SAFETY: FspMessageHeader is a packed C struct with only integral fields.
-unsafe impl FromBytes for FspMessageHeader {}
-
 impl FspMessageHeader {
     /// Construct a standard FSP message header for the given NVDM type.
     fn new(nvdm_type: NvdmType) -> Self {
@@ -197,31 +189,25 @@ fn new(nvdm_type: NvdmType) -> Self {
 
 /// Common FSP response header with MCTP, NVDM and command response payloads.
 #[repr(C, packed)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, FromBytes, Immutable, KnownLayout)]
 struct FspResponseHeader {
     header: FspMessageHeader,
     response: NvdmPayloadCommandResponse,
 }
 
-// SAFETY: FspResponseHeader is a packed C struct with only integral fields.
-unsafe impl FromBytes for FspResponseHeader {}
-
 /// Complete FSP PRC response including the knob state payload.
 #[repr(C, packed)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, FromBytes, Immutable, KnownLayout)]
 struct FspPrcResponse {
     header: FspResponseHeader,
     prc_data: NvdmPayloadPrcResponse,
 }
 
-// SAFETY: FspPrcResponse is a packed C struct with only integral fields.
-unsafe impl FromBytes for FspPrcResponse {}
-
 /// Trait implemented by types representing a message to send to FSP.
 ///
 /// This provides [`Fsp::send_sync_fsp`] with the information it needs to send
 /// a given message, following the same pattern as GSP's `CommandToGsp`.
-trait MessageToFsp: AsBytes {
+trait MessageToFsp: IntoBytes + zerocopy::Immutable {
     /// NVDM type identifying this message to FSP.
     const NVDM_TYPE: NvdmType;
 }
@@ -229,7 +215,7 @@ trait MessageToFsp: AsBytes {
 /// NVDM (NVIDIA Data Model) CoT (Chain of Trust) payload, the main
 /// message body sent to FSP for Chain of Trust boot.
 #[repr(C, packed)]
-#[derive(Clone, Copy, Zeroable)]
+#[derive(Clone, Copy, Zeroable, IntoBytes, Immutable)]
 struct NvdmPayloadCot {
     version: u16,
     size: u16,
@@ -244,7 +230,7 @@ struct NvdmPayloadCot {
 
 /// Complete FSP COT (Chain of Trust) message structure.
 #[repr(C)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, IntoBytes, Immutable)]
 struct FspCotMessage {
     header: FspMessageHeader,
     cot: NvdmPayloadCot,
@@ -311,13 +297,9 @@ fn new<'a>(
     }
 }
 
-// SAFETY: `FspCotMessage` is `#[repr(C)]` with no padding, so all of its
-// bytes are initialized.
-unsafe impl AsBytes for FspCotMessage {}
-
 /// Complete FSP PRC message.
 #[repr(C, packed)]
-#[derive(Clone, Copy)]
+#[derive(Clone, Copy, IntoBytes, Immutable)]
 struct FspPrcMessage {
     header: FspMessageHeader,
     prc: NvdmPayloadPrc,
@@ -333,9 +315,6 @@ fn new(subcmd: PrcMessageSubcmd, object_id: PrcObjectId, flags: PrcFlags) -> Sel
     }
 }
 
-// SAFETY: FspPrcMessage is a packed C struct with only integral fields.
-unsafe impl AsBytes for FspPrcMessage {}
-
 impl MessageToFsp for FspCotMessage {
     const NVDM_TYPE: NvdmType = NvdmType::Cot;
 }
@@ -457,7 +436,7 @@ fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Result<KVec<u8>
         })?;
 
         let (response, _) =
-            FspResponseHeader::from_bytes_prefix(&response_buf[..]).ok_or_else(|| {
+            FspResponseHeader::ref_from_prefix(&response_buf[..]).map_err(|_| {
                 dev_err!(dev, "FSP response too small: {}\n", response_buf.len());
                 EIO
             })?;
@@ -523,7 +502,7 @@ pub(crate) fn read_vgpu_mode(
 
         let response_buf = self.send_sync_fsp(dev, &msg)?;
         let (prc_response, _) =
-            FspPrcResponse::from_bytes_prefix(&response_buf[..]).ok_or_else(|| {
+            FspPrcResponse::ref_from_prefix(&response_buf[..]).map_err(|_| {
                 dev_err!(dev, "PRC response too small: {}\n", response_buf.len());
                 EIO
             })?;

-- 
2.56.1

