Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299803;
	b=EAScHXG9vjcMTiYUe5fBmpuPmRKgs7luN+xxfd7sVUEpRu+m8v17sPeyElDYS2zo6Isn
	 PC7JG1JiiWdP5JrJoJW4Ds6n3HsE/8Qxnxp6cShlQnd1KTUKADyw7zGv83y8QjZ6bl8Sb
	 TYOtzAJNfyIRKSb2wrMaQhsZ218kIYNZMf2s/Rmw8cHocTXWNCHaVVoz2U7hv5Jz/LTQc
	 eXj9m4WBJlhKgJJN6wJOhlP6yt4O+5fnaD1X2ZJXJo4EXODFUvxQ1fr2HT6UHYhRqVLl3
	 qKnlDzm8n5KQE2rzWSJY9f+6ipOQOs6wVMG5RfhQ40Wfyh4wFYVreAno6Gb7utab9RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299803;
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
	bh=+vZIKdghD6gubJqt4Fx9B+3XAU78dwLFv2zuCh/9V8o=;
	b=E8eh0I+7i2xcbshbAm+g4xUtE3Y2dLg1ee3rhFLi/rNCVJuqp2kgMhBPAQcQ44Ad7PcB
	 Sqict5af3EDgQ4b53zrskP0LRYuRIjYo7Hs4tmO+dnYPkK5uOfV9qhUCedd3KHb/d6WBR
	 AL4mRp8kltP4ayjest7BcvrmnkIsO2tqK84vESuk3QghkJ5LduP478/o8DM/I976K6J7l
	 WRLIVtX06zj+XAu8qOBZU4NMHovIVGx6Fhh53zPNC0aRjNHjA6rubunERzA356W59AFJt
	 /yPOu9wTpX0woaAgEfMTA1HF4Yw4QbLgiaZ+pBMD8Qupaux71RU+7Rz8Xf8nX8rOsYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dDDn7PqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.55
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012055.outbound.protection.outlook.com [52.101.53.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1AA606BE87;
	Thu,  3 Dec 2026 12:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1AA606BE87
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dDDn7PqS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3nuh1OgD8qWHKXTsSUTV25oXpxSHJCv4Xpn+8+JbPOVX7SS0OnBlIyZYlxUnnqlEWdAF/fTlUIy9AZsNNacCXg5WLHIhc/rmj4Pc9zZ6BDM+GaGrptlFhIUTXaN1jtoTp88A55LWjsA6bDT3t9YULGG/PL/f/6X6Cu8/fwU4cEB/fUq1vkLy4wPu1E2Yk1tGUrBEAu8TwtramgKeLXboobBw8Wm6X1CapFhbj8+9lJcva4Ia1ktMYmteVyTHysMh5zzY/hIlfzWfhvYjhc0c22l+X1vZzzc1QJyd/c6dUPMlmsTyMfvlBbgVrEDBnCoH4tBErTLV2gofiotGr6J+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+vZIKdghD6gubJqt4Fx9B+3XAU78dwLFv2zuCh/9V8o=;
 b=J3wSspxblm+7IEkHilFLkIMo/NRy0Sr3DoSJhuyj+Az6yP+m7uuwuwAz5ql1XiomBC1nhupvH94vOS6MgJhJncX0E1rihcdisRUPHTBLpEgzTNqSRM9EuVyz7Iscw6I57M010b/0TKJIGSRpRl9AwZarzZXjtQRw+iTpsCs6Gy6zxNvVMSuoX6LXz0bd+nCjBGsMOE/YVJXunkPhnIoXph53dHJ8+PeE2X2sRj7mgXBKBKrMMhxM8Vm9Xf4DtbBiUlWJrnxfA3o0Dm2KP4B6kfBx6DZSOZ7hGT7p6a9bjM0ARqEEcyFFNDuGJt1jWtseQsR0+NXte7zVtToAo8vZJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+vZIKdghD6gubJqt4Fx9B+3XAU78dwLFv2zuCh/9V8o=;
 b=dDDn7PqSS+Rf+0rjurB0hFjbuzRDsTxLR49afyz0lTTW9y5sa/zyA08gEkBNKsK+g/4Z2iOl5MlMCuPZheg3A8JH8t0HC6QkMeroMUexAk+8QfWRh+mBYU1igmZoSRUH0KDEp6y1fg5k3XzQGcGma+4/J9lxvqdX7S1fdKbhWtoEFbkKeIFehW9iX1HiwPO1I2k60AtElrCRurI1zKRpGzLNn6k42nSwMDpKUMgUeXFyOF8oFViJnQ+bwrlLxP805b3vtyrm70gW/PORJy7NBarwoIe2now6itrJg147xbOD2Vv8/NocoqaQeka541tuoLsfhmyqhVWrAmjpxT+IHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:09:57 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:09:57 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:24 +0900
Subject: [PATCH 07/15] gpu: nova-core: gsp: define
 GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-7-b1463ec6dae2@nvidia.com>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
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
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0142.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:31b::18) To PH7PR12MB6858.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: e4ed4215-4b45-47d8-3377-08df5136590f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	yA4NejoytB1ivHhIV3qOd4rT8/+PIm5nEUH2JI0jPF74u1MyNIbGs+P6yOK0sf7FLfDQLj1VmAD/kNcgoFRVuloGXLXZ9Tkmznrst3M9Uc5svjKsUzdCAqsnoI1wAVX4XbvA8gOM9hkaG5VBMb6j9DRmbrjvH8UB/lyXeb39rXwavInNdG74KD2sf3j7GhcZVrNSLSDyKaXCMYhBqmVYaSlQqZnt906Wv1JtLMMvJ/cTJ3DUTqk/ePqdphJmIMV00jRl4eNDyunp4GvIgwqf7wd7LpNhb470TGC7VMKDhwBAbN8maSzeTLE8UiBtF7o9KAutI3W1FsSvJZ9TuOMc8Xgf2CCehN6Q6RRRYPp1JLbWOghLgIfvAbg4uayQgvRJAM4tyz4mDzJoQYq+u4v3/VdmZJoWuQcswZzvtb5HsgQEuzFeMDFmSJ8sw54v0NkX01hDSLGD+XHacf3eQaTwSwSEiGEORny0EGEfAihDaLcmLbQe/NtUOE4I0x+mK3FcZiLYjGT97tCERlS3yypFxH+NKnUKcP2dstHd0jNE/YnZLyLzqN/slMDP7fUJaSSO78pPdj9D+N5B10zpGWbnGFJM0AhBKCcwK+dHvIIGugb6WDl43sr1IHnkOnANJa1UgIalt8MTxdQBHFRJijNqVhG8PioCTWT/WdXs+ANB3dpPm+S1a+oLpVNTGnaAm6fW5kMC+CzJ9jCeKBLFbQy+cQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB6858.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ekM0L1p1Y21VTVNLcnNURnVML2t6TDZvMGVFSXhmQUlGLzRYMkZJRDdob01j?=
 =?utf-8?B?M0JNK0twWnl0S0VtQlJkTVJzSnhmcmlIa2lkWGdDRWpPS0x0Rk81WDRhNkFH?=
 =?utf-8?B?Q2l1VmVoaUlIMmFqVklGS3VPaU11c1h0bDQzODBvRDZpMTY4RE5LUHp1UFRK?=
 =?utf-8?B?dXFNb2Y0eUhtS0pYYmozR3FGR0FZamdja0VkdUpibUZDbUs1UlZWUWoralAv?=
 =?utf-8?B?RzAraWdaN3JYaWJ1eTNqQkgvWGJyekhXWi9aUGhrN0xlbXU2bWErbDBBY1Q2?=
 =?utf-8?B?VFgwdTFxR1hMVUhxcElJTjZBWG92N0VqblNYSzZIUGV4WTNxanBQLy9NSUpw?=
 =?utf-8?B?L2I4VEJoRVdWZ1FsV3VIL0s5Y0J0WGdHZzdhRko3UkR3RmdpOGV0SXNJTkVB?=
 =?utf-8?B?emNHRGVlWjB0S2Q0NWl2dGc5OG54T0NwWU5YckxHakFMQWdVei82bHYxd1Zx?=
 =?utf-8?B?SFZuVzdRRlFyL3FFcHp2cFBYSWdyL3JVOVJld3piUDZERmZFV3VwSUZrTUYr?=
 =?utf-8?B?LytXZ2xIVVZ5bmhqd2p6N24zQ0o3MTNpeVBIL0RYdU1DUjMxT283bExHS1dF?=
 =?utf-8?B?SWx1cGdKWnorS0o0RGpWcmdyOUZmVzMyMlJPRmZsR3pqdUkrVWZwWVZtZG1u?=
 =?utf-8?B?U290R0t5OEpnVjJVdll4cStYbE1QNlVEM1VQT0srb0xMNHNFRy9kb3NZQldi?=
 =?utf-8?B?aXFiNCthdi9kN005cVBMN1preUg2anpNK0lIckZIdUVDNFJsMTZEYjBBa2Y2?=
 =?utf-8?B?b1A2TlNHSFZPWHVvMnFqbXNEbmRaaXl2VnZBQm9qTHRIWUNpdWlWWXlCWFZJ?=
 =?utf-8?B?MUVmeFJqam9jYVpwMjRrTVZ0Q2RiTmVkdkEwRlZhclB0SjVTeHNUM0Q3QnNH?=
 =?utf-8?B?OXlCNUdhdjZ1emlnY24vSmFJR1NaZ3lXZEhqamlJQ1JrWUEvOUpJUkFqL0lU?=
 =?utf-8?B?STgxMDFONWl3OTM0SDcrSEZVTDNqQytjM2g2WE5QRm9YejNwQURJM29CTFd5?=
 =?utf-8?B?TVQ3UVY1SFBvUHJrMGk4U0N0QlBnTWtWVkpTalhsbWY2eEJMNUN3ZjhkNkJs?=
 =?utf-8?B?c2J6N1B3ak0xc3ZjcTRFeW1uaWtqYlRaZ280MG4zanNHSGNqeXduQWllcHB5?=
 =?utf-8?B?UXJ3Mk9hc3RxRnNURk0zWnFOSXNoZVZxRDZDRmVTOXdyd3FZZzZ5SmVOcWM3?=
 =?utf-8?B?MXlhYUVYZU1XWVdFejYrdHRXYTZmbG1ZSmk1VUlKdUZjb3dzNTVGUWdsSWpT?=
 =?utf-8?B?bXZzY0FFS21OSlRXbmJWeWx4bXN4c1QreGpiK1VVNk92aHIxaGVxQ1dvczM5?=
 =?utf-8?B?SU9Xa2pqRWtlMEJZVG5NSGpzTjBLdVBrMmtvb1hNRXB6cDhBWFd6NHdmb1U3?=
 =?utf-8?B?R2dRSjdPUTlZdk1LdnkyRlM5dkU4cnBaUmttb21ReHZsU3liYWFKbG03SkpK?=
 =?utf-8?B?VGp3ZEl6VzByR2Z3alNSMERZTkl2WjZ6ajBUZWdrRHVpQklUbDJnSlpJU3Zl?=
 =?utf-8?B?c2ZjZVRpN1dTM3BGeDFDWDU4dDhYT0dSMFhVc2t1ampJeHZ3TGhBTnBUbTVK?=
 =?utf-8?B?VzhOVVF3VklqWVg4U1luL2o0OFBsbHNUdy9icWNGTmRNUXJiUktJMUh1cEQz?=
 =?utf-8?B?b0FaSy8xeTl4OERZMSt5WVlEVUU0Zkp2K2I4SHNIaWJyWVBaazJIYTFqeXRq?=
 =?utf-8?B?U2theWNjTFBUa01jSnhGeUt2V3ZBNzA5NUpyWk9oOEk5TFZmUURFSXFXODlk?=
 =?utf-8?B?SmtKNWIwZWdIU1ZWSGlJSzRabnE1d05USDBpcVNOeC9CZUh4SE5ZUXZpeVZ1?=
 =?utf-8?B?eFhVZVVsL1liVzd2VGVId1dyQXpUcGV6VjZYQzhzZS8xMHhGaWRSa3BzWWNw?=
 =?utf-8?B?N2YxL1dtUUFLajhSYUNNNmwwTnBIeUx4aDJpYnBOT0w2cnpzVkt0aFh3YmNw?=
 =?utf-8?B?bFdXVVBVSzc1ZWpyZnlmZ1JXeXozUVRuTm5VSzdHWWtjZjY5WmNsQnYyRTQv?=
 =?utf-8?B?VlBsSGtYaTFjdjB4dStjS3BudW5SaGEwYTV0K2g1Uk1VTHh0bEV6S1U3TG9I?=
 =?utf-8?B?MEMzd3NqcS9haUU5anpwWUlLUlhWNUd6R1dudmVGcUU1WVlOeWxtRGpPRDAx?=
 =?utf-8?B?Mm90WmYvN1VaQ2pyaXBDTUdnK0RzR0MzT0FWRzJ0RXpQQmxlU3N3d2RhTEtG?=
 =?utf-8?B?OWsydU5DNms1eG5JWE1QalVTUE9QdlBTMkpRTTh3TXFTUmlCL3dMekd4b1Jz?=
 =?utf-8?B?WGFLdElmM1VTMml0QTJobnM3SC9RbTdUbnBrNmF2TWhLY3p2b1pwclJScVlS?=
 =?utf-8?B?MFREVmZFNzJkL0FNWnhCNTZTL0VDaFRQY1NoaWNEbldrRVlpQ2NEdjlhVU5a?=
 =?utf-8?Q?aExxF+c0EeR2fJmbVxX1yhUvgqh97R0+ZqVXmX9UXsePq?=
