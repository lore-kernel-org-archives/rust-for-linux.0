Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797752384;
	b=NMXgGwbYIVG4yHqVauJhSBasOKzj5fb2KBymMejKCxjie3zZh6XALLDzw9beu1UbgDyO
	 tZikfuEDi0QDNf//Wsmlo9vzzVQvU7QpeNg506/4uayUh90BLnSIUYH18SXlDBkwPX1IE
	 FP6SVTL6J1bINlLlNR52E6yLNX3WEmXEDy97tFZ3ZObcpPcA7pMRa74+LGFrZ9Z7T2j+B
	 OYI/0eUB/MSAlwF1qustVLdJNVJ0hkQSGbXE4OIFcTm0BknTwvbX/D6358+tD5/Dg7UWg
	 W94wC1NOXf91RSqmG1kQgYMV3VYdNUvxo/VpmgFcohK6oX7Ns5yMnfmCdDvcrziOizw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797752384;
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
	bh=/DuUQoOzAElP8g5D/pFfU+6RBiYU1dimiijRO5bSNVM=;
	b=FCrmgseDx7943h5tH3KfmgwIxV5RzFUGG46zv9A/1tpN0kIoZA+PTXAabSQEunp4n0NS
	 WyrIjqEWF8F7UR1raPc0Mx+VbE5qi1ZhlHOb+eKYRZML/vzBzwafegfS6lVJLfXFvrB/G
	 9fpIt+pbAd+h36Ziwmj/vLV4l8LC2gYWF0+vcHOss3kJbPJh6YrOg/zo3SGjhVAalk79s
	 5p0pjeoa+SG7kI//WotD17AimKS+l24X26xa+Oe+FWCmzO7JkQK2FeRdr+c2BmiugBnyM
	 jdIBsCQoEewoGWfJNlmwVKRoqsmGhsdmkIRsLl99ewNpY0O6d01ZrNVc/wCc2dAr+Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mTVh5fJe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.2
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010002.outbound.protection.outlook.com [40.93.198.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88C4606A31A
	for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 07:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mTVh5fJe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BFT7Dsx1gllVyCwUdzSXej8EIBbjql4FPiZTGhQ0KpnvEl9SYSGdlOjFMiIZfqpDmAbIsrjidlq/5Gx2YD+ybqF+HvcoQnyq3BLX1TCZHPT3Qu5jIDiZTKwDEFDvwhKRy+lCK173XiKUJmnEjZpKGGfIubC8Z0kpyAqaQC7fC7u1/gaUxOzrN3CfLMAkU71qWKbgNCXUXOz6B3Q8Q51uwrhNcoG3bEdm8XcxkyOWv/55T49VSc6x9oi1T4xeQgVcAHGq60+jmew02Phb4DwxGaU5+vU+uYsxT1Jxjltve8UFe5Tc5IbElqUIbLRjWYZRIrZJHGOI1JhgF2BfT1r5lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/DuUQoOzAElP8g5D/pFfU+6RBiYU1dimiijRO5bSNVM=;
 b=LpcMr6nQe/I9hcIDGfp7SazMMlkslUbwv1/ZiY8e5bHOG46aoiQqOOOCID/RxLObQRHKsMjClH5lQGfRm3XQAolkbF3KQNjUUQJ8rDWLTtQEZahbvYhh7O0frT2X3wiIOit8gArPQB/k0c7ykRYcLbiclpYfJyqFwxTzZQb7Armbcu99R6vK94Twud6UU9c7ZzeUigFDt5iIdn2AZdRWKIvY/E9SYoSYTnsUmNKY5hT/ZG/mZMLNX9BKBLNWv28gjQYZYwJhFGrCCVMNca017zTYkA0yqgE+rPnVAKxKkBKWsDgIGanRAYUUsQD6FIosprv9ah7kGNWFMllfOtceCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/DuUQoOzAElP8g5D/pFfU+6RBiYU1dimiijRO5bSNVM=;
 b=mTVh5fJe4bnOaPSA/hYioOMKfVPCmUsR4tbrZMoBNd32sdn+yiu3uaZLVdFrL+6EnFwYvfNJrLJYUj5oyLWfN7BSNnCEu0ciEyK1sgNAmTCZSPJib1SqLRJGxKuh4hecA/VwMkGg6TeAhqXbk9k82Zbf6qnzKNFm8l12UW1Fr5/86+Kr2SP8WtnuHxDxGePvHAujf2iwkHQFzcYJaTpRaImTFU8WbeO6ZdhEQnQ3dc5Q1lTKiPPmOSZGx19A/W2vheg67xC6w3/5hPwovcrkl5jkfxwNCNHsQ2colgmHVKiotyDFqaVryix3d77KRLcNx0TWM1VLQWKwx7b/I6ToCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8972.namprd12.prod.outlook.com (2603:10b6:610:169::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sun, 20 Dec
 2026 07:39:38 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 07:39:38 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 16:39:35 +0900
Message-Id: <DNPE13UF5PA8.2PQJ74Y0X5PW0@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 <driver-core@lists.linux.dev>, <rust-for-linux@vger.kernel.org>
Subject: Re: [BUG] rust: dma: Attrs::not can reintroduce
 DMA_ATTR_NO_KERNEL_MAPPING
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
References: <CAESH5odB_YXo5wsY5b94=nXVyUk6R4xtSSaN-_xpZauMTPPs2g@mail.gmail.com>
In-Reply-To: <CAESH5odB_YXo5wsY5b94=nXVyUk6R4xtSSaN-_xpZauMTPPs2g@mail.gmail.com>
X-ClientProxiedBy: TYCP286CA0157.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::12) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8972:EE_
X-MS-Office365-Filtering-Correlation-Id: 0bc1a83e-f35c-4341-fd8c-08df5e6c66c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|10070799003|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261009223027099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	cgr7IDB5QantjJygB9cxuSi7WZ3FHogrqz5saKQigbsdf9S7cvUruKFCQU4XPQKfZ5N1JuMlh9h8l8lhVP8TgVVdGFnF+FPNJB684twc480cCfFwqDAPMGA6ayR2Ke9Gb18JBUyUwtnnJGmLyt9XOxcNJz2SzOjwtqtW19ZDuSBC1OmI3Qry3/VGRvnNKVQNZVDqDt2ld/MJit78hJDloGuQJooz+YRXvLFSrg5+5kja0jHQ7jhnUDHPPikTM4DuIYSwX7sJuZefGUVCOlw11WycsUDCo5mEIxNZpojOUfYkPJrVlKQXwbfuVvKzrmU7ZjiEvrCw80eKM7Bhym9u4FOP9snreWoIK0xv6NucVI7x7VqL3xMJTDSdldZWtDSO9lf+QzpMwfRrkRBxRT7Llgq+LoOjFkGajqcIpXQ+1uxkneN6rKfLKJQYnvSDY9m4EPqB8wn+mXqVMm2gFkAWO+gI79uXw4smp+02l7Y7SMnCediTI8Rok5jFAUZmd9rVZ9hZcixXlZFJf8wpFhkD4huKsvxHlEP57bayEEZ8t6lJCtOpfihAD8hbgbM95Tx1KxOjotuWu8HwJEdtk0xHMOar2niRbCiBwcTHtia3G5gKOXiwzqq+tnqDM8DWzsEiAutxfGBgNeBbTZDFyFmmpuqmctEBwkBKoBwX/aD4Tc8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(10070799003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MHNWdW5wbmJ3cCtRRlNoMURtc2czS083ZURRYjVrWllkbzFIS2JWanMyS0FV?=
 =?utf-8?B?ZEdFa3hWOXV6NHpMZ0czMzRycWZWZGdOSzFvYWNnZmgxWkdHSFVsVC9WMnBp?=
 =?utf-8?B?RlFYdVl1cGhMVy9sOFg2WUpyZTNrU2F3RXZGWk1ES1RtdTVtT1JyeWZsS0Iw?=
 =?utf-8?B?UUVYVmd2Vm1vd3BZNC9KM1kxcVBTSVJNbTVtYUtjeG91QmhCMkFiM2szYVkv?=
 =?utf-8?B?SjNkTUVWNzhETklxbUJrNlA1eDlNYlVkYkVmUGVURFlDbGViZ1BiQ3p4NUkr?=
 =?utf-8?B?ek14OGZ6UzNDWTZVVjQxWktPcnljeGhITzdMZ1lhQ0ZsVTNoMVVWMUticlZG?=
 =?utf-8?B?SWhmRTQ4L1BkbFZnRXFicjFab1NWQW00VjhuNE1qN29ETXpIaldKeGFXeEFB?=
 =?utf-8?B?dmNEOXJjbC93YTg2N0ljZmtobTlCMmN0NWJNZ3lzZlVMS0JaOGhpNHRmZ2pp?=
 =?utf-8?B?bEpLNGRxRlAwRE5VL1VpNnZyTEIzUWRmN01NV3lSUWwrSVY1VFZSbmwyRjd3?=
 =?utf-8?B?cWZ5eHdKM09ra1hmZ3gwWkdwZGh5TERhRkt2VVoxVU1kdWpOb1ZPSnlVL0E5?=
 =?utf-8?B?VlNzSmZkYkhpVXFJVm13alJmWkhaeTk0NDNuYzMvN3RkWnBEL0FMTE85cXhi?=
 =?utf-8?B?RDZlaGVxKzNocFRmTTNPUGpQK0w5VEZTSkRqNTBYa0RxOGdnQnpVRE13Unhz?=
 =?utf-8?B?cnY5Vzdna1daSzJHMGtUQWZIWEl4THFVS3JtaStadmcyWTNOSjJuaFE0L1hF?=
 =?utf-8?B?ZnJDKzBCeVYrQjF1emQvTTdDZUp2amVjc2hLcTkvZGhwNzE0TzdSUWVaWTc4?=
 =?utf-8?B?bXF2TUlpRWVzRXo5cTRSSlUzQ1NpWmlrNUVZVS9jWDVLQVU5SEY3QjlYM2lu?=
 =?utf-8?B?SWRCM2szMHNnaUxJemkrelViTjV3SFhEemFmUE0yajlsMWhrSEhELzRDUm1H?=
 =?utf-8?B?MnFreXdOMWZjSndzanpHZmhVa3FBY2lod0FodUdJVXo4V1M3Mi9BTy83K0VO?=
 =?utf-8?B?S3YwL2ZaUC8wSElHeVhPdGFhMmcxTWFzTW9kMVJPTm4wczh4YUhLVmdTQVRE?=
 =?utf-8?B?SVo0YVZXQ3pPNzhDZ1RnWVZvNHEwcHhkZTFWWjM4UVpTaDhaTHUzdnU4U1Rp?=
 =?utf-8?B?UkU1c2IxU1VrWGtFRDhpbzlDNHptM0xTRTRzd2R1QXhvOUIyWWNMa2JOcUIz?=
 =?utf-8?B?V0dsWEYyL3FTVEU1ZytkNk9Ld3F0ZzVhVkZXZEFIVjJoU0gzelRaNWtZNnV5?=
 =?utf-8?B?ZTVBM0pjcXE3UDFPY1ZNajlwSXVKZ0ZWMVdXbEprZ1Q0dlJDa0JPWGt0dHZm?=
 =?utf-8?B?Y01Xd3l3d0M4SU03U1E4SHhjUFU5SFZpMGpUclhkdlRNY0pCaW9IRDZYSEtJ?=
 =?utf-8?B?KzNxYjFvY2ZkYk5kbml5Z3N0TjdZOHhCMGtBWFdMdjd6UW1RUkYvQ0pjZjA2?=
 =?utf-8?B?aCt3RDYraVEwYjdVQ1JvQlZ6b1llNVNPcm9HVVc0Y0VCaTdIbHhETndOWXR1?=
 =?utf-8?B?WHpBc1lVR202bkZYM3J6VmZ6dGMyM205QzYzMGdFRFI2RG10MlBRVEZMbUsy?=
 =?utf-8?B?bUppVnFzR0Y3RjZiZG1mSXFTWnU2TklxeGpkU01LQ0E1eHQ0ZVJDNEJ4OTlh?=
 =?utf-8?B?VVR5MVFDSTc4WW9DQjdUMHJMZ3Y4bFh2Qyt5SGxXKzNuaHlnbWk2TkZOMnFO?=
 =?utf-8?B?U2JTeXYvNXdINFFveFc3cmdRK1haWmQzUFZ1dUVZREhJSWxpMXQxOGRKU2hh?=
 =?utf-8?B?Y1N4bXhoSVRiWmdrcGgyVXIwWG13RFpjRktRNGQ3U21HWlFEOGI0bStRUFph?=
 =?utf-8?B?TnVTTTJDK2pTbHU0UkJIR3NkcDcveHhDNW9PemRza1l0eWNydy9wVldpcGhW?=
 =?utf-8?B?bTNmTEw1WTJ0Mnh2WWNIM0h4eEJaK2hYTGs1VlFwWnBEakpWaGp2TGZrbHg2?=
 =?utf-8?B?TFZnT2x0bWYwd2EwSFloa3JINUVObFRNcjZoUzlsMmtZWnJyZzBDME9jMHI4?=
 =?utf-8?B?bWVxbG5QRUlCM1BKWnNIWUFMZmp0Q0xmSG1kNDQ0V0kxelFsM0M0Q1Y3cjdh?=
 =?utf-8?B?c2sxSmNFVzF2OUlkSkpXWDdsRTJsRGlRbmNBSjFsMkc5VTN2KzRScnBjMWUy?=
 =?utf-8?B?enYzdk9OZWxlbzNhbzN2eE5mZkpaZ0ovMUpYTVZBRk1zUkRqdityMzd3OFpU?=
 =?utf-8?B?c1VrczBoTW84b1UxelZCOXBtMzNydlMxcERueS93WDc0VWo1RU0xTXdFc0w3?=
 =?utf-8?B?RWZkOXJPaGZMQUxLOEpDRHZDekJYeThaN0wrNzh5MlVwc29pU0RlOXJtM0VN?=
 =?utf-8?B?N3lHTWxhcHhVN0RLWFBZSzdJaGUzTEg2OTViUHo0WWphcjBkNXpxdStlMVJo?=
 =?utf-8?Q?DSeKEgAyeyQNIVXSdgbGF6RCwJUDah1gjYfzgolQkQ+5x?=
X-MS-Exchange-AntiSpam-MessageData-1: ao35qlL371sg5w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bc1a83e-f35c-4341-fd8c-08df5e6c66c4
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 07:39:38.5626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 38WoAiWNzhi2FGt6h8Px4GkChhkAegiNVsZVKPHt3V9J7F+frTPmVqUXtaoiu7NgP9nKSV730PN95/1L5uo/WQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8972

On Sun Dec 20, 2026 at 3:08 AM JST, Georgios Androutsopoulos wrote:
> Hi,
>
> Commit 18fb5f1f0289 ("rust: dma: remove DMA_ATTR_NO_KERNEL_MAPPING
> from public attrs") [1] removed this attribute from the public
> constants, but Attrs::not() can still create an Attrs value
> containing it.
>
> On v7.2 (8d3ae59288f1), I reproduced corruption of struct page
> metadata through safe Rust using CoherentBox.
>
> On v7.4-rc7 (0c2bc7e77f8a), the same allocation returns ENOMEM due
> to the checks introduced by commit b5ef0dd28e11 ("dma-direct: use
> __DMA_ATTR_ALLOC_CC_SHARED in alloc/free paths") [2], but the
> underlying issue remains.
>
> Would it be preferable to explicitly exclude this attribute from the resu=
lt
> of Attrs::not(), or to restrict the result to publicly exposed attributes=
?

Mmm I was wondering why `dma::Attrs` is not using `impl_flags`, and then
realized it was introduced *before* `impl_flags`!

The correct fix IMHO would be to convert `Attrs` to use `impl_flags`.
Now is the good time since it has no user AFAICT.

In case this is too much to backport in stable, we could also have a
stable-specific fix that makes `Not` mask against `Attrs::ALL`, where
`Attrs::ALL` is defined to be the combination of all the valid flags.
