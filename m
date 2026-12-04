Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357200;
	b=pUEep653PhJoTnj2EkkC+ixETnyl55+139Ie9ZlAD6BInOKzronOTyHTrzCIj1w9Pr2s
	 yIRem8THxf/vjgXr0jQQbf0SOvTIG4xuFqTwm2YBBFr4MgTIXHM54GgwU+19v4r0D5OJq
	 r5yHqjhD9xrgFAR6WDMvYEHUZKgNOu/OlzaZ81jgUp9xVdYSsxQLbQga+YEemLj9Ey0BX
	 WGsH2qWlO4mfd0i0i+yXO6Ie7uieINimaWNBm9u/NpvwD3ivjeKProInxQbfcdw//SO8b
	 dfX4qpoOJlP0YJAuQD0KxeMaAg0SMG1cfsbMh2Z0bD908jXbkT/CgRswcMstMIo3LhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357200;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+CvGftRvOJKVzx6eUswgmso4wu3ytm27OlGASuB38u4=;
	b=0ZPTIJ5QiRRbGl4st36nrZGkSJ2k0Vd8C/zfxscQ2sLel5gRa7p93hPgmVLCdyWEuPVS
	 +lRBh9aJxgehozdjWnnFVXEgpoHLz2urAeiYbBu6yWMHjN9kb4jCyHftiIT94Vphm+lmZ
	 I1fRikiacWGbv6JrgXwin9S4zUbTspNyT4CP9ypxbZDFrGdknNGMtIZvOpM770ubAXjku
	 iI8D0bJRNSF6y+HIPCZHymRJFE1s876P+LBHWCWJjZ94zeuOtA5FREE2oCQPiH6PhWGSX
	 L7LVfGGK4r0PPB9yldrmBDQkwl0pVsQGkx7SHBILl87WdKWD5jCiozLE4JwRAo+Gwkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qab8NBi3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.62
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010062.outbound.protection.outlook.com [52.101.56.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2126E606A322;
	Fri,  4 Dec 2026 04:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2126E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qab8NBi3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=INgNCGF0s8I0lZqwdRK0bCFGwODWC+4V6at8axxy9P7Y9Y7UqmtHu6MBUg6Z1TWoxxdOJkT3Y2b57U1nPTuSfdd1CUXRYk/A+xjyOWAxI4RM4hiVB8tfb7IFP2kOq2F6rFR6I1iwToElKiijEJ/81lJd76peF5SEGUSpzMNZpOIkgm8A2C+CjPO6VMobMja0PkYH3iSFCuHtFgTvUmfZj1kfRj4+Wpn/a/GjYUte6jfy68NUxgsv+e/YHyG4HnalHv0dqR1T69QAX8YpNC1JJ9lRmobL8H/IAwAZgT8heX8AHS8mG7THZc1K+ORxPXpMw2FJwdQ8Snrg+jUjMuX2VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+CvGftRvOJKVzx6eUswgmso4wu3ytm27OlGASuB38u4=;
 b=YrhMOqkhuCwHKhR6NT73rnCE2xo5kKJA+lb8/6zloBUzAb5iz+nbbgWthMF2CnWYU5MA32ZugeikT4fybWpwUNdWa0MRmIVrA7Cqhu/ebPWCMhlLpxCRIp7uzJTAu6SXSHI5WKXQ6lyoMZ2bDc0EmzJela/l7xR+uCEiqETNgpzpyabTVLm0AexOm83l6hF9o4l7+miBG1EYte2cgF4A9ytRM6KtqRJ/b7DrgwqKVKVDWHMwyhAwRTQU2eShcjWFijZZKAiF/LdLe24fzzqzUEXlF0Xh38gORWbdsWNnAsGjYFhZMWqhFDC1Z6ovqMc93HUCsfkQw14U17PrmMO3Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+CvGftRvOJKVzx6eUswgmso4wu3ytm27OlGASuB38u4=;
 b=Qab8NBi3TAyu3Ilz8MsNY7ihrlOl2p1oVzr61+omaK5iI26gdlOIjXtlm8w0gQshK8uLYaxWt2W+MoDgGZW26J5aJFI9jdaPA1Rs9QmR/bxB0isLpkyHgJYK5pi8vSImXznYHPba7gQEnNaks7qcvnbN34GOka0/BnXPjKI7z+xo/AT8LTkgckw/u5eKJlRWWkHvbMnGrtvEx7aNZmbdsnso7IZSxTUXhwh8LdZoLKDiagKKJsdtarqiRitKeL/9yjbON0GXZDDBRiOXPdIEhcQTNXXsRbl7Aj0tcW+0lvbcU20Vz4wlHLcw9ui912TVHT8z1q+zZiRRxLTyo6FGAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by SA1PR12MB6893.namprd12.prod.outlook.com
 (2603:10b6:806:24c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:06:35 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:06:35 +0000
From: Alistair Popple <apopple@nvidia.com>
Subject: [PATCH 0/2] gpu: nova: Report compute properties of the GPU to
 userspace
Date: Fri, 04 Dec 2026 15:06:12 +1100
Message-Id: <20261204-nova_gpu_static_info_v2-v1-0-162bc6bf0a4a@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADQ8EmsC/yXMTQ6DIBBA4auYWUvCj3bRqzSGUBx0ugDDIGliv
 HupLr/FewcwZkKGZ3dAxkpMKTaovgO/urigoLkZtNQPpeUgYqrOLttuubhC3lIMyVYt0IzGKOn
 DIEdo9ZYx0Pc6v6bbvL8/6Mt/B+f5AwOtvLd7AAAA
X-Change-ID: 20261204-nova_gpu_static_info_v2-e353310cf405
To: Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>
Cc: John Hubbard <jhubbard@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796357190; l=1843;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=QaMYeKEOIvnndxZhxSFxtVFXf+7SSfQAhVRDMSRie8E=;
 b=Hfc1DgbncMlas7dvS214HsKyYuFiJLhQYo2/hvJpTgfRs1bZM0ppHtv0Bs+GfN1OWSncCMSuR
 7U3SDbq3onKCkVeba6m43ThDDyxK1EPRH7217G1lRs61oidJcFuyhyv
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY6PR01CA0105.ausprd01.prod.outlook.com
 (2603:10c6:10:111::20) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|SA1PR12MB6893:EE_
X-MS-Office365-Filtering-Correlation-Id: e2a499d1-2b90-42c2-4705-08df51bbfd27
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|3023799007|18002099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4iMwBdQZx1oPo8uS911HoXo6b+xnWa5kK3NXcBS+71/ayfaC72RE/8YfETSN117bTlRo/kAEQH9djMlipD/gL6FkjpdZcZOIIyNygEcewLJ8UxZR6eAITI0J/40MXbPMwikj+rewzuejxzuHE5WIVCeUGLf5b2Eu+fW2o1QykfDzQRNWijhoF6klZoqjJWL+oAnlVj7uYCgmHkfNJUKcj0gCdAzCP0HDNvB8gMPnrwRNgichHphEAkjVFvr714TXNdPISBLikrSinLLjqf/kCYuCV0Bw0xmwsrxkEoahs83xLiPpWLyq5Et5NSyRgahnSceFgpf8Z/2XnSqkWqMsjTW7SIeqZ/FSI9/1RrqCwoeN85ivIJb4WmjE15zLud80ig+jEVdGMCsJ2SV88TqcvqWQ2ss39YcXHIq8sb17U5HjfS+Alpi+KAtYPns63ddoRSbykrlj25OX8v/haxxUtWoJ/8WoZqennDvqtrAUpX1aoXlSL7aFYr/UD8bu5/z7CPsW+CtantVlNZMWpxH2Y6MVyu330KLLyx2SttS8iNYLQD4xfIgCQ62LLZykzFXYszHoUVd1KU5+9GyEh3nF4MTyWOhbG6G7GPClHm5Ad0Zh3rYVT3H+nclclKiyVaO4TOUaStVDHDFx42tBI0DnNF2Zl39wuz+tVYQs/8ZApH4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VE5lNFF1cCtQUURKcGcwN3ozUFB4ZHV4VWRhSzBNRFJVcVNJRk8zWWVkWlF2?=
 =?utf-8?B?TlRWQ2ZKWiszQ3hNSEVqUjV0MG9nSEg2YTE1VC9qVVFpbTJZNzNxZlJvNEJI?=
 =?utf-8?B?aTZmZ0JEQnRIckFTOFJzNG9PNXJ1OTkxY0xLVnZjMDROenBNTnAzOXdETzVJ?=
 =?utf-8?B?dnAydFR0WE5BcHNHcVg1QnRRWFpENFZJcVo2bmN4YzFjYXdjTEZXcmplR1BO?=
 =?utf-8?B?U0dGSE9peGFkWTN3NWwwV0JhSEkrT29wdmY0UHo2TGRIMjJybnNwckdFZUg4?=
 =?utf-8?B?bXg0N1hSSHQ5QS9hSEMySXJraVBvYWlEdzV6UmxMam5Db1ZncFliVUpjLzJh?=
 =?utf-8?B?WFp0Qzg1bHVOUGcrKzJ2bFptWVdQMkxleW5TZ1d1Rk5tTG04NVdjWjZEbWFB?=
 =?utf-8?B?bGdRMExWNWtiUStSZUFuSTB5V2hQNE5Qd0RDOHdEWDVIb2NnQ1ZPdXlGWkpI?=
 =?utf-8?B?UWUxOGw0U3Z0RVE1endBN1E5b3E5bXY0RDJkRDBwREJkNXQ1cnhOcithSGd3?=
 =?utf-8?B?QmluVm5OQmMyVHVSdHZ3amJzQWlSZUE0QlBsYlNia0YvWEJmTkV2U1dhVHV1?=
 =?utf-8?B?WlZBMHNXa08vaEllNDM0eGpsMXBpR3VqY2dUOHBaelZ3TFhQbjh1bzlQSlpR?=
 =?utf-8?B?cUJoVjFxQnUxL25SRjVUU01CdFZFb3FiZEVURm9LbEZidGlXWGlmdEtoWWxE?=
 =?utf-8?B?dmN5WWRpVXBRSDBqcDJpamRFLzRpMGc5MzkyV3JrVGpPemtaVXBoWVFWaFFF?=
 =?utf-8?B?VTJQSTJ4Vm96QUVpMVU2aVUvbW9pTmNraG4zZlRmWm94Rlc3VEg2SkNVbi9z?=
 =?utf-8?B?d01vQzVMeEdoNEtWZTBSMy96dU8va3pmNk5VY1hyUFZFVGFmM1BkMis5ZjFu?=
 =?utf-8?B?UU00M1hFY3IxckFXcUdlWUdxY2dPT2xiV3VDUElneUg2dGQvVWpiM2pkMndi?=
 =?utf-8?B?dW9xZE5QcHBlNmx6aUZwU3JMNm8vRlBPdEZUMzJCZXEvMlFSaUFOWnc4cFcx?=
 =?utf-8?B?N09yZlNMUmx0YzE0YmcxOTQ3SHJsLy91aDMwbVFMUVc1REdjSlpSSzBwSmU5?=
 =?utf-8?B?WEZGYzk4NHo0NFhMWXRmMVVWZ29Ob3NyZ2dEQ3Q1dTUyZTkzbG8zSmhUbHBh?=
 =?utf-8?B?K1FjeEs5K0liZysxN3VRU3Uyc1p0RmtCekhDa3RyQXVncUU0QmxGWHp4enpV?=
 =?utf-8?B?blA4ZDFHWHg2MFlEV21aU0hnSUlTcmh6OWpVblJwL0NCMjM4bkRtN1RoaWN0?=
 =?utf-8?B?M1hNTTRKRUlDTFBQdlZQMHFyMDdDRmlzRmdOTFhHRFlneDgyNTZBQ1JYbGF1?=
 =?utf-8?B?TjhjUXJOeFl4WXVCcEJsOHg5Q2lvMXN0ODFnNXl4RjVDMnEzVGY5R09GbVBz?=
 =?utf-8?B?L3gzTiswWFVPc09rTUNsZGw0RjZab2xoWE9BZTFHOS9CYzRQemxrOGJSZWxM?=
 =?utf-8?B?MWd2cVhuTkl5TExWT2pveTBpUlRoWkNJaEpqOUFYTDVaOGlEOEVyWDMvand3?=
 =?utf-8?B?R2FVdnNZVmIwWVRsR1l4MmJXUUlacHpJL2ZXcnlTR2FxQUlYWEtzWXFrd2VJ?=
 =?utf-8?B?T0lKWFhpemxCZHcyMFhuTkxmQ2lCZUE1WVFQMVk0R3czbklOQ2hMZzRiOVJx?=
 =?utf-8?B?bjVNcFZENXJZYlpUbEJYckt6YjJQU0FMVHpEVFEzTGJOekczMDNESkE4Q1hq?=
 =?utf-8?B?Z0JTVjBkRnBjVFpvb2dteDAzSmpXS3d3L1ZYUXRZc3BIQ1ZNMnR2TjVxWDhh?=
 =?utf-8?B?SWFvNGIzWEVLampyRERMamRIdnlFYzJHeDNGV0hUZmNCelhmNmUzOEZ2bzlL?=
 =?utf-8?B?N0NTVFd5WU05T2U5QlZoUnh0RnY2N2FqU1hPRDkrS0RKemRUMlJkalQzYk10?=
 =?utf-8?B?d0dBTEFsbnN0UXJaRmF6SVRQNlZBQzJSWlpDcVJsemEzRmpRdU5zN0tLOTRx?=
 =?utf-8?B?ZWtBcTJPSDhWVGUxSUlmSGtobHQweU1MdkFldHJuTHdkL3V4RlF3b2gwNmZu?=
 =?utf-8?B?MGVzTmFCVDcvYzBPZm05L0pUbGRpTXVRMFBVSjlRb0kxenlaZVZYNE12Q2Zq?=
 =?utf-8?B?VWFKSjFRSHNKZDBwSUNtWWxyNENUb2FwMTd5YWVJY0dPdmkzUFM5Z2FtMFds?=
 =?utf-8?B?d2pEblJuS3RVNlFUTlFZUUk0Q0xkQ1NKK3NPb3Frem5pRjdQWmR6bS82TVZo?=
 =?utf-8?B?KzdzRElKaHFUQVlOMVhRYUVwUGlFcWx2SzR5aFBrYlZOUmFmYldacnl5YStH?=
 =?utf-8?B?aURjNzdXRzJwamtrdCs5WFN4dUVnVWZDbnNUcms2L2NIWDFUcDhCai9hK1Jw?=
 =?utf-8?B?Mk5qWlJ6dkF5WWVVb0c0NUF5bXA5a0xTSFpXTmY3cVY5eHdaRDNoZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2a499d1-2b90-42c2-4705-08df51bbfd27
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:06:35.8606
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6D0HeMGJ2DwjUoEDoudhzyM8tClf8BrRRbSa5nObJKARfwBJQWf066oXLrao+41rwckL80gRoEAhWOpi5Uamog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6893

Userspace compute drivers report a handful of static GPU properties to
applications. For example the CUDA deviceQuery sample prints the number
of streaming multiprocessors (SMs), the memory bus width, the L2 cache
size and the maximum graphics and memory clock rates.

GSP will soon report these properties as keys of the GMCAPI static
config, which it returns in reply to GSP_INIT. The first patch adds the
keys to the GSP_INIT response schema and to GspStaticInfo. The new keys
are all optional and decode as None if firmware does not provide them.

The second patch appends the properties to struct drm_nova_info_gpu. A
property which GSP does not provide is reported to userspace as zero.
Existing userspace is unaffected, as the kernel truncates what it writes
to the size userspace passes.

This series depends on the r000 series as it relies on GSP_INIT, so it
is based on drm-rust-next with the remainder of the r000 series applied.
Tested against a new firmware using drm-test to ensure values are
reported correctly.

A merge request will be raised there for testing.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
Alistair Popple (2):
      gpu: nova-core: gsp: Add compute properties to GspStaticInfo
      drm: nova: Report compute properties in GPU info

 drivers/gpu/drm/nova/file.rs              |  6 +++++
 drivers/gpu/drm/nova/nova_drm_unstable.h  | 27 ++++++++++++++++++++
 drivers/gpu/nova-core/gsp/commands.rs     | 14 +++++++++++
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  5 ++++
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 42 +++++++++++++++++++++++++++++++
 5 files changed, 94 insertions(+)
---
base-commit: 594391a32cd30bc9ec863db1b310bcbcf370bfac
change-id: 20261204-nova_gpu_static_info_v2-e353310cf405

Best regards,
--  
Alistair Popple <apopple@nvidia.com>

