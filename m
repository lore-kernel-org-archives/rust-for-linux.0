Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235543;
	b=4SaUx7GLFV8/5wNHf3p9STRPlrbWNJ17dOOQlQMS+42S1ILbtAgBvpcaS13EoUFBSup4
	 NA1tUoMCVDg7gDN4XKT7cvW07X6VuIKSQqaZMXhHARMsaT7DulFA6qm0iEbxS+IlswRKb
	 52qWNzzFqJp+JUjoXP9HprWmw1iEinOo1+ugcYAS9NEEwyaiF4Zkkw0QpkMOtZ7csP+DH
	 xP38o3MbDiu4RgNWTywC0xbELnGo4Dvh6W93fGjGn2l5rp/PN42GDRwoEfsw/SFfW79kn
	 e509n/EeK+DUl2k8D8U6zueqSk/ybbo7R5sub28Xyn75tJ31MzG5L307XX5GM25lNzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235543;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=OA+vt6VEtBD2lbzh9Ps0Lq2a0hsg2KjVQHxnjiO3uCY=;
	b=LEnSwXqEoFfaYoRyG02QcP4eujgath3PxdaeLCgX/TZlm32sOxNP4LeDfAjHXrOAD+Hl
	 4Lz11lGxms3BClv3okOjobSKf3WT8MsMHVOWucfj1Alt0YqYIzImJttQityNfCcSCaaJu
	 10qVJo687VSqaFnMgtkOY1EotcKL/jQYI/o2ohhS4+bdL4MGw0v8wh8Af5erHOByhH39y
	 xpUIv2N7sOktSE+A1FLr6SuGYWs+FvcxhfovgSX+YsB9rymna8SRtz6MOHciUBSMUz7PI
	 B6mZ9Os3GCeI080SJtkh/FYWXXbVJZu+WdOyDMZ4NmgqS3MeBHIeqeN7zCT5EHWPRPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fAouDBwV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013051.outbound.protection.outlook.com [40.93.196.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662C2606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 18:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fAouDBwV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tbeowucrF3XJlSfAvPdQHqAKSOJN255AeijuBWhU9QOtb6qHbf3RV/maVFeOA87LQV937ija6q/pdwBxsm4fnanKG2lJxzrMG/oB4gFHn5rl6R9LZQxNNeZNpoj0nDxpsgSzM97UTTfgPSOc/WDHQPPMyrhSbmUDfH1E1MJDqu64w+2d2+uibyHWvRgM3l/k0femF7MJnVW5R5KCu4QOTT+Ci5AjST8Xa6vhFO67oXh5AFLllqFM1+zHN1gHBivLegBWDUq8SnweQv1dGgm1Mij4+1Q4AOqLs+SVzRWi2osEmB8w+PDZATmQz43cTO9HAYBeOfORp6BSv4WvSt3ahQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OA+vt6VEtBD2lbzh9Ps0Lq2a0hsg2KjVQHxnjiO3uCY=;
 b=O5+SYBzqqIsC+Qh6+Sit3fCz6fEEnkrORbpffNEI3ukM5krOySh2jVhfE6Vp9LLRtHS4+bwON1qSQFH7f3O57+0LGq/Pu4rJeWFB+yn+c2T8xBDp4OLnQXw/6JB/h36sQqoOnjS42xmG9piRdo7KHweuziJwciGNsyY/Z5IcQJPyC7nnt5ELTI//q+okNVWk23CJZ7fUmp6kWvrS2N73XJFXrcMzKBNiHZrh0rtwLkc0ggRbdHAQCLz2ZRDjS8bIQ4hNj+gtkoQIEDO/o1Jvcb3a6MLnw/XPWhtmrzDDikEMRRiwfzF46dXgGwo5pd9BM5x2SbVI4Y9jpv2l3wzusQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OA+vt6VEtBD2lbzh9Ps0Lq2a0hsg2KjVQHxnjiO3uCY=;
 b=fAouDBwVRYKb7zjqOO5i3R5OSW9iav1dHX1Cq2RsxCE4Fg0T8kJX2Iv51SpjYNEiSLSnMbuhGjTqsD3jqm1Nxpe5gvcJ+i0EnO9EDmtv4l/+7CsmNui0BgRw1E9lF3Aho6Di9ufRTTBH9edf3kIm/x3JegL4dar+lFJlnql90YPBlbm+Pm7uonWm+y7kLsIccUxzE8vZVP1ryitV0XJxUVkPnYiCi7OXH/K3NwBEqQPiBXn0VpajUuZDXasJkCcdJwSgO2I9rAgt9GSyt6Dy5lZo7UPCrk/L4zewtZ+sdfbJQjbtTgYUY2UuYDu74kvPKZVPDgCC+MGAa216kIyxmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DM6PR12MB4484.namprd12.prod.outlook.com (2603:10b6:5:28f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:18:56 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 18:18:56 +0000
Date: Wed, 2 Dec 2026 13:18:53 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Gary Guo <gary@garyguo.net>
Cc: Alexandre Courbot <acourbot@nvidia.com>,
	Boming Kong <michaelkongboming@gmail.com>,
	Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
	rust-for-linux@vger.kernel.org, Yury Norov <yury.norov@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
Message-ID: <axBhDfHJWiJCM-Ne@yury>
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
 <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
 <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
 <CAPmuOwA_6ay+VjV=QeQ3S=zb5bHX+cr+K8nxGCJYb=aapjo89Q@mail.gmail.com>
 <DNA5EVEDY8IW.BGZ0ZA19MSJV@nvidia.com>
 <DNA9VDOGX93P.30VU84MD3BFQQ@garyguo.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNA9VDOGX93P.30VU84MD3BFQQ@garyguo.net>
X-ClientProxiedBy: SJ0PR03CA0255.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::20) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DM6PR12MB4484:EE_
X-MS-Office365-Filtering-Correlation-Id: 907859c8-98ed-4c45-1ff3-08df50a0ba4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|56012099006|10067099003|261026121527099003|261021121427099003|261102123227099003|261022075727099003|4143699003|11063799006|5023799004|18002099003;
X-Microsoft-Antispam-Message-Info:
	F9WkfbaMvKetNzfQe9PnVOfk1sN0oEfQLh0pfhxNu/+jzmICECv3abLfX+FH+NeVCjIBLsHbUWHt3+mVIJKToJiBpPYN5MbNPWsZr6XHWYddhac0HNLioo+nNlC6dir4ZmqoPUSJ1ttzT8INWKak16UDGPNtf2T/Ngri1iangWse1t0PJC/q7YEb4+UlizlZoZ2fW6ji37A5OF7QI8j46h0nXDBg1MJBnn/2zngLJq1dWu4jcVZz3/2oFMaYJ/b8RrgDnBZPG1/ZNIaSAN6XbLMsNDYhuYohVAVBMKlF50CeDQPwRz0KxsFixNCwzVU3TgRXy37k89CvWztJ29WBbglVkDPj/8J+xiICm8/0NyBNvBXT84k78RiyPTu6NzDAP5jDj7l/oN3FfhFHaF96AaNAXTY32K858pVyFi2PZVsPJdGOR8opXu9CDOmRer92KttzvI9pJCtKK/bcjTl3/v6sMQUdYn8tHZE2L9H4xWTDdFstNtnvuCDwmZWnacP1Mz21r5kig9LR8TGZHBnL/rkItLm7U1XcxpPEpQrQhals7Jb5KRvZrcCn/k7Rm/70oc2b4MZCdi3WsjG24aq34AL9KRg9q0rVdddD2exc0lMvmre2Jn/xFtQEaVIv/47+vyGfSvvPJg888+P8XD83nyJFSX7iPQjZPZHDuyCHIoE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(4143699003)(11063799006)(5023799004)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jGEkBDeBYhgvSs5z8uWsKg/kzzx45BXczWfC/63X/AgqB2VgQ7zlo2892IMS?=
 =?us-ascii?Q?wsV16Er3vQyIX8/B7T1/Ay2H91Sx6a+xA6bAkdEosxp0+sWIXGJGnhYB3esY?=
 =?us-ascii?Q?R3oXRsKoZpOjaZ3odrjq9Gc1c93IzprmBo7mVTR0Xuo/ySRuDEDzYqUsz5OK?=
 =?us-ascii?Q?sB0bdndzqH7ulsQORj3+gaGw3qXo4MAkvwRDwkM9VGiQkCJ56i4e74m1tGyL?=
 =?us-ascii?Q?rvqHS8Eh9tm4h3UoRYnAJMIrgeD0DBa8l10kYQ7e1XbvtK+K0YKB/YKEqjzJ?=
 =?us-ascii?Q?sh4G+6V/WvA1ciAtBsc6xd+TfJpJeB7C02KZYLILo+ut/bVenZu4GQzBd5cO?=
 =?us-ascii?Q?hH40aBPHtb/qhoghbLSi8mgLPTeF0kvlq6hz9xJqcoQql5L2L+r2lyJWUdgZ?=
 =?us-ascii?Q?K8So/rSagPpOzUgtOlTQZIyfVkS7HSkomUM3qrKX18MDP2HKXF8rw4jbUUFY?=
 =?us-ascii?Q?Dv9VSL89OkwvanB+/2pvyrN5BYNeqTQT8K0oTBqnemMv6K8z6JJjG+8VdmKY?=
 =?us-ascii?Q?8kRNspZZufvWsJ7DXonMw/sDYCgMSsh/5/hbIXVrNdBjks6KXyOxCPOkhSlX?=
 =?us-ascii?Q?N9A378a81vmcfFhKf/HDp/gaR+JPHndOlzlGN4Qzse79cWLfPB09JvJnx8E8?=
 =?us-ascii?Q?mzw5h4HAEugOG1xEITiBWqtGV+QRNCkGoJUJ2XppBVjss6Xjps8JRzoBqp0X?=
 =?us-ascii?Q?MI71N0MB2Ri6b/FPsjPdizFW/Mh3L1rxhX0FkVfkaz/E6bSEhcrvDXva4SDY?=
 =?us-ascii?Q?Amq+2p3p+QDG/xWlaHre/VFEQTeaIJkluGxAUM+mKRRpmAnJJYcWrBn6s8g0?=
 =?us-ascii?Q?8iSMoQvXPnALD+7LQORo0VwwX6nhHmUnr0vKWVoTAIgCGzyBMAgTYQwj9q4Y?=
 =?us-ascii?Q?hoUJQp3nLpZpRau92HmWpXwzkhJXXyw4fQBbhpdjRSu5uGph0K9O6ahDYz08?=
 =?us-ascii?Q?CeTVsajjLkYoj+F1KZo+/HOn4GoKVIKcccbyUggnA9VMgijn+hhyde94OQp2?=
 =?us-ascii?Q?6ns4okZx9/UcqSeVOTCRf1FOZUOcgIW5r6VVByXpZJ3xtbu8/w2Oj6brjjOp?=
 =?us-ascii?Q?2xW8r9CqioKiH2FXiRxQ/CO3OTlXC6h0xBnwcHppYzwQziYLkSMru0nU4Yib?=
 =?us-ascii?Q?gCm56tauNO75RQyLhMHLgBpcgL5H2EMWXq9ATiSJuEegRKUjDEFgFGwZ862z?=
 =?us-ascii?Q?dem98GB6DXkQFTu42qYiYyOr7OavYKzxZdCTzYCyuprDxChfTT4i3w1XKR/o?=
 =?us-ascii?Q?SOMoK96eB9DBVilUh4NTb+Uyhre6iDjzyWtHxu3FgEiANCmwXynJ4OCoPHkH?=
 =?us-ascii?Q?0A+E2JUdePhdedMerfNWL79IkfxBLNh4qFoCRlHfUxgaqbiepX7t0PIcKBxZ?=
 =?us-ascii?Q?N9+Cu53jkJ4Xj44O+XVQzaDF7n5+k4ULeQSY8nAC67BnXSu7WhfST4he01id?=
 =?us-ascii?Q?4+o4VArMqOeCsfVU4CWEkL0Qi2Zr135X7v4wA5jCB8okHNexi7Ok/mvD8amh?=
 =?us-ascii?Q?aLICXWx+jerZYYNloAxyzYm1GBdajAtlsXflAdmqaP61eX6+eR7oVOwOSDc4?=
 =?us-ascii?Q?NAd7jkwcHr697ZfIsrBiyDv4CfOM9LInpKoiP8EF0wck46f9wST9TcBRXgai?=
 =?us-ascii?Q?eiGWxLWdarQhWt0ARyipoISxPPiGDebGjjveyMNpXoKGFGD9BkTZhjLyY21/?=
 =?us-ascii?Q?U+rCz2ONaj2+CloYE+S84BIvo8LbbcfQd/+75ztt2m7azPxDHRzFAhQCTVVh?=
 =?us-ascii?Q?OVX7oLDdvFH7KmpPmMLIAi/ZDUNTLgwpz1u4wTApc7tJlkw0S8C1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 907859c8-98ed-4c45-1ff3-08df50a0ba4c
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:18:56.4425
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ufwk/JyxC9vonU6N8iUCAmG+tLM7y2IbKQQ84GUktvVgwx97JyOEjddqL/ewCLH2Erlw3yBvhJJlk8oJ9UDkuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4484

On Wed, Dec 02, 2026 at 01:14:02PM +0000, Gary Guo wrote:
> On Wed Dec 2, 2026 at 9:44 AM GMT, Alexandre Courbot wrote:
> > On Wed Dec 2, 2026 at 4:33 PM JST, Boming Kong wrote:
> >>> Boming, do you think you could produce a v2 that does this,
> >>> and turn the overlap check on by default after updating the couple of
> >>> bitfields that need an exception?
> >>
> >> Hi Alexandre,
> >>
> >> Sure, I can do that.
> >>
> >> The syntax off top of my head would looks like this:
> >>
> >> #[overlapping]
> >> 53:8    table_frame_sys => Pfn;
> >> #[overlapping]
> >> 32:8    table_frame_vid => Pfn;
> >>
> >> where table_frame_sys and table_frame_vid would escape checks.
> >
> > That's the idea yes, although maybe only the second field needs to be
> > tagged in that case.
> 
> I'd prefer the order to stay unimportant. So perhaps we can define this as
> "#[overlapping]" fields are not checked instead of "second field that overlaps
> need to be marked as `#[overlapping]`".
> 
> So in this case, you'd want to annotate the larger-sized one, i.e.
> 
>     #[overlapping]
>     53:8 table_frame_sys => Pfn;
>     32:8 table_frame_vid => Pfn;

It's not overlapping, it's embedding, and it should not be restricted
or require any special annotation because it's a common practice.

The true overlapping is something like:

    53:8 table_frame_sys => Pfn;
    32:0 table_frame_vid => Pfn;

I agree that overlapping is weird to some extent. Let's maybe restrict
it unless user explicitly mentions fields that do overlap:

        #[overlaps: foo, bar, baz]

Thanks,
Yury
