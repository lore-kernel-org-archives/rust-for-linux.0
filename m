Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632891;
	b=FUecoWi7JC/WiPuY450G1pquzJZcShbQsk3BlpighvOecBAqNnxTg7k0g5eclJEKFuo/
	 SY1B52GL5h5u139Df0/ovPT3+ZCxw3IbzI1EdjR3vB5YkF2KZyX+yiY+q5XgZQyYP6IaS
	 BtqzGXcGTBJttz60KMFr5/ql7U71uMwG9v02AfTVAvp3cP/PiTI0ImoxSsLN8E3IRDriY
	 r01j3yBAoGN93atKul5ENXW5Criy8oQjERf3oXiop8fhH0TKogHAR7poboQnAmxCfXBNk
	 oIJmTaTyby8B7j4z+wjEz/8v4H3wjS4aIkxNZTtxumwMbuGXyr8thQYYnnUioOK0Ahg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632891;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uW9RfKYY9Uh90FCuum6Y6qCQPaZFvhH9hEmYHZPplOo=;
	b=yJf3V+VJzf3fElJaMC9ndiwyMZB81A58tdhmsks6wq6+sbYzBxhwXMWtxNS/XabzEcK+
	 FwdxxtDZ/bokRs38FkMWiixTJQfQq+DUeV65ffdVNNP3x9eX/vjRLSuffP0qpQmd9zd+N
	 oJTyeeO8o1Hq0aHF2nDrGkwP0UTbIaA+9VReIkBr7BAXDF1VNgyxX80r1W7jkQ9f4UXc1
	 WFvA6F4UAzGfdb2Yc5SRIis5cBplkhs5YmNt0co4VTQHb2ZzG36z+x8XfWNZb9p478qgz
	 NXxiZgLC+v1cy/Tt68iBDWnwnlBHpHbRDRg80N4nQhaSYokxhEdwb+K7WDk39k10Mmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=BwqKK4Ab;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.78
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022078.outbound.protection.outlook.com [52.101.96.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAAE606A31F;
	Wed, 30 Dec 2026 12:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=BwqKK4Ab
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y711KqQRYyUgKbdMdp7okDxN9sL2P6WBmZ7brFML8kwYJag1AIbNmO+eBXjpuMKWSDGmSNP2QF5iS3ARS1cN3VqLIAZPjBMXpkXRAUeFxQHz2U7f+Zq0dl0tDFMl8QgJtOsOf//TVUADUZUR8ZJwKUv0CRTBpQmyDZ0OyjS3diOhj1XnGcKd3aFLvz7Nn5RvN6xsO4jx2qSOchBofRMcqyj2gTkxhOHS58ETz9E/l0j2j9MgrERPdsUUlM79U7gm4kCqjU8zLhIJCljQvk4xqANN8JXtz+dgiznnvtsqJVlTu9Qk54PxKrrnPDVahln6KuxiCyHOE4cVU5JxPh5oLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uW9RfKYY9Uh90FCuum6Y6qCQPaZFvhH9hEmYHZPplOo=;
 b=fsHhZVTrvi0fclZu30gYm6qaA1f6boZiZ00mVKShJx7ONhJ1tMFB1Hy+ZZkLfurymCwi0cgRrxAATSYsVALlX55ntPRTFchooXC8FEoWU1oU77ssKG3sBa2Z/yq6lrAMBtfL/NtJX900QS1L+4uI4P2BFol963sZI14IbDHzA8s4GvbD6NJE8aHOq+8U7nuCQqIAguERcfrpO1+IPYOPuPFow+JRqUK2VyqlTFEewf13B7iYj9l72T/1qxaNyfze94b6H43qAat7dqY0ZvLQN9Vf9MkEMtyosisjW+nn1d+IYLJdP6ZhMDJQK/LnOrwTUaKMu+A2tH6EBLcpbkzlyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uW9RfKYY9Uh90FCuum6Y6qCQPaZFvhH9hEmYHZPplOo=;
 b=BwqKK4AbaWZ/khsIPHElvoVIdFNJWzHF0DxHlQeamE4tRjhiqzsaEN6Rl+aHSLq1A+hklJQKLG717iyEMnN7eu49S8xOremKiWXFRDTSmsWEsn6HLAp32EJQn7V8kx8LZfbSlm3R2PeymYfo2FJrV31K/LOjySsh7SVJh2PxQU4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by LO7P265MB7885.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:40f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Wed, 30 Dec
 2026 12:14:47 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 12:14:47 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 12:14:46 +0000
Message-Id: <DNY258XX1QW3.1V2MKECUTXSHK@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Faris Alfarhan" <alfarhan@faris0x.dev>, <apw@canonical.com>,
 <joe@perches.com>, <dwaipayanray1@gmail.com>, <lukas.bulwahn@gmail.com>
Cc: <ojeda@kernel.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] checkpatch: add warning for panicking Rust methods
X-Mailer: aerc 0.22.0
References: <010201a2bec774cc-c9ae3fea-56f4-4319-9c76-6e7bcbda1295-000000@eu-west-1.amazonses.com>
In-Reply-To: <010201a2bec774cc-c9ae3fea-56f4-4319-9c76-6e7bcbda1295-000000@eu-west-1.amazonses.com>
X-ClientProxiedBy: LO6P265CA0003.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:339::10) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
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
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|LO7P265MB7885:EE_
X-MS-Office365-Filtering-Correlation-Id: 56d67a6d-f938-4c76-3ea4-08df666e7eea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261022105027099003|261022113327099003|261021123027099003|261009223027099003|261021130227099003|261022115727099003|261021135927099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	ufB5wqt6VgdcbOskqMl4AAs45T5Qb9IQF617V3U2sETr5nMyfsOKHcI8ZKeWkgL6YeKG4lIym2y0Pbc+8b/jWWy2rCxNsUrDSrTF3Qa3SOZ8xcYjMPXFebSelabim7w7nwwmedsy4+Le0Hyler40CYt00piXW5Vb2TlBknOyafnxxQ2biJBADUEM8uauWbrIahU4Smx27i5HYNhpJjfGrwaYI+qmE/dhhcSXkpxjgRiBYTzCWbDHGR79LXub1b4rHEMfGJdUu9UpBuXF4KNV2QGxh8kkWrhB4XqcITJSQOjAn6hS4rYhDLvU0NXnBfeePE4XKA1HS5Vs7slEbxiIZAeoEjXhExOQtSKM4EE3uaesQ9+93wdyGovn4mCrzNTPCBOoZRcRrVoqVo+D9MnxfJJl4ZVfiBQ1yHu/qH5gPeZrnZ8q8UzejE5yg5h52XAzl+8uDLnQyj762up/vOi3GWyVBg9G7vBtCYG3ey/adH8FsX/3pZjD3DBhiXe+GZj7zlx/yxH4wPg8Sulthqo8uJtMaRFLiBNBTO/sztrqCj4KnieisQAF+QbbTSMZaN+XcpE2QN/312aWeG6XwnXUf2tvV5uAD9OmmMOB5fPLtnU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261009223027099003)(261021130227099003)(261022115727099003)(261021135927099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cWdMNjN3citOVHJuRXc4RjFGSFMzdnV0ekpMMzMrT1JVVXJLQ0dNN1FlbERY?=
 =?utf-8?B?ZXRvaXBqZ25vVUNhRUhjZmZJQmhMd01IYTlSNFZXamxtRk5hUFM1WFJuaURs?=
 =?utf-8?B?YVZ6ZUYrWFd4SGxCeU9waEtSV3RWT0lSNXZPWXRtZEkxWkFSWUVjL0VGa01v?=
 =?utf-8?B?b2t0ZWE2S05YSDNnckxONWlHVFA5L3M5WmxnWVBWVFFRZjMzUkZyVThueTg0?=
 =?utf-8?B?NUtLYTNiTytiR3RwOXVWQnc2bEZKRUJ6ck1TR05JbXp3amVXeXorUjI3OUpz?=
 =?utf-8?B?blpRWkVTT0dGbUoyZTVUS3p1YjlkZzU1NTNUUTJQaHZ6RCs4VWs1Q0Z4Y2o2?=
 =?utf-8?B?UllhNkt2TTB3VXorWmdBMVZqZXVjV09IZmJLelA3VnJMdzVsNHhxY250SDdj?=
 =?utf-8?B?alhYQVZDd0pzODNaOXY1VDRvRGJsSnBaaVNPeE93dXQ4TTB2cVd1K242b0hB?=
 =?utf-8?B?eFUrZE5md1VrUml3YXpsc3l6MTVoeDFlSllXKzF3UzJsWXE3TWxiWThXSy9n?=
 =?utf-8?B?aTVoWEt2RjlQWHBnVFNQdkNIS2wwL0ZNUjIrbEpNRkZ2aHJFOFZHc1lyUDRZ?=
 =?utf-8?B?WEFOTnJtZTNqVVMvTHFTOUk0RzBBUGI4UE8xSDJKMENOcGZNQ3dSVVYwcHFk?=
 =?utf-8?B?dCs0WTRNalRWS25SR1p5Vjg3ZzMzNUI0dG9xRnd2TXJmdDNQcVFZeVlhVlpQ?=
 =?utf-8?B?ZU9nd1R3MzRBWlhtNmpaUlh5S1d4RW44RWlEV2tjcXZadFJQMEwvczlwdnpS?=
 =?utf-8?B?K0FnbUUwc3BsaWpZb0xxTmt0bHVIZXA1ekJ5R0Npc0ZoQlV2clBjTm4xUUIy?=
 =?utf-8?B?VXkxT1FUN1dEcnBnTitvQTE3RHlibTJ4bEdLY0J1YzllblJMQmNibnNoTEpL?=
 =?utf-8?B?UCtiSitlTEVMU05ZQndlSXl5M1ArR21PdW1kUS83bE42MW5JdUpLeHpBQnJW?=
 =?utf-8?B?TktFM2psYjdZcjRJMmF2UmZyOG1XZTJEZnREMzF1MkVRNkxEdVEveXFtZ1Vw?=
 =?utf-8?B?Y1FvWXhhYThsTElOc3NRMndZelRXRVhGUENLa3Z2YlViNVVFV0svamFvU1M0?=
 =?utf-8?B?dHZva1dIY3VURng5bkpqQ0UvcVluYlBvRFNCSm5DcXpleEJCSnFtWHNBV3ll?=
 =?utf-8?B?ZWZIWTRDdWtBRy9uZWFvMlRFOExsMTNMSXV6aG9wTGNzSm1QbnhCcGxranhn?=
 =?utf-8?B?cUg1UGpSWFpWWTVXdERZakNHSG5mcEpvb1M1YWNYek9Iam5yenRxUms0eUdq?=
 =?utf-8?B?b3pkbEhtNjRQN3VBVnFZcVNuTWhaY2pVeXl6T3ZPQXZia3F3WTJTRDFIM3cy?=
 =?utf-8?B?eUtjOWZza2U1MWVsTmFnNlZDbnRMZVY5M012UXpLZHZ1MVBLdkNIbDdLNXNs?=
 =?utf-8?B?Nk9wcVZvN3dEYWpnbjhJMmozanhNVHZsNHlpQ0YzR3VPYkd2L2xlakdzbS9J?=
 =?utf-8?B?K2dSd1Q2UXdTRnZIcEc5QS9vYUxhSHV0L2gwUitmNmR5VjN2bCt4ck9KTk1j?=
 =?utf-8?B?WWxYZVlnQ3JleUN0Z2FrSHRrK2svWSt5eDVuSzJCaVEwaXYrWm8zaklXZzBi?=
 =?utf-8?B?SnBRQ051dlhNajFVdHUwMGE4QkIwcXhqc3NHbS80QUhXc3E1Mng2bFZXbFZO?=
 =?utf-8?B?MTV3WmtuOWhNSXVnRUplZTZMbFE0NHhDbWg0VkR6b2l6UzhoL3gyYURWQnFY?=
 =?utf-8?B?NG5Ic05MckI2QiszajVLTEQ4bzByTTUxUVJBd3VkNkR1RzVqSTh5VTJQRTIy?=
 =?utf-8?B?eUZPZ0hBV2tBK3RoSkdTZWRoQVEvcUlRZXB4VUlRSlUrUjdkUkRKQ01wY2p2?=
 =?utf-8?B?VTVYT0I5QXZKTE40Nm5yTUZYWFBVSHFXeGdEZEtwbzYxaHRCS1d6ZFczQ1J1?=
 =?utf-8?B?Y2NYcHgveFFKbVlwcVlqRDM5SEdmbit0THdEdEZERnFGRExpTGVudW0wdVJS?=
 =?utf-8?B?SzZOM1daTEQxOEdIYUlzRllHUHViZm1HNVloa3pxMUxVUm5PdHVJRXRKT1ZR?=
 =?utf-8?B?MHhtWWFENENMWXBaM0dQWkRLZnlmUUQra0Z1YlFWOWROOFk2N1o3V0c4UmNW?=
 =?utf-8?B?c3IzMElBQ2NNQnBvbHdZdUY5bEIvQ3ZLRm9zdGg2TTlqNWVYN0JCZ1k4bHFs?=
 =?utf-8?B?TTArblRGdXhuT0FKMGhaTEIxV09sYk1TdHFiQWQrZXRSMko2d3JpZ2FYMFQ3?=
 =?utf-8?B?WVgvRzRiZ2hvbWYvMmpZS0wxdGhudVpNRHJHdzBRTGNkQklDV0tjMm9qWVVK?=
 =?utf-8?B?NFpqRG0xaHBaZEhMMytCNUJPdWhscHRYTGh0aFAyaHdSSnBNZGYxb1FIcnFU?=
 =?utf-8?Q?Ya9V0x9LU3NN9kgNa1?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 56d67a6d-f938-4c76-3ea4-08df666e7eea
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 12:14:47.3246
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SBkNgF4sS6Po31ffRX0UqRmXOgJo1wm53BJZhgMqR76jlZcls19ZRbeUsYDkOX5SLn7qWo0y7QjKhKZ11tqH2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO7P265MB7885

On Mon Dec 28, 2026 at 10:31 PM GMT, Faris Alfarhan wrote:
> Rust panics currently crash the kernel, so warn about common panicking
> methods such as unwrap() and expect() in patches touching Rust files.
>
> Also teach sanitise_line() about Rust raw strings, including multiline
> ones, so calls inside string literals are not reported.
>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/1191
> Signed-off-by: Faris Alfarhan <alfarhan@faris0x.dev>
> ---
> Changes in v3:
> - Fix Rust raw-string sanitising across multiple lines and hunks: mask th=
e
>   whole raw body in one pass and keep raw-string state until a real file
>   header rather than resetting it at each hunk.
> - Stop hunk lines from being mistaken for ---/+++ file headers during
>   preprocessing, which could reset Rust mode and raw-string state.
> - Use sanitise_line() for Rust comment-edge lookahead and restore the sav=
ed
>   parser state afterwards, so comment delimiters inside raw strings or
>   comments do not affect hunk state.
> - Only treat Option:: and Result:: calls as qualified unwrap()/expect()
>   calls, allowing whitespace around :: and ignoring other types' methods.
> - Exclude rust/zerocopy/benches from the check.
> - Accept UTF-8 characters and underscore-separated Unicode escapes when
>   distinguishing Rust character literals from lifetimes.
>
> Changes in v2:
> - Rework Rust raw-string handling to cover multiline strings, multiple #
>   delimiters, and b/c/r prefixes.
> - Track nested Rust block comments and distinguish lifetimes from charact=
er
>   literals, so tokens inside comments or strings do not trigger warnings.
> - Ignore userspace Rust and host-side crates under rust/ (macros, pin-ini=
t,
>   proc-macro2, quote, syn, zerocopy-derive), matching the updated
>   documentation.
> - Match qualified ::unwrap(), ::expect(), ::unwrap_err(), and
>   ::expect_err() paths in addition to dot method calls.
> - Clarify the warning wording and AVOID_UNWRAP documentation.
>
>  Documentation/dev-tools/checkpatch.rst |   7 +
>  scripts/checkpatch.pl                  | 202 +++++++++++++++++++++++--
>  2 files changed, 193 insertions(+), 16 deletions(-)
>
> diff --git a/Documentation/dev-tools/checkpatch.rst b/Documentation/dev-t=
ools/checkpatch.rst
> index 6139a08..270e1c6 100644
> --- a/Documentation/dev-tools/checkpatch.rst
> +++ b/Documentation/dev-tools/checkpatch.rst
> @@ -303,6 +303,13 @@ API usage
> =20
>      See: https://www.kernel.org/doc/html/latest/process/deprecated.html#=
bug-and-bug-on
> =20
> +  **AVOID_UNWRAP**
> +    unwrap(), expect(), unwrap_err(), and expect_err() should be avoided=
 in
> +    kernel Rust code unless absolutely unavoidable.  A Rust panic crashe=
s the
> +    kernel, so prefer proper error handling.  Calls inside comments or s=
tring
> +    literals, including raw strings, and in userspace or host-side Rust =
code
> +    are ignored.

"unless absolutely unavoidable" is too strong. The actual case is way more
subtle than this.

I am aware that the BUG message is also very strong. But we have more cases
where `unwrap` is needed to please the type system (e.g. turning `Option<T>=
` to
`T`), where on C side the equivalent is just to neglect a null check and th=
us
don't require any _explicit_ BUG_ON, although having the same
crashing-the-kernel effect.

90% of such cases you can avoid panic by making your otherwise infallible
function return a `Result` and push the issue to your user, and that can be
worse than doing a single `unwrap()` while your invariant is still
self-contained. We had a full discussion about this during Kangrejos:
https://lwn.net/Articles/1100873/.=20

So please reword the message to make it less absolute.

Best,
Gary

> +
>    **CONSIDER_KSTRTO**
>      The simple_strtol(), simple_strtoll(), simple_strtoul(), and
>      simple_strtoull() functions explicitly ignore overflows, which

