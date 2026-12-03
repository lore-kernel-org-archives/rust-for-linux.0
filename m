Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313489;
	b=bU+Cz9mWqgpbA77Uw7ouHMeOgioh39nB6Zc86Gt+paBA00gWK+pzDFY/iH/xrKvSD9Lc
	 8Qtu2iF9NcS6WrLatkESLMZFq1yeDfFsDR+DBP+0BoqWtJc8rYiFksKs4Xx6A4iyTeYn+
	 NpAbyvSQ/REvflKEv6Pi6HrHi+PPErr202rBQRvJiRc4QYwxFzamgdvae75NWb1/p7YS2
	 YW7PInl5pdFXc354nFYLGGqrTZjS2RSAtMl0K/q9IRQqvusD414LT4w77aDsdukC+XLG2
	 83G/aLBlxdfei3PogPoXOS/Lfqi3gjP98A5Dbanf1o3k4u7nvKe7SJu3nXqq3c5cGFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313489;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=SZBz7KqjvPRLii0lM7GkK06qORNsnb/u6GuFyjcyDEQ=;
	b=GcTbqBqJMBN/Q9rxldNGvsAOiHISFl65rnwutNtCbVnbF2G3pWtqwcOU0IIi9iEuFWwS
	 yD2T6clplqCDD5P9ixJwgpZvkhUS04CLB+QrVb5ouA6c6s8+mOtqeyEHRGEEs7kzBFHa2
	 aP6ZdBTXFzswsLVkBCyVQZKjBh1z9gT04u+sC/FeMDDDC/oMTlu1WPVnMBXXaZCPnYB8r
	 zEC/DFYzBIUVFgKBCHkASffiUPYoKa9TUig9mfd5t4QmiTHd5q2kc2vaFHWt/ricSPF3n
	 DHp4miKKspF07oPwi3xAO0aqzFlSOsvYBg5EQYM95Mag7WzuR0f5zwf32frharAhQ+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=kJklBV3q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021095.outbound.protection.outlook.com [52.101.95.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0382260A2604;
	Thu,  3 Dec 2026 15:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0382260A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=kJklBV3q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N3GEH3IzMVA3XMjP+aAE2+jg2XZ0l07Xwi4iXV1lPVr+aqZZ/iS6B3SedAhxNLgw/EbMNh94WSYpfduvNaB5qqwxzNcHsPxFUY9pgjPSi8PhDAxjhmf2vFctFU7aGNo3bpUTFcDssvqAWfB0Rh5ynglpkhIZFWH2tVyuFkiALWjZ5CKwxslBZWdH2gi/kEEdKy+PCtuINXj+lIlm9t+V1sfO1QIWPftbL19NzluzIJvIjTgK8knS0eZwUMcRRrm6pqrwbwV7/QqVWdsPC2rO23w3bISEygXQK7Tzx6Y77GBkzctTvZcnCD7A5oiDuabgoa91qR0Eb+A+G4Ma+aOtgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SZBz7KqjvPRLii0lM7GkK06qORNsnb/u6GuFyjcyDEQ=;
 b=nJJLkfnQq9aNs+Tb3mm/UIA8G+jFoga9TtAdddqLMh7ib9Wb5HFF+znR7Oqj1AIRTlqS+I4m43xuZp6wT/DVlo2q+SzX+DCoiQeqe5swj5VWW3RRLIMNrUCoWXGuU8v++3u7Xs6ru57CtRcluudl9/5eHjpfX+MxfxY3WnGFpTIUnubEC+Rqx2G+AXUdLuc3htX+idGGRGweX0G+wTv2jwEGWvvfh7oApYqE0gnE/v8hns+oz5CsqxFbF12VoNfVv8Vw0wSOncAFHpYQdffnQHlAqR6UuY5B+oZgtpwahDmWwDQNE64M0M7Df/0wOT4N14oX8+Gn6pn4ong+P1XjKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SZBz7KqjvPRLii0lM7GkK06qORNsnb/u6GuFyjcyDEQ=;
 b=kJklBV3qM061YUyLCWahUpMNLYUmKbIVUHKfz8KyMS8tB8iAIZ8ZXQLQmsyEAccCN/Ab93lOjd8n0MJmKVvDRSqaCNroFpWClbFu4uKZeg/J9lqQ3YNK2OVfzBNs/jtfdU5zumvipgsKN8nkfcYgJPdgJ2JhcUhxcFmP7KjUhYg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB7377.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2d6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 15:57:59 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 15:57:59 +0000
From: Gary Guo <gary@garyguo.net>
Date: Thu, 03 Dec 2026 15:57:46 +0000
Subject: [PATCH v2 4/4] rust: io: convert to use `#[macro_export_scoped]`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-macro_export_scoped-v2-4-55d1b09238e2@garyguo.net>
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>, 
 Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 driver-core@lists.linux.dev, Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796313475; l=4386;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=8sfBEzd8ilIkxzxkYCzb2yxONwBY4Vp2VRKrr+tkIdA=;
 b=K2UQN4IJWA4NdEid+KuScDTOdsqooE7fu8/AAR3YhxuIMkuT7EwducMHEubYO8GAZyIEFMU97
 EFx9wtnHLVKBuIFOScODNvLr/5veikGhE4v392wPYaUZyX+WKSXY16+
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=
X-ClientProxiedBy: LO4P265CA0136.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c4::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB7377:EE_
X-MS-Office365-Filtering-Correlation-Id: 507b7f5c-0849-44c3-8516-08df5156335a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10070799003|5023799004|261009223027099003|10067099003|921020|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261021135927099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	mMiBweDXnA2TzYrrykn3IM31mmzOKCHZXgYQ4qJd+MnE5YD4cMgOrOdi4mydpBf0ngGk8OL67xlNsJbVZdxcIaFQfXF9nns6XxBpFj276maJPpTYL6cN4CiC3aqtx17pD+w3hELQaWLluLukS10tMqnNDirWtZcnbL8VtfHgYB8aO0vMItPVoOcRqxgZgwzdwFGrZ4GBzptJ0fc0A5DAbwojy+uViAJaKL9YN4Vtx8joYYGnrqd2nT9npQ/Gu+SbIbfQFg3p/MY+9XDJbV5SFsaQPNg/IzYYo8WTvbgOeAXO5bYd73N+BrK+UaJDggjqxbQuptFnuK8W6ix/ofSvaAmPlF3GrUIJ6CTCGU2JJ5k8u2OF1veJJ9G3lQjsO4oLwi7P72NXUWxPgtoFhJBE1N7LKiIBgCcwmubLKJ8xwMLyOgs4ugYOI9x6PkcWcCITWfgNxZ1CPbE7/00X+LQROPzLncU5/6AZZ4FO44Oa2SgVH3QPuDrUodlTh8irClxOEWIVcLxeGd9g53vGuGF6PpBNcOpUyeHFdudwfK1H8EQCM21Rwia6/k1Q8cO56oQszKwopRSedS/r21G0Qy4A13xyftN6wpmytfFIQZBCn94t17U60tsWo3vdL9pZrfd1hqmRdeXRjyaJ+1NGD7Q/W4lKzDQe/k2DkkRh7FWiqEmEvauzaH5fGQFXPnicNJdOLBYy2P5u259Q19V58LHZVA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10070799003)(5023799004)(261009223027099003)(10067099003)(921020)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021135927099003)(261102130727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXZWeDFXbHFZRnRDOTRtTUNQVUsvY09FV2l6b3c3SzdmMVEwWUJaRWswYkda?=
 =?utf-8?B?UVAxRXVjT2pLcnFNSmpjaTM2bFgwTHhiMzhKYzY4RXBHY214MnFnKy9aZWxQ?=
 =?utf-8?B?ZFEwQnhtbXJxRFR0OTZVeHlJaDRyTStvSjNqdG43eitsWWNsR1A1NUdUSUcr?=
 =?utf-8?B?SDFSOGo3NjBSUUZESVNMNTQ2L2pyaG5IVVJ4UEg4RzE1dzBmQ1dZOFovbC90?=
 =?utf-8?B?S2ZLMFJyK0czeTRKOGlsM1BqM0FvaC85VmNsN3J0YjBrcGpmT2RVQVdwaVUw?=
 =?utf-8?B?Wk1LM1U1dmpBUTluVzZsUHRGMkNnMHk4Z29UYWEvc05HS2R2NGxvOFRQczJp?=
 =?utf-8?B?VkVJTVprb0dML1orbWpJSFppR1BabmhWdUNyQzkyY0YvS0ZLVThCT0EvNytG?=
 =?utf-8?B?bEtHYzY1N3dqajlaTWtDd2hDVG1EckNVb3RaRWY2Mlhib1d4d3owUkNrTFRZ?=
 =?utf-8?B?bWk1dTVlcE5rTGtybUVaRUNwenkzQklsTmFzc2F2a3RzTDdSaEU4WnBGb0ho?=
 =?utf-8?B?dzU1NzFZdWxjWVlySXVrWnV5RjBSQW5GemVmVTBvNEo1bGhLamxndFgxV2lY?=
 =?utf-8?B?RTI0MGRrTUhBb0JHN2UxRU5KbjRlSkZHTDhXTGljdGg3bjRseEVDaXRYeHds?=
 =?utf-8?B?S1RJMGJrQ1hIV1F1TS8yWEFNR1BVQTNtUUsxUmVMQjltRTFvQ2EwQ1B5S0FM?=
 =?utf-8?B?VGE0K01Tb0hRSG9PRUkzUGVpYnBqOEdqRGxzSUFZektmajl4N2VvWFFWejZx?=
 =?utf-8?B?elVYeEpBM3h4V0J0TkEvN3VMaTZtNnQ0VGlYNElpVVRoUjJ6NUN4L2F3OHlj?=
 =?utf-8?B?WTY0bitIVSt6UEIyVmR5N2lveHN5dDF2WG1pY3dPc2h1YzhuZ0locHgzeGJL?=
 =?utf-8?B?b3RRUHBieDdGenFJRW0rOFFkcUpKVy8xK0Y5WTlnbGEzc25GZEFIZTFDL3FG?=
 =?utf-8?B?Q3JMWjUvbjFVZXpaUWJOa2tXV3BzeXdMVE9BSkhvYWNRbGh2NzlZRVNRYllP?=
 =?utf-8?B?N1IvY3dPUzVSQy9OSmNIMGptbmJmTE9qYlBPOVRta0Z4SFR2OEJER1F3UG9R?=
 =?utf-8?B?TFFPOThKaHFvMUUxWUVXSVMxVE40U3ZiWmU5Wm1ISDJ5YWVyaS9LZmNHYVRk?=
 =?utf-8?B?ck5RRnU1ZGJqWGJZZmJvVHJjN3hwaEFTNThjYnh4T0toMDgwQTk0S3d5d3VQ?=
 =?utf-8?B?Y0g2Ry9uZEFUR1B5aFRRNlRoY0VqaStRcXpVdDQvdmg3OUlEMW5hc3k3TldV?=
 =?utf-8?B?NnVBUUVTRHZDR0poVjM3ZjJVSzV2bGVSOWZ5MEtFTnVtTHhKUEhhWnBrOFBP?=
 =?utf-8?B?WEUwMlJaeGlGZmpnbTNIMUtPRVVUZ1VLblhndHl4RXRrTjVnNUJudlRlQXVP?=
 =?utf-8?B?L093czVEYjJEdmllQUMrQmYrZ2hMSkxzL1BhNnlzUUN6a3cvMHRmNG1SbmNF?=
 =?utf-8?B?d0VpRzJRdERoc3IvL28rcVRaZlFPakRESTZqcUVuL1ZQYUZHb3JzRkpQVEdL?=
 =?utf-8?B?ZnVQaldmTFZyRXMzMzF0aEgvVTJpTkFnQ0pkajVOTnBYZ3FNQzdTdVA0VFZR?=
 =?utf-8?B?N084QUVTYTZVWSs2ajdVWXZlUFUzQmI5OFlQWGs0SmI5RXJtaGRjVzkxRjc2?=
 =?utf-8?B?TXhCcDNGTklLMlpqQkxzOGZPemhtd3dCSlp2VWhYNktkN1FRd3dWcW5FY0dB?=
 =?utf-8?B?bDZFVDZVVnduZ1ZMeVUra2NGbmtEWU05eXg1VGdlRGM1c0UyemFJckJjNUJj?=
 =?utf-8?B?VkJJWVQzRG1ZMWR1ZVZhczJtSmF3L3VEZ28zT0JXZ2N4dFI4eGJOL01GeERw?=
 =?utf-8?B?QzRxc3JjbkdoNk9MZTdyc2oyTWtNc3A4ZDFhYThoSjJWaE80RVFJRGxFS2o2?=
 =?utf-8?B?YzREdVhmL01zaWFidTJkSXU2UTJodEpqK1dyM1RvaFlVNGxIdWk1ZzVFWjla?=
 =?utf-8?B?dGpGSGt1QW1wbTFDZTdUeVN0R3U5YkZyOUVNMk9qWHFxc0JlNDdZb0pLVWI1?=
 =?utf-8?B?MGtTVXdSZVF3azIzaWlxTERlZ1hTc3pjTlY2YWJUSHlQSnZ6dUVxWnZIRFhW?=
 =?utf-8?B?VExNeHVoSTNkNk5CamtzQTVMWXgwbE8ySC9QOVBteWw4ZXBEWTBxNTdmaW0v?=
 =?utf-8?B?TnYzcWRRbDhQUU5DUFFDTmFYZytxMzFLTkpXSEkzU242NUJrUGJ3R05qZ0lU?=
 =?utf-8?B?amxQMHpKaGd4SkwxRXNHNXdCcEFHMG5YcGcvTnNwT0pjNzl5NFBINHJNZThC?=
 =?utf-8?B?cTIydDNOOGtaYTJuME50L0NJbG5jQ0tZOWFiZzVQem1pNWhGT0x4YmpBREhu?=
 =?utf-8?B?ZENPSUpIZVJqanM0a1FxMnlvVlZ0cGIwNVZqNCsrTTRQVFhlU3hqQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 507b7f5c-0849-44c3-8516-08df5156335a
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:57:58.2535
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: akWdF4mmZPavvaPff8zE+WFDIMhQeK+9sQ24Jc0O4Dtf8qrivji7Wvg+nuwDwJPK045Xc/Xag86YsMV67XlGuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB7377

Convert I/O macros that use `#[macro_export]` + `#[doc(hidden)]` trick to
use the `#[macro_export_scoped]` macro.

Acked-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/kernel/io.rs      | 31 ++++++++++++-------------------
 rust/kernel/pci/cap.rs |  4 ++--
 2 files changed, 14 insertions(+), 21 deletions(-)

diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index a877df11a03e..746187cf49f4 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -10,6 +10,8 @@
     num::TryFromIntError, //
 };
 
