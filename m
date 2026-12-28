Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798457104;
	b=3vu9Yp+k4AjgZe3HJf23livFrINUA+xhT2FpPN/EMHkQpIfcJv9drxGHoaKpQk8QOrG7
	 gC3nSTtKkUBXTMMOOI7wZKmjBZ9oZg5i29vbp8kTKKtS13x4begDVVmFF/muF3hizOgJV
	 ohcF+xoryjJV/CcUUttnI2IqkBGt9SSG9t+nCjKy6f8DhDjt3vM3MDAMJjVG8AU9vp8H2
	 ol6cHHF7jsbhfEt8nZka2lpUokaeM3lY2bqUIbyRLTjtXDAQoCfVVNQLYA+Mf6j5H3H7j
	 JW4sSMmWW1MgUGh3od9e8zCGjJOdP5aupuZ2wIHmPKGKFHfawVa6F98nSOv/89jm8AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457104;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Fcui5pU4dlDI8/6Nfp+/ust8ytR9MUg6iO3yoQV7oh0=;
	b=UWeCk75Vvm/Qx42K+6GDf+l9pH+pGmQmP53wgWdEbA8f9RKY4/zcheLZR4qKGUaV0e14
	 kBs03Bv0DCjoNMKFZ4iLMJ4nyfi9NpT3V2rSG4kFZOHshggwHH58BxOilew42dEC+jdpl
	 DcSX9u/vbO+Rd0uWnhZH5v9hkGyoWYEHJEGwCA5BkTdrS0/L15PiOMDxh+k2Xn80RAs3Z
	 sIr0ZlJ7sQPTWCzh3iaMmDbdMxFDOdZsVTedGZ1jM0WbVfk5+LVC12bWDEDMTetAgnuqO
	 A7m1bi58qQy7KRAIdlzqczQ6B0CcSvBvrYYlWK/G6T/kr9bmdthSOgGUkmAhybL2pQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=drSYWJVf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.1
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010001.outbound.protection.outlook.com [52.101.56.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23520606A31F;
	Mon, 28 Dec 2026 11:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23520606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=drSYWJVf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MFgksKuX+ip7Gn8c+tCz3EZP2/twEfe++ENUIQz2fl+aadAowUc8/+SyNHRzrHKw74HqfjUk+Sk3MRdVS8OKw3uSxvT/URXLXDWTLpP8I9vX2GEshNh8X17SYz5z0GNHI7lCvJeasuJXFbp3mzCVkjxtHd3dr2QJxLribIIL+CIDe4Fu5ZlsGgcaRNVtnyPYTc4n5yD/vxVpjuSMer52x3+6jR3XnpngjfkyeiR3LgRvV9qhQoNVL4kIMCGuuZtUPMwix2EcVvKe5eXWhY0C0jenmWuSF5CoGzw7xfFvq5Xrs01guSlu3a/V+B518fZx/AP/M6Hpp4fYIcrjyT4eRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fcui5pU4dlDI8/6Nfp+/ust8ytR9MUg6iO3yoQV7oh0=;
 b=YxGg/0jlCCvOzEV5fuEmpf+2kfIBS7KCXH8J5yjKNOA5EU0uxhlKavFwI6LqLEzGeEyxbePoCkUaO74TnsrtvOnUGueSD95n48Q6yt9Xs/aGbLNjGLUfFE3ZL+Mq5uk16tGQ8t6uTwnv0niOgDH18XvPweOHnbDDtEEqm7i/1l6XtaaAwkeZHC0u/V0TmN6K7byFeg39fJ0yUPw4TOj1/36taTtQUTvWX+LRrXHZeyKZLlMsUPSbR/j4TW51Fe+zt9eKjJayap0TICn8PgUlYwGO1JnJ/v+vugM+mp5OAzxnL3Rx7k8SifBvZRbzf1a+QXcbBvRUgWjE550AqT4ynA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fcui5pU4dlDI8/6Nfp+/ust8ytR9MUg6iO3yoQV7oh0=;
 b=drSYWJVfDnZYV5H4DdC1bCmvAS7ahlkDtK7IeoBHy6OdWU9WVfNNxeYP00E+2ktNSi1WOP5tOKsGisgvyDKRr/MyRg2/nw1adhxMKkL6e8R5fycqI/9zyHROzw7MvuBiYGggG2hP4x9FMUttFurGLdR8ervoS6Ca0fw229D8yMlBGaHk9ljt3luBM9KnWCyoLfjzc+IZtTtuMCxFA6YabNIFq8vqatr4QjFqXKLaTdvsQlGhrynqlCuBHMwCYDuTXKno/AfsSwpd0MbvgGl0jQxgg6o53Q8sswifiQi6emXrRgyBq63RERvq0e58L7UBmZSQJwfWC5tNeF9nup/8JQ==
Received: from IA1P220CA0046.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:462::13)
 by IA4PR12MB9785.namprd12.prod.outlook.com (2603:10b6:208:55b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:24:59 +0000
Received: from BL4PEPF000003EF.namprd04.prod.outlook.com
 (2603:10b6:208:462:cafe::45) by IA1P220CA0046.outlook.office365.com
 (2603:10b6:208:462::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Mon,
 28 Dec 2026 11:24:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL4PEPF000003EF.mail.protection.outlook.com (10.167.249.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:24:59 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:24:41 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:24:41 -0800
Received: from inno-x280 (10.127.8.14) by mail.nvidia.com (10.129.68.7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Mon, 28 Dec 2026 03:24:36 -0800
Date: Mon, 28 Dec 2026 12:24:33 +0100
From: Zhi Wang <zhiw@nvidia.com>
To: Alexandre Courbot <acourbot@nvidia.com>
CC: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, "Benno
 Lossin" <lossin@kernel.org>, Gary Guo <gary@garyguo.net>, John Hubbard
	<jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>, Timur Tabi
	<ttabi@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>,
	<nova-gpu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH 0/2] gpu: nova-core: update to use r620 bindings
Message-ID: <20261228122433.05699499@inno-x280>
In-Reply-To: <20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com>
References: <20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EF:EE_|IA4PR12MB9785:EE_
X-MS-Office365-Filtering-Correlation-Id: 386dfda9-58fc-4742-12d7-08df64d53522
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|23010399003|1800799024|36860700016|11063799006|260925022911599003|260925021911599003|260925021311599003|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	AEqroZHsCeEMswwhk2PdYn+5S1pD953kcJPYCkkfYovXZzUpI2ubKTYDiltoO8H3WOAwbDBxL83JeXrWhz8WQKAU1jNtOTA/s24HE9IkCX7o/zZjY0xcfC6baDESAvuJMYDhzoiY+ebCBRBYRm0xE9+FT927CjYXayeG+doEhalEJ/NxAu9MS/FDeK0Bql87+/7W94P+hNhqlKI+RKzERAgY6qmp7z9K5+DTYcnccjKGbFn+CZEtxXvyPMKSaRHsvsXbxAkJkhsl353oUBKrJ+5f99O3UgcjxE+cNVrNmmPyc9rNtJ446QdG9pxnrIi0n5K79gpAafVSfAA6R4K0vcpiZZaiHsjUjr5yaZg6kG4rHYx+2O2A0ffXPHMU3CiBqgcU7U3FXdS4gNOTGyAql/dk+gxdhGG8PqAO0UtH9SXYVmm3pAggaKnpB/C9OPUXZKTe5g8lqqRGKwIz4Mxr3C5q9Q/XF6u1oLYhCep2rw4TD+swNz7H3x4Ii04/tdIkFFCmvKsG819Wwje88ztm62rA7pvfyFvr93KtIGBCOo+S4oBga5D4cgYrwyWhydm+JHII/Du1HRbphTnX8qYTkytaJgrBVBUXR6LQLBbzoXSf4ci9RG7HMMk+N71lCmKfmwuV8+8ixRTNmN16AC0+LKCIAfNrz0mGen+N4HZ5yg8TTxTseot91Ou94z2OKqcq
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KMKTJ3vI3hie+kRBmdyKDd0golHh+xEf8OdZYesVjyhHkVCPdjrerkCsfexXoytUf8OiOESqCNLVh1pW6/yJ+a2zkCGxPbyRygWfW1OuDxPkLQ/Dhxuf+2InDGdU2yiCkxOioPMRMz4h5GDPcwLj/DpsCdVg1YAo5ELQqHJW0HDrbsYao15pANKC0S7BPkw+kGNUrUi5wduDEARf31OpjtmrqfKzh3AHppn77k1NjL8We5TKxnJRd2KXb+RvNhWoHO7GTP/oXVUi7uW0rh+wOIy6f4KS5w4u+KxG4UofYP1L/olJU97umt7MWLdRRYvr3PE2xXdUouj08Q7XZ126JsUMaFgyiF9uu6bk51YenqJ82d6FpejgVEYW5xr3BitfwEvftD6yxoPWCZJ9n0/DD216XWO+PwvnByd1Html/fo1lOGd3GJMua4lmqNKjLmU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:24:59.0449
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 386dfda9-58fc-4742-12d7-08df64d53522
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003EF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9785

On Fri, 25 Dec 2026 11:22:21 +0900
Alexandre Courbot <acourbot@nvidia.com> wrote:

> The current firmware bindings are generated from OpenRM 615.71.09.
> This series updates them to 620.70.06, which is backward-compatible
> but adds a couple of members and command definitions.
> 
> The second patch works around a bug in LibOS2 for r620, by mapping a
> new buffer without which the GSP-RM init task crashes early.
> 

Looks good to me. Tested it on a TU102 and it works without problem.

Reviewed-by: Zhi Wang <zhiw@nvidia.com>
Tested-by: Zhi Wang <zhiw@nvidia.com>

> With this series, nova-core probes successfully on both r615 and r620
> for Turing, Ampere and Blackwell.
> 
> Based on `drm-rust-next`.
> 
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
> Alexandre Courbot (2):
>       gpu: nova-core: update bindings to r620
>       gpu: nova-core: gsp: provide OOMRPT buffer to GSP-RM
> 
>  drivers/gpu/nova-core/gsp.rs                     |  9 +++++++-
>  drivers/gpu/nova-core/gsp/fw.rs                  |  2 ++
>  drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 27
> ++++++++++++++++++++++-- 3 files changed, 35 insertions(+), 3
> deletions(-) ---
> base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
> change-id: 20261224-nova-r620-06aec0535231
> 
> Best regards,
> --  
> Alexandre Courbot <acourbot@nvidia.com>
> 
> 

