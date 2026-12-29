Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798507612;
	b=LYpBJ+rfWdq4/5IqpMalrxshQXNJ7w7JMC7VxmFhnvwA9Nvtt5rPXRHK6F+Wx6uct2Ez
	 AQcNfFRj2yqEyC4blojjcVg3b/pKLvUC3IzGQJJ0/VntrATY0KAyVGTaxXrByfjfwT374
	 VFzeGS+tRPcSMR4H7GL49LTx6jgKHEaGuMNwpG7hiToY0VOwDDG9v/WTzIftlDwM3m5S0
	 /CYdJHzS1xX7jNIUAzpiCBlrEFdROojYSdOa3FM3YQbNYSy5AwJAfYk/iJ41I7sQpzVQE
	 oh6qiYYUdKdGuqpzzi1b72dI02e864QQAmxw9ahcdp2aF2LbRy/1qFJ9mhqiURI7Wtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507612;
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
	bh=4xrA3zH8ebKpRm5xvPiFO8AgImzjNoFMiJfVroy+V/8=;
	b=3bpqAIdB2tfXMBYyei3k2qf9sx4uBLFQCUFj3eTFr4mdm9a2vq/Xu/GK4kh3kVVLlpiB
	 vTPCi72HlY9VHvRqhfqm8JlppcaO3cqN2WEM/K7wEr9IqQ++QKaHT6/zO0lgqB/63gbqa
	 paKkQim1mIOSMYQD8gf/yOzTpoJGrY6VYk4HYSMSpqBJXc41aLany5CKRBNDf/Rl6qPlS
	 4c2rcSd1x1zg9sebd7PGmcMLRHNWstoIdhVp/R0pA/lB5zRkGkUCCCMqelQZNvoc9w2Yb
	 4SSUtt1SFcCMwCY+vYJFzmOqk0dbYCpF8kulZq3IDGxnoyRBVb1EzaJUnQttYNuiD/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EfZx4wwy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C499606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 01:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C499606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EfZx4wwy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OeNZSOjKp7jII2U4S5cFS7AUsCwP2vbWc1p3ornb8krwT1FswG4Rfnq+vzlAImpr4g3esfRBQ1D4H6D90DQjUCcS6asjtt+G+dMFh0C1hwTs+KXahHXIx1poRIx0wNgVyqYnp8qtJF8CCGAPUTszya903mKrAGL84cTHQO1y4XcuDa5XWHBNBOCnqA/cLZCMijKZih3hpQWbfmBaxkSlmOOEZ/RZpbWZ84kGL2cOXDhEOxOr0lFJHkMwbBVY1CNSjeXbLmMlI9kxwxdH9FmDva9rB85reAwLuBefswHblDguZ3gAXQ4aETkrGrkSccw4TOdVdovkmGI5kOtgxD9+6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4xrA3zH8ebKpRm5xvPiFO8AgImzjNoFMiJfVroy+V/8=;
 b=syT5I+q2sjQTFDTNY51ILntdxbpdmUVNtGIMlxVfjhA+3qzsWjuwOY0vZxOuQzIM+LkqtTkJdk4XBt0qTuPHs3RsVkd4HHfMqWbpT1h8s+qS/lOXB8bjFNyMnefZYFD+1N2yl7tWAQ8iE4sXSdmKNs6I+uu32nIGXKwsqf9wYLpL7VFSsMa/wpjzvWk1XGUJKq8CDj78oOnZ5MBbUVl8FPnH0jJSC5k1Wy58V+P52U+HIdhrLKpybWS9UEiM/EQe3HmdpzBDtqo3fHizOlANE901gSYvBEM9j9Jj8jDovbGcc3Zr1uSvoFAWxDfr5Ii5QTciS/arCSo6L2vLwfHLtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4xrA3zH8ebKpRm5xvPiFO8AgImzjNoFMiJfVroy+V/8=;
 b=EfZx4wwyn6OlgaW0jao16evAQrjveTwB+6/TLosTTM8jUYBgyEGbUxKErIsKHxDiv0vSF7qLRYSs3dceQjOADsm+ZAHsbuVnkaKM7QaSRBHoSKO7y8GDF8/P9TkMLVDk/n3g5KUQFCPsgAyn3lr4hoOslmmzcYQbhIhI+wUaa9HX0dMtMg6mRSsVBjzTZAq87SM6xdXuC8u2qw02fo/rOAHwj3j0yVJyrSUzEfIAoCHGwN93FNBA97J6qodqePtUt1gS9BgmbVqy4wUJg6GMOwxKbmKvUALyhVs4qrnIKEzCvPzp0JbDI5wd3R7G7uJpkRvs/QLtCrlZ1dnZDyRV6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB6797.namprd12.prod.outlook.com (2603:10b6:806:259::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 01:26:49 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 01:26:49 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 10:26:44 +0900
Message-Id: <DNWTQJ8Q67TV.3FMGLYW2E02NJ@nvidia.com>
Cc: "Benno Lossin" <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 "Miguel Ojeda" <ojeda@kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: pin-init: internal: fix MSRV version in
 extract_if FIXME
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
References: <20261228195515.75956-1-alessiomaroni0@gmail.com>
In-Reply-To: <20261228195515.75956-1-alessiomaroni0@gmail.com>
X-ClientProxiedBy: TYWPR01CA0033.jpnprd01.prod.outlook.com
 (2603:1096:400:aa::20) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB6797:EE_
X-MS-Office365-Filtering-Correlation-Id: 467237b8-d2bd-45be-013d-08df654acf3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|261223233116899003|366016|1800799024|10070799003|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Mm2KMlzSg1HnNLWWf+e/OsPZImutGZZ+qthjtTbfQJz2vFpqjlVO9Ad88Ihu8I6qEkhwmVxrR7Hhr4bObFWVN5GZj2n9fHeQEbmBxwGRBUt3czHjU0+lUNdSJr90vluLSAn6tbovcMONZtcf3CxRkY7JLJ9C//fc0/jyMwugPP7BJ6wYxq/v5W/YrDve+70Pc3LcEaIWjV6YUI+yOS/tJGPDCi7XDFb7rQO70/bCu2Hnn309iI43NPJ9LGV2R+MuRJsRKvAeX9PWFiQHsNizapeP0gPqMi3AN4+pZ28kiO63vXYIawXx2+Aq1r7mhkv06Y9vJBejFYfu9De/guvFsl33O2GEnuovTpOcRzjhwT2pp+ost8PkfTl9Y9W067JRzy2XGKvuKwcZshL66CenTu+ZsiOGwvX4qUZIr7XRc5hAoNKQTk6XKRLL3ETx7YVPfu+KRRwiw2CnGFe9+6WGPcHRIfv4Hc678Kjqc+Ev9LhHPmf/UrjPWaZe0VWsMhBu8LdPmdMjrtozK9ryyMjPKzQAYxHE1A4vwpjECk6NzIrd45fpouIesm+ZV12/hLCAgKYRbKJwrl3yRIqoDv9uv3cFRvuos80V6oUy7R/XoJEqAzDG6mUSvmMjEnfrd9M1V8FQfDOMto0rWYi6fqXDfPyDb4e2a7BlO8V6u4mWTkU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(261223233116899003)(366016)(1800799024)(10070799003)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M3UrdGxlNk1rZkk5ekZycW85ZXd0cEhXNFlJbHFGNURuOXBLS1RyeCtZSzY1?=
 =?utf-8?B?R1NubktKQ2ZPR3RKWGJ2N21Qc0N5Z3NzRGpzZHlhbWxZSnNGRUNDcVljNFE5?=
 =?utf-8?B?Z2ZZMExYUXRadUk0QW9POW9uZW93K3pXOTVkblJEaEVMMEl1TWlCb3l3WG1I?=
 =?utf-8?B?TE9ETlIwTXpjNCtLczdxRXhka1lzZGpIZGFhUnlBakxIejdHdllGY21KODFJ?=
 =?utf-8?B?TXg4K1dScWZSWlRJYzYrOHloRUV2ZER3MGtUNWYxZWNVdC9GZXZaSHJ1Zms5?=
 =?utf-8?B?bzQxTnN4aERsR1VyeWtNckFqeUM4NE81TG0rZWRoUDlXOFhHcGFCVTYrZnR3?=
 =?utf-8?B?WW9kc2ZzV1N4T0JYSXhMdjFraUxwNE8rM0RUbGFiSVJDQ3VmNWxvZHd4b3kr?=
 =?utf-8?B?WFRPSkdDS2lQQW54Vmg1L3JvczNKbFpTRjhIc3lsQmNBcFV5MDk3SmQ5U2ty?=
 =?utf-8?B?QWlvZFU4ZTJRblVoZWpucGV2MEtIM2hJUFE3NEE2QXFiMlFpUGdiUmp6VEgr?=
 =?utf-8?B?MDI2VFFtNnAvTFRFbCtTdXFiRmRSQWZjSjlFNWFCU05kSUF3WEx2Qm9DU1Vi?=
 =?utf-8?B?RkVpYTFoNllESXBEcUhSUCtjdWNiNjhMeFRqRkhncFlycjcwS2laRnhFUFJk?=
 =?utf-8?B?N054SVloc2NUeTRMMENkakV0b3N0NkE1RC9pM3RUZW9sYXVyVkEvUWtoZjhX?=
 =?utf-8?B?bVo5bXR0TzYxUC81ZEx3Qmsvc0RZTGFweUhudDRJdFh6dURsa05IV093Vmpn?=
 =?utf-8?B?UFE1K3JZY0dIRnk0NHloUXFDeHlxaEFsY3Bta0dXSDNMYmxYTlRYWncvRjJ2?=
 =?utf-8?B?NFh3U2dJc0dmOW5tMHVnMW5xVU54VWt4bkhISWYyQVVCeTUvLzFkaSt6Y2N0?=
 =?utf-8?B?cnpMR0hlclBTaE5ndEpoS1RZcnJEL3ZTZldIc05OQk9tbjVQNlZvWkFWU1Ar?=
 =?utf-8?B?YTlrZ0IxZnVhN0xCRHNTTEtXbFFIaU83a0ZOTnFvdHFPMnZyTkl4UHFvQkVW?=
 =?utf-8?B?aDQ3T0VpWlFUMGE0eEhMeG1XMkNxMngyWnFPbldhd0YxOXZ6YmNJSHJxdDFj?=
 =?utf-8?B?d1lYRlh4cldiZU1ZeXExNDFJamVsSDkrS3ZXeUM1dTJFVFZobUNBbDFjbGpP?=
 =?utf-8?B?NEo0bUxqRFo3N2diMFhYNGNIODBYdU1xU3pZcUlDUUR5aSthc3IzTVdPRjly?=
 =?utf-8?B?MnlIeWRJN2hVK09MaTE2OHpkOWNoc3pGM2IyVnRQL3RBclR5TFF5Uk0vR082?=
 =?utf-8?B?aFJqOWwrT0Y3ZWlUdW5wM1VVVk9YemN4TEZOWmxxT2N4TU92NklDUXVPY2M2?=
 =?utf-8?B?VVlvc09LUjd1V2JvWk5laDFWWW1wWnlud1FtM3RiQzBXV0ZvdlpCYzZMUUdH?=
 =?utf-8?B?NUZpYTlLR0V3L2tMTXZrbC92VXdMdnV5M0g2L25vUU1ER0twditJSkVHeHo1?=
 =?utf-8?B?VmM1dEkwM2RvZFVYLzJlVGZxVXc0bm91bjExRENJd2NONWgvcDNOQkJMSWNB?=
 =?utf-8?B?S2gyQmVDUHFENXJoOG9TS1ROd1ZGcmhmaUM4WVpnVzZRQ09wODFTc1F1Nmln?=
 =?utf-8?B?K0htQzRuMHR1VHhKUlVoQWlac3h1K1JtOU9WY2VyaDlLTmc5M0VBWVgrOEM0?=
 =?utf-8?B?OWIyeXZrWXpmZ1Awa2plUE5ITmxYSDkwWis4d0hGNE12cXlnSzFwK3BYd1hj?=
 =?utf-8?B?RnBXRDlkOHVLT2lxaE9VaE0wVG9xVitySTZEbnovemh2Z3NJbGlPZE1SZnZn?=
 =?utf-8?B?TTFBTnpIRUhKK01LdDVhcU9UN2tWN3BBTDE5cXZ4SEF6R1J5cXcyZ3p3dVA3?=
 =?utf-8?B?U3lLSld4WUEyaU9vdFJRY0R0R1JNVVNvOHcxVG9kdk9sclFGMWt0ck5HczRz?=
 =?utf-8?B?MW94K01QbXd2RW5qd1ZaeWRCT0VyR0dvVjlaYUlLS21lUXRKOENNNU9IVUdW?=
 =?utf-8?B?bG82ZDZiekZRUlZmYVI0dVZObVYrcGxUclBqNzhpWUlyVWtaNVd2Um5hYUxL?=
 =?utf-8?B?WXJMQ2xiLzhuMkd4cit5SkthQ2FTYmNwM3M4MHFzM1VpQ2NzSnpnTDJLYXpr?=
 =?utf-8?B?elRjTFgzQVBYcldCSllTMU1JZTQ0N1RIS3VmZStaaXJiNEplZzZrU3ZiNjNt?=
 =?utf-8?B?Zk5lRjljalY3dFBqdkJFMG9HSm5JYzROV1N1RDRUdFVwcTc4TWczUkRTcW95?=
 =?utf-8?B?Vis2NW1XUkR5UCtYei9rTWJxeGlXdFY1eWYyRUc0b1kwdVdUR21xS1FydTFm?=
 =?utf-8?B?SzZUMlJMbGp4RkxQeldFd2xsWFVCNkJHSmZnQ3RTSmVyWGk1Ym1FTjM2Qytt?=
 =?utf-8?B?dUw4V0Jyb05zai9IeEVyaUI5UDliRWpucDNXMDVFRDRjRGorU0pxYURWdFRz?=
 =?utf-8?Q?fAplJudqGBSihsq2t9F5G7Ss8GraEKMjP6pQLL9B4PleN?=
X-MS-Exchange-AntiSpam-MessageData-1: 7dANtc/vU/E6/A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 467237b8-d2bd-45be-013d-08df654acf3d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:26:49.0250
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4VBw2Uy6VKfRIe0E5D04HOE64vWpucKlATTpjvPFFbPcRSrGB1tD206m6VuliGDxF6AUMTa2pv0Al2baj99CPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6797

On Tue Dec 29, 2026 at 4:55 AM JST, Alessio Maroni wrote:
> Vec::extract_if was stabilized in Rust 1.87.0, not 1.85.0. Update the
> FIXME comment accordingly.
>
> Link: https://doc.rust-lang.org/src/alloc/vec/extract_if.rs.html
> Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
