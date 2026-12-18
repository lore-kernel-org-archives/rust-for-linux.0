Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617507;
	b=FnE9leuk9dkOK1Z6dpWvM7d13lrm6pDDE/O5iM+I+lKxFjy+h5vbUTtlGmHPoC4DwMy6
	 kI72ZX41KEwOAcef9DEwSrV2lfVQWztgvFMMygQ7TUF/9sZE62Es8eRRJN1qUAA5XNyRL
	 +BneJ/6MCw7buyVZh7HjBJSUdJJoIgBEJNCSZJ3g10bALfZBbsNkP26nWrnEVmVWRQ9yr
	 Pvny6r47t39m95ToqL036xfzbBqatR/PTf2WFrqJJqV6ky4oJXi15jzWmFU1u1qJjFEfS
	 Njc1FK77v3f+tRRBCFKMgMx6N0RDmnH0ISj/SHZ9wPDUnLOQvoQ9QxB1n/DnfsrLVcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617507;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:CC:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=gTMvhNARy5CqcHyRNjmvG8X+rfrHKqvhi2eYCAZtH0M=;
	b=1te2Ma6TySSBS6wnHg9nyNxNkrdLTPisrf3TbA7BsCfALBfgR1vUJyYSt841d94o4kSh
	 NiSFb7RYx/MTWl1gxivLQVJsZyJVUXEfJP+RTcn+vwYMJLgC/VfjAOggaATWKXXYY/FWR
	 c5JLDVAiwfL1BPQJcgArE9yIABYYg3/bPxig4eGeUVpfyDPAGnS9HM25Rz0nL/K8RDTTS
	 AihOAHjqNFy/b9cqVevSTEBx5rqeEvrqv7Tg7a/XI4TcnuAWCda86TFQx/Ew8snI6xJON
	 vGITwEybPbOmJWbhzKYd60ELJQxeYQTnFGpTzgv0+vuvD0MUiWIGAO0N0Xx/n0Oz1SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OppRS0H4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.60
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011060.outbound.protection.outlook.com [52.101.57.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50072606A32D;
	Fri, 18 Dec 2026 18:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50072606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OppRS0H4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mIFWDFGM1jDL+v0GLB4h5QOOucUX0NSm2lTpZD3SAmB4lf1V4HUuQffM/qZrU9I0iLcgCEkRHkXR3ZSqJsn9HbQvt6ij09WddCdX62ar4UPQkxgq+e/fhH8lxkKcDQWIN0SwQXKc2fDnaLQGFn7gx/NcmR3qqSQGD3Fxq2gWC+HcINVTLNcWG7PVkOfRqVg3VH/TmmbfsIdpPbjo1QTMNDxmgRIECRyBsioGeAVxc2x/DdhLflx2VSmjfl3rjyKW6xLZu3wuYfrQkhboiRLnEFrSE7HHB4hzaEpZytJxEMTwVfgs9VhLE6RW4cHPtkPqWmx8ZB2nCKZHlRy4p7CYvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gTMvhNARy5CqcHyRNjmvG8X+rfrHKqvhi2eYCAZtH0M=;
 b=I7ilG4rSv2T7yPrXX5OypWP299syCPkB9Tu5c7dkuU1JJ4fSG/DJglrC/vHULq3MqkqqxFHGLlf6SMBWhQoNMH4555GgjeXTA/exMwzAdh4E0NYo67L2cYmGmLS3fB1A7r3h0nu6mu1ZU7B2OqX7Eidawpjp2J/FIIQyKaL/zqxdSEDsCBgvKQSmk2xyigNIIbNCPDqPXLBO4ePUpatZyFTj38qbfawSoTJW9Dwmzjs3J0pw2MsaWaNH+7YuYg3g/k/IyRc6ifuolLociq+0VcQwyw7aRkP514DCykB+jCJlkCYd1MtuuaLy+/07Xo/06hE2bguBNELesc/u9kupHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gTMvhNARy5CqcHyRNjmvG8X+rfrHKqvhi2eYCAZtH0M=;
 b=OppRS0H4wY9/FFnmaASYza9lgTvW8y7UXYYXa9sidG6FmK8C5h0JY/RrnpBVsyN61UBz0mSTRywgly2NV6EP7Q0WAEoXfNjlQYo4pE7CT0idt1wqXqnqC1c4pP6LNvgOTBHm/ebpxp3+zVXsWQf4stb1ZpJKOfd61rDAhDlPTbU=
Received: from BN9PR03CA0569.namprd03.prod.outlook.com (2603:10b6:408:138::34)
 by PH7PR12MB9103.namprd12.prod.outlook.com (2603:10b6:510:2f5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:11:39 +0000
Received: from BN3PEPF00022BD0.namprd03.prod.outlook.com
 (2603:10b6:408:138:cafe::71) by BN9PR03CA0569.outlook.office365.com
 (2603:10b6:408:138::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:11:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD0.mail.protection.outlook.com (10.167.248.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:11:39 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:11:39 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:11:39 -0800
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:11:35 -0600
Message-ID: <0d2b8f8d-2260-d14b-1913-5928d71c48e8@amd.com>
Date: Fri, 18 Dec 2026 10:11:35 -0800
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH v3 11/14] accel/amdxdna: report the device type
Content-Language: en-US
To: Mario Limonciello <superm1@kernel.org>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?Q?Christian_K=c3=b6nig?= <christian.koenig@amd.com>, Jani Nikula
	<jani.nikula@linux.intel.com>, Joonas Lahtinen
	<joonas.lahtinen@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>, Matthew Brost
	<matthew.brost@intel.com>, =?UTF-8?Q?Thomas_Hellstr=c3=b6m?=
	<thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, Zack Rusin <zack.rusin@broadcom.com>, "Broadcom
 internal kernel review list" <bcm-kernel-feedback-list@broadcom.com>, "David
 Airlie" <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, "Dmitry
 Osipenko" <dmitry.osipenko@collabora.com>, Gurchetan Singh
	<gurchetansingh@chromium.org>, Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet
	<louis.chauvet@bootlin.com>, Haneen Mohammed <hamohammed.sa@gmail.com>,
	Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>,
	Min Ma <mamin506@gmail.com>, Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda
	<ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
	<gary@garyguo.net>, =?UTF-8?Q?Bj=c3=b6rn_Roy_Baron?=
	<bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, =?UTF-8?Q?Onur_=c3=96zkan?= <work@onurozkan.dev>
CC: Lijo Lazar <lijo.lazar@amd.com>, Ian Forbes <ian.forbes@broadcom.com>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<amd-gfx@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>,
	<virtualization@lists.linux.dev>, <spice-devel@lists.freedesktop.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-11-d86f404866f2@kernel.org>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261216-amd-staging-drm-next-v3-11-d86f404866f2@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD0:EE_|PH7PR12MB9103:EE_
X-MS-Office365-Filtering-Correlation-Id: 00e0413c-56d9-434e-a358-08df5d325cd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|4143699003|11063799006|56012099006|921020|18002099003|22082099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+tiXIMCBrOBYyE2+F9JxqLQ2+Z3yoM6CuRejkkqvs4azDzC6l92pF3Tb4qNFReAUD2hMrpotDSFUpbcu4Sm68jTVOy1d324nxf9R3WgOXTCIRWPDN0d2ZzwlRr8sVZ4V+K9VZQTZUDF3cwY8LTO6C6sinC7mmmPYS8w+god2K8qnbz7yT0wEFsh+BNYaNnjSLaPFxbexYRzyxxemwXOYPX1MeE3VZyDVjznJUGTSebEGtp6pYKJHPDbKlO7HbqE7/QWrLbenH9lqPQm0XKaDHTX0To7vR1J3mLgEP7MUyzWf0v4BKTGKcU97fRpJJWSgk7AOjqc/Nu2nY5CYc74JDzFaOV1SUAce5O7hlRiS59BuTJZsp8k/jERUk/N9km57X7UcUNjuy9DlqetqkwOQ2E0oRCjnkcJySPY4/k/Gnsdqjn18ZzYgMrvqOvphM7qsJDFNpPa5ZLZH83IaRqY1Fliz0cH0AADldYhbvYDCsk8jbR44kH3P05xsDzM8OeYUTJNofBRqGxIJYjLFSUPWUrfltT2//zPepBaPl/Vkj2/bRRcPm3JOsi5IjXFTeJqLMpEyr5IRnfydSkXSu2/YRjhuMg6RUjuh1AfJgTsW1KhCLFqInxDTCKBo9HLhgcquK0ka1Cx4Coskw8Rqz0gDjBpFYirXcA69Ahj53GwDzt2iQkfqkgjomX8YFgOf0i56GAvETh4jhvPhlDC/wEZrXcwWpbHCKMrNpDxv/vJld+krzStDfHWW2qo/Ur1cuS3X
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(4143699003)(11063799006)(56012099006)(921020)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yYyIuPcbrVnndm/GqPuVeVlafgxvVEoem8lHikCBA+cXOJiMAlNMvPMpK9eDTT0zAtppx3ELj9+JN8oL0bn+npWa78VvexeTc2VQyxPxcE8O2yo/jGbVB3DXjqTDtyUsc8k5lKinAjNQxn53x1flvj7o/uZnEqRzA6kJixvoR3ZrxXrXDQ1CwPhX9zNQaL/XCxkGPkwHqZehSgjRqxJUm5N49WPrQ1r5tt+aovp/JOj/U7ffPuICKLihZxekzR78r9B2ld+KgJU+9yKLpK+46TPFq5xrVEavwTCjNO0+XYpCbmZ2o5k4X1TezPV0JYArx1bW8pBzxQjY2d2sC0Tw/ly6BYqyWdboB7pMHQ1hZ3P8bEI8ENHdkjHCXMYkX8Nk/0wv+xFN//qTYD84LQCZmWXuISHHQ9/qUiYJ5CqAwr49q5ysKbNw9ZC4ZYO0n8Xy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:11:39.6918
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00e0413c-56d9-434e-a358-08df5d325cd9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9103


On 12/16/26 21:52, Mario Limonciello wrote:
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute on the accel node reports the NPU as
> integrated.
>
> Signed-off-by: Mario Limonciello <superm1@kernel.org>
> ---
>   drivers/accel/amdxdna/amdxdna_pci_drv.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/drivers/accel/amdxdna/amdxdna_pci_drv.c b/drivers/accel/amdxdna/amdxdna_pci_drv.c
> index e4688d7c77e10..fed6e883ffa7a 100644
> --- a/drivers/accel/amdxdna/amdxdna_pci_drv.c
> +++ b/drivers/accel/amdxdna/amdxdna_pci_drv.c
> @@ -459,6 +459,8 @@ static int amdxdna_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>   		goto failed_dev_fini;
>   	}
>   
> +	drm_dev_set_type(ddev, DRM_DEV_TYPE_INTEGRATED);
> +
Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
>   	ret = drm_dev_register(ddev, 0);
>   	if (ret) {
>   		XDNA_ERR(xdna, "DRM register failed, ret %d", ret);
>