+use macros::macro_export_scoped;
+
 use crate::{
     bindings,
     fmt,
@@ -1818,8 +1820,7 @@ pub fn project_loc<U, L>(self, location: L) -> <T::Backend as IoBackend>::View<'
 /// let reg: Mmio<'_, FIELD> = io_project!(whole, build: FIELD);
 /// # Ok::<(), Error>(()) }
 /// ```
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! io_project {
     // Register projection
     ($io:expr, try: $ioloc:expr) => {{
@@ -1848,8 +1849,6 @@ macro_rules! io_project {
         unsafe { view.project_view(ptr) }
     }};
 }
-#[doc(inline)]
-pub use crate::io_project;
 
 /// Read from I/O memory.
 ///
@@ -1867,15 +1866,12 @@ macro_rules! io_project {
 /// let field: u32 = kernel::io::io_read!(mmio, [try: 2].field);
 /// # Ok::<(), Error>(()) }
 /// ```
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! io_read {
     ($io:expr, $($proj:tt)*) => {
-        $crate::io::Io::read_val($crate::io_project!($io, $($proj)*))
+        $crate::io::Io::read_val($crate::io::io_project!($io, $($proj)*))
     };
 }
-#[doc(inline)]
-pub use crate::io_read;
 
 /// Writes to I/O memory.
 ///
@@ -1894,27 +1890,24 @@ macro_rules! io_read {
 /// kernel::io::io_write!(mmio, [try: 2].field, 10);
 /// # Ok::<(), Error>(()) }
 /// ```
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! io_write {
     (@parse [$io:expr] [$($proj:tt)*] [, $val:expr]) => {
-        $crate::io::Io::write_val($crate::io_project!($io, $($proj)*), $val)
+        $crate::io::Io::write_val($crate::io::io_project!($io, $($proj)*), $val)
     };
     (@parse [$io:expr] [$($proj:tt)*] [.$field:tt $($rest:tt)*]) => {
-        $crate::io_write!(@parse [$io] [$($proj)* .$field] [$($rest)*])
+        $crate::io::io_write!(@parse [$io] [$($proj)* .$field] [$($rest)*])
     };
     (@parse [$io:expr] [$($proj:tt)*] [[$flavor:ident: $index:expr] $($rest:tt)*]) => {
-        $crate::io_write!(@parse [$io] [$($proj)* [$flavor: $index]] [$($rest)*])
+        $crate::io::io_write!(@parse [$io] [$($proj)* [$flavor: $index]] [$($rest)*])
     };
     (@parse [$io:expr] [] [try: $ioloc:expr, $($rest:tt)*]) => {
-        $crate::io_write!(@parse [$io] [try: $ioloc] [, $($rest)*])
+        $crate::io::io_write!(@parse [$io] [try: $ioloc] [, $($rest)*])
     };
     (@parse [$io:expr] [] [build: $ioloc:expr, $($rest:tt)*]) => {
-        $crate::io_write!(@parse [$io] [build: $ioloc] [, $($rest)*])
+        $crate::io::io_write!(@parse [$io] [build: $ioloc] [, $($rest)*])
     };
     ($io:expr, $($rest:tt)*) => {
-        $crate::io_write!(@parse [$io] [] [$($rest)*])
+        $crate::io::io_write!(@parse [$io] [] [$($rest)*])
     };
 }
-#[doc(inline)]
-pub use crate::io_write;
diff --git a/rust/kernel/pci/cap.rs b/rust/kernel/pci/cap.rs
index 62f263ada1b3..81e59798ab1c 100644
--- a/rust/kernel/pci/cap.rs
+++ b/rust/kernel/pci/cap.rs
@@ -237,7 +237,7 @@ impl ExtSriovCapability<'_> {
     /// VF Offset itself.
     #[inline]
     pub fn first_vf_offset(&self) -> u16 {
-        crate::io_read!(*self, .vf_offset)
+        crate::io::io_read!(*self, .vf_offset)
     }
 
     /// Returns an iterator over decoded VF BAR register encodings.
@@ -252,7 +252,7 @@ pub fn first_vf_offset(&self) -> u16 {
     /// memory BAR, or if a 64-bit encoding has no upper DWORD.
     pub fn vf_bars(&self) -> Result<impl Iterator<Item = ExtSriovVfBar>> {
         let slots: [u32; NUM_VF_BARS] =
-            core::array::from_fn(|slot| crate::io_read!(*self, .vf_bar[panic: slot]));
+            core::array::from_fn(|slot| crate::io::io_read!(*self, .vf_bar[panic: slot]));
         let mut slots = slots.into_iter();
         let mut bars = [None; NUM_VF_BARS];
         let mut count = 0;

-- 
2.56.1