X-MS-Exchange-AntiSpam-MessageData-1: I0PlwIzjkN2TCg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4ed4215-4b45-47d8-3377-08df5136590f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:09:57.5739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VAgLhGZyAP9Q+ZV/5HXLPIB3r3jt/SC1jPo+z3OXm4u4n6KLNopw4UGnYAn0azz0BLq0Z/qvsHzAENttT5qbsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8984

From: John Hubbard <jhubbard@nvidia.com>

The r570 bindings define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX as 64 KiB (16
GSP pages). Starting with r000, GSP-RM no longer hardcodes this limit in
its headers and instead expects the driver to configure it at boot via
MESSAGE_QUEUE_INIT_ARGUMENTS.queueElementSizeMax, which both sides then
enforce on sent and received queue elements.

Define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX directly as GSP_PAGE_SIZE * 16 so
we don't depend on the r570 bindings.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 927c6548fbdd..b08f0834ca91 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -68,8 +68,9 @@
 };
 
 /// Maximum size of a single GSP message queue element in bytes.
-pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize =
-    cv!(bindings::GSP_MSG_QUEUE_ELEMENT_SIZE_MAX);
+///
+/// GSP-RM receives this value at boot and allocates a heap staging buffer of that size.
+pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize = GSP_PAGE_SIZE * 16;
 
 /// Empty type to group methods related to heap parameters for running the GSP firmware.
 enum GspFwHeapParams {}

-- 
2.56.1

