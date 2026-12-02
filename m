Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181992;
	b=LPusrG1aLZv2+js11o6k6JUPbHK65n6brEFQ4PcPuq2k2aXs9SVvoX1SwIDUXv+Zas0z
	 EkOelMwUY76RbnLS0lGEcLYu8Ju/BK6Q2vkfmdAh7Sa84YYLsT526cZDfedwh/xezu4nu
	 /mjfHg911X+5Z5ZVW9CG/mzsDJ6tT/SvbXcHEP9VtWaUjlsC1VUIgSLKTE8OSiuwMEziS
	 C5TT1lclne7T+Cy5Egc8BFGhW1K4EzUa9huY6v0a1y8R80N2uBnSm4wkg3brk7yjUw81I
	 XMPQc88hEt4+VzPieWsqARbxtpwzmQY6MFeEUAO5eNbxqkFrHZ8YvLSVKgSVVsYeS2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181992;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cf8byvwiw+0Kw4olI6K8yaZMhJhYNWXOr1vQO6HRrZw=;
	b=HUcAOjAVKFA6BHtgsT76rlsr6cIvZ/adeRHUOV6gV4+CUK7GxbDbN/IYFC1uimP3qtkI
	 epdAUbKImRX8a6fopzSqOYjHYVlQvFdl62nWXl7NAYUVXsJnccFalXjCkGNUurjtqFB+/
	 uwqF5h8XCDrqBoC7WHM4bIFRzp/zcpOOesJS4ZymcG7Gbk6XRTuzlp33bcuSLpNV0HPZq
	 T0spPuoTn/gSpcGFsflO4fvIxj04uey1zO+7g5LBDta33BBKksA6JtUqaDkwwb+ihrhfa
	 fusSKmeg/Oduh5yVjXglbGk5zGQJf5lcDfnIqoK87ROhOxltKtoeo68jJA4ijYJqRSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.135
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023135.outbound.protection.outlook.com [52.101.127.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E7C606A33D;
	Wed,  2 Dec 2026 03:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E7C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vXgjsHkbyoQxIQJmfVWO3Fn4HzazoSx2JNX34yRpyE0w5R8KRujk3Vwj9ZADaeTTg5cInHMaFPT7B/SFoze9P/IVf03DokVR1Kz4zVmNPDuC4JrXxD+QOJud1c6aTSfW2Fm6MFL/64Gbv0yhTPgDMRA83VWU/NDfugOi4GBPu9ThuURo51ak83n0zjy0UcQPwKwz6VVsowAYUtBYideem1nm4blHViLx0c7xLuAcbo1Q8iqzjOt1W8LsC87PZRkNZTl1U8XEYnAawFDqPxMvwpK9Oia0/vlSRw1W1T0Sh9uNBxPk5xQ1Io3UhrC6qUygcU4zKqa3LQwWU0gqPtyL5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cf8byvwiw+0Kw4olI6K8yaZMhJhYNWXOr1vQO6HRrZw=;
 b=ACjlYc4u1Lan8LIyjNjfe8w6r4ALzGPMnCqHFDl/C9QA8jDib3hGq7cmXGI/gDbW5xU3iQXDeCllNai4nzHDYaC+TMrnA7Ih/Y8tTD54z/LzQxikplgbNpgZUzVFEHXdM/fZmcbYS6aLQPDwIH4p+MJfC990qemG5tbZhuDIbkI8tT2XoOm2NtURVHwb2pbO82yx5PZA+ONdhQdYTuAipLBj++nB6rswwR5W7kZCIK2rMoJMrWW0PZ+SFDI0NqmYbpsTKhyOJrZ/pt3VI2IEQfn70M2zXTVr1foXkDOdfxu4SVhVrlZ1StyYATOo4fcwd6YkPv9fEVMqGOpEfJq4mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SG2P153CA0039.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::8) by
 SEYPR06MB5350.apcprd06.prod.outlook.com (2603:1096:101:6a::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.4; Wed, 2 Dec 2026 03:26:17 +0000
Received: from SG1PEPF000082E8.apcprd02.prod.outlook.com
 (2603:1096:4:c6:cafe::4d) by SG2P153CA0039.outlook.office365.com
 (2603:1096:4:c6::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 03:26:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E8.mail.protection.outlook.com (10.167.240.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 03:26:17 +0000
Received: from cix (unknown [172.16.64.42])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 276D7427EFDB;
	Wed,  2 Dec 2026 11:26:16 +0800 (CST)
Date: Wed, 2 Dec 2026 11:26:15 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com, steven.price@arm.com,
	liviu.dudau@arm.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, gary.yang@cixtech.com, fugang.duan@cixtech.com,
	daniel.almeida@collabora.com, aliceryhl@google.com,
	p.zabel@pengutronix.de, daniel@fooishbar.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com
Subject: Re: [PATCH v3 0/7] Add initial GPU support for CIX Sky1
Message-ID: <aw-P12DU0yDI_M5X@cix>
References: <20261119123850.2994625-1-cunyuan.liu@cixtech.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119123850.2994625-1-cunyuan.liu@cixtech.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E8:EE_|SEYPR06MB5350:EE_
X-MS-Office365-Filtering-Correlation-Id: 0df24c47-2ddf-4f52-68a6-08df502406be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|7416014|376014|1800799024|36860700016|22082099003|18002099003|921020|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	giCwD8C8HGYTL/eRgigx1v2wLypOuRwU8xeSUYWX+bZjNnSMqy/ozsIbDm5Azp+OwG0tvStO6R3NWLtiVmZjsupyY52zqXlfphyKTunkEJvmwUZVNhR2po3diDvAT1nZMOleRBRB1zem4pPFQEjOnTjbrDLF2COcVTl0jNSmWQsDTX6CzXagQhtA9GLjcsh/6l0+LZQv1i3QrQegmgz5zeSaiclxHEYvhQXAfr/n14f8X+8OjMtGWkP6zoRcFEiYzG+Yab7HpqLpSEDFpa7WYhLHp/8nXVKkSGj8FFedeGePCWuM6gSZw0dPjpKipNjNn7NNTUTLL5hmerlnmdKCDGSAp8t+XiOuJcce+Kbt5cmjje+ARBOsQav1fCzDjcYotRvygEzAl2jcXGkM9pwTu5HRmy62GN5zp15Mz+cnwNr4kukJV7q3uEjmuLu3QGD+smEVC7bewC661ottVxf3c8Yav9SkmQqj6b6MUN8RWAZf7pgow2gVI4x0j24Ip2mIveV279lU3awBI4h/nhG0B4vRunyl89oaDHd6xzM6b4jxj4SK+8v40grcgEbBqCDSlwLunNeEfkCrESLeQORRj9lSL04y08JJZs6CeaoBGz3ZXW4olArQuN/9774ndKVwGpQ2X9qPl9fNnqCzDruuWPStPK/EOAudBlXhVAfbS9eEy9GCjE9lnerY06XXJv54jq4or8/CFaYz2amGRDNHlA==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(7416014)(376014)(1800799024)(36860700016)(22082099003)(18002099003)(921020)(56012099006)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b00h/7lk0VhVhEolW4Sy5rRI7NmPba2xGaMfgGWrEO41N3qB+O/W5QmEkAUrKBsiBBc2EdWydY9dsTKTlnLonyYr3GbWtDcXTXFE0ExA6e7wsbBPBScV7WOlvoH1usI9vpqq2Gxjhk3EKmgYZ43/49vjPzW+uDJBhP4PyQJ+8NAHTG1DdPB7NYswQ6/mVsDfElEcKa6nn1ltUtkhmtcJ4Etl2MCHSODshEWrVpFsk2ugIzTzF3THWXSltFUFWJc4wSv/NGEToVAIxTTAMCroOj4A3P0PBJ+MIpTZlFpyee5iAb1t3KblnCFHUnp3Etx0RU03lxXUKNfHzJICS1ffUsT4CLJzHBnq/XZOii1bsxHedsUN0KsIvnxt9PTTzHzFivQPUFwpZALgseoutm3QmgKUB5xld5C0LLdSLvrycI9RrTcbbeDwPFIg2r5nZawH
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:26:17.0249
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0df24c47-2ddf-4f52-68a6-08df502406be
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E8.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB5350

Hi Liviu, Boris, Steven

Gentle ping on the driver patches in this v3 series.

Also, I noticed Karunika's Mali v15 series [1] adds a generic
devfreq_disabled flag in panthor_soc_data (patch 7/9) and caches parsed
GPU_ID fields in ptdev->gpu_id (patch 4/9). Should I drop patch 2/7 in
v4 and rebase Sky1 on top of Karunika's devfreq_disabled and GPU_ID
changes once that series lands?

[1] https://lore.kernel.org/all/20261124161952.1053586-1-karunika.choo@arm.com/


Best regards,
Cunyuan
