Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423706;
	b=lEkygqYSivukqJvR6nXDsecgtzsJQjUOa7hJJy8+fQm9CTaWidwMc5pAh2whtf2T0NaU
	 fBCwCpBtKT/UyEfJ6+j9wNeEyqYPJrz/wrGaiuqiNZT3RYqiRR8KF2jRgnxqCeG9U75BX
	 4a2OF4oFH3nwjeZp4yCR3EAp0TbvgEgCDd/4KHel0ynke9djeuS3EIAHVFeRezcZ/OlWL
	 TjsKilQ+NroKjmRAxTs8o6U5H/kL1dZRHJCCkQ75W0wIsOh+T/zQtHw1WjzimaTmGfJoA
	 jveWRdK3lzoVkAvmMxrDdZeN9AESCo8csSHddNaayQcUeGjuyw3FUmAOOs5KRtkqYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=;
	b=mjKxvM3qBkWeHR15PnezAhDdK/7raLmoGNTvRbP6eC3YmgWGz/0O4EI7fN4cQIp6BdE8
	 0uH+ARsyR39sekyjx1pkDjL8zYR0DTtNhsOvFg0gwm7CNHDM9xswf8iMDUcpNwv6gNUE4
	 qBKBAoRrJ7VEOhXW9AvyV5WOu79TfztXBLaV9u0Fwxe2uYwYVSF+pkHhLUKA94sXk90cc
	 Nt4YDLuC/7hWv9fukYUdhxWH1YKC5dzQKbLtRqn9f1OTzQ1jKX/Q0fKWQyMQZ24Z0JaHT
	 O1a6BWv1nAr2VgGYLRhrrlfWXDCJVySnDt84z43Ib6QJ1938ILcZ7sO8WY+1fF6+TmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSs461xp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPMWbhbc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DFA606A320
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DFA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSs461xp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPMWbhbc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGZh258820
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 12:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=; b=lSs461xpYepbD/cA
	kSmbOcfhzeJXRNm8pzr2xSYYSEJr8TLxOc8c//+1NKsnXq8r8wHvkCA6ZC1N7Zk+
	0qrcOn/zWCO1A9v2ggQhvl7fkna13TzWQngaxjCdJcP/ABFXHPCXUhimBxjglZ95
	vEz7uz37rmmPS8kjRsjFobGjUxHCzhVq0PMKStm0xSXJ5oSSgYJMmoQy86g+/7P6
	slnteD4DaItBj/RbtmizSiKBALy+ZuUjvSqyLuqHvWrqwQPHrMFp+yxyuU/XT6qt
	0D5Y0HzzfLyw7tfnffwGUwFuAeqeeoZAJSs6gMH/ez9UyS6Gx77oIuekcogVH4vY
	vUUwYQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gp3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 12:21:43 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so25274625ad.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 04:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423702; x=1798028502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=;
        b=IPMWbhbcj3Y+D2YI1JCA6TJyRkSIQjUpVqkXvbtnsaGxtQxS9jlGko7moTiXMHxWTo
         ov8Lygc8Y9yWmQs7ZOE+AE8okR/2dqtvZD9N9xzvr6K5kvCGLJgYEK9VmoB9Poy3lFbb
         gc5Q0cqOoVTM8a9B+N8hxR25fGPOE4wuADQHwdv5JDL2+11vtSykan/kXO21LOHvFtsB
         FCjUICHiJdIcEpyZlXkemRO21k8Szur3rMQ+eYEZsaT+BhCfvYHcKuHKZXZeOzy/WNiH
         Ek8Z4yqJivX9I1VTxNO+8/WOSZ0zhmBpyiaZ3+RtSL8hts26xjcSmiloRBMHvzm/1wQt
         vX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423702; x=1798028502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDCGtA45cNYd+TrBUWl+Wsq1mO+ztgB0U2YEwuarlFg=;
        b=HtrLML5BSNQTXZtWlB8Jt4ktFSLFME6PpGd/ACgarSYj/bNDIyrDDkNkWAIu9r2+WC
         0PnFFDvtAS5OeJ9WlWm1t4695eFiZlbxHBnvSaa8AAaNy6lP0ykTyA/dm36W8h6q6kaK
         s28RGGWBr0QC6K7rwhOtv55SoR5C+Byx1yAIhc0+Gpedt2a85Xzrc6csiXwpoMdbQNko
         uOgDJKLSCl+CVY+zJca2O8NcFR8+BaRRls5b5DaDov5RUBOkJvFoqjq0ssth6yEMB6li
         c5ec+FXEOQ6OqqcTVcjkjpsQGwZlGMR8LIgff1jZM8QKrlDX0TrJ+TrSHRwp6z4P4IpQ
         gRDA==
X-Forwarded-Encrypted: i=1; AL+hErEA80sezJ67rhkAvxHepwPkuefL+JDkZXYG4+NgyAFCIUqIjEf/N5XHF/ys9fV+2tNhrF58dANgGb8I+TsSgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOee4ZmOiUSnRaGw/7h7oDdPV1LYtnfgK/2vgZ1hbzKi05Uu3I
	uidT+6zH0yxZNfkpxhdUl9uMRXq5PWk5Wra20FxjYDCXuPrgQE8qOUuNSopgbLCYyl9Yz5hpcot
	9+MXvJ2bp8fn6RGUBoypvgRLOBIE46n9QjwiixcWUdr2Dq3A1TeqRVW1rHvnZ7vilZ/+H2g==
X-Gm-Gg: AZFdTZevmhO7P4bwgK6qeuFm+8ncSJg1R0/FsEhbqlvF7ZrL8MfFIoFKEn2w2/t1Or/
	/REDqXA1vokKdnWisdF+0Ce66xeDeC8Gau0eOvtxIvjQIc43E+5K37POeeG3qWlRwxOOpDnXLqP
	YSWV/lSI1WASoBCsr1mTmvQCY6Jagc5vBFpZEYq3eAJSvBT+/yk4czY8LKgdx72hIn9R8RJS9Ua
	W7bR88SY2U1RlCRW3HyOI0d7yChwDdau8UE8kY5KpZ5/13nVmt0q8w0xqhJbFw+w4x5cF1dV7eS
	GE/k9FyIL18F2uUnOOgp6bF/gixvHGJb5g0gxo9CcS67IvnExw4Rb08tLZ4QRPnKULoOuvp9/II
	HNIX/EwnZjlSp/vq0Bq755LDOg2ZTsuZMUozuKYEaRsZ3ZO1smHY7ch4JsurnPT2U9kPo0xoo6A
	NrFsE6YUtZ7rKYMyC5PPAUaCHzLldWzU+xbPZxaXh4LhfbFUWmjnMk
X-Received: by 2002:a17:903:8d0:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f51ffb593dmr21566025ad.55.1797423702239;
        Wed, 16 Dec 2026 04:21:42 -0800 (PST)
X-Received: by 2002:a17:903:8d0:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f51ffb593dmr21565615ad.55.1797423701670;
        Wed, 16 Dec 2026 04:21:41 -0800 (PST)
Received: from [10.133.33.93] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm44589635ad.27.2026.12.16.04.21.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:21:41 -0800 (PST)
Message-ID: <ac663d5f-3b8d-4aac-b6cb-1fb9822e0b0d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:21:34 +0800
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rust: opp: hold the required device in ConfigToken to fix
 a use-after-free
To: jjuha@vt.edu, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
        Gary Guo <gary@garyguo.net>,
        =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>,
        Benno Lossin <lossin@kernel.org>,
        Andreas Hindborg <a.hindborg@kernel.org>,
        Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
        Danilo Krummrich <dakr@kernel.org>,
        Daniel Almeida <daniel.almeida@collabora.com>,
        Tamir Duberstein <tamird@kernel.org>,
        Alexandre Courbot
 <acourbot@nvidia.com>,
        =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
        linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bsNXaiS8PwMoOzGbb6Fw_hufb3YES2LV
X-Proofpoint-GUID: bsNXaiS8PwMoOzGbb6Fw_hufb3YES2LV
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228257 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=jbh8L8pIyXFoVKp9:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=j_V2uKRBNEfR3Sk1izoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX57T2Ceju79hS
 epvnTjUKdhhgtDynRTSj1x3dLokgB0Min2JZBtmxBCjWyjQ0qk2T9KYJ8mcYoTG/+FQx/e1T2PI
 d6IK7FUCNgfky0HDC+GhNrRoWoQxO/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX9wlylEDA/amZ
 IrpdzMUPw1e7gDGbh7RwyMZkH+3hKC8uaRCrieFelZQzar8JfwqTemM+WEZNJaEAgn9d9N6dpFm
 FN9Om6vc2eX1ZzZ8Nko38CW8/+SAlDps/GxpE/HM5+ahjwka9I2huCxZbNjcqFaWdQjHU4P73+e
 8YTXoLscYs4DUAAe4gtTT/+57Kr+IhjHT8bR8IOqs/zhF0jN8CMiIrhc2rBmJz8F/D8uB2ZWbju
 VL63R5gXcaifnET+rvGn1QxYIb5xr/bu2fItZR4HVbxsmdmhc2IJqI0tRKLsGmZHuHVtGiRu9Jw
 em19EI+/Rn6kM4od4pJM1CkCFTVKPkrSn4JAZuIdva9kdHFBPYZOl8HVavtmz0pTsgDrIQE3pcx
 PV2F4nA0uYFrIsGaCvTR2Z3vg75F00cFhlAcmkrG4HRdyoMzJjMmlOQrgJA7n5is4M5b379/ofn
 9pXe5CWUKO5EeITbPnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/15/2026 11:18 AM, Juha Jeon via B4 Relay wrote:
> From: Juha Jeon <jjuha@vt.edu>
> 
> Config::set() passes the raw pointer of the device stored by
> Config::set_required_dev() to dev_pm_opp_set_config() and then drops
> the Config, and with it the ARef it holds to that device. The OPP core
> takes no reference either: _opp_set_required_dev() stores the pointer
> in opp_table->required_devs[], and _set_required_opps() uses it on
> every OPP change until the configuration is cleared. If the required
> device is freed before that, the next OPP change reads freed memory.
> Safe Rust code can get there. So, the abstraction is unsound and the
> SAFETY comment on the dev_pm_opp_set_config() call is wrong for the
> required device.
> 
> Keep a clone of the ARef in ConfigToken. Fields are dropped after
> Drop::drop() returns, so the reference is released after
> dev_pm_opp_clear_config(). Update the SAFETY comment to match.
> 
> No in-tree driver calls set_required_dev() today. In a test, a module
> with no unsafe code calls set_opp() after the required device has been
> removed. On v7.4-rc5 (arm64 QEMU virt, KASAN), every iteration gave
> this report:
> 
>    BUG: KASAN: slab-use-after-free in dev_pm_domain_set_performance_state+0x3c/0x8c
>    Read of size 8
>    Call trace:
>     dev_pm_domain_set_performance_state
>     _set_opp
>     dev_pm_opp_set_opp
> 
> With this change, none did.
> 
> Fixes: ce32e2d47ce6 ("rust: opp: Add abstractions for the configuration options")
> Signed-off-by: Juha Jeon <jjuha@vt.edu>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
> The fix could instead go in the OPP core with get_device() in
> _opp_set_required_dev() and put_device() in _opp_put_required_dev().
> That would cover every user of required_dev, but the C users today
> (genpd and dev_pm_domain_attach_list()) clear the configuration before
> the required device goes away, so they do not need it. I can send the
> C version instead if you prefer it.

The Rust side seems more reasonable to me.

> 
> With either fix the removed device stays allocated until the
> configuration is cleared. genpd has taken it off the domain and set its
> pm_domain to NULL by then, so later OPP changes skip it.
> 
> ConfigToken does not hold the device passed to set() either. The OPP
> core keeps bare pointers to it in four places. The clocks named in the
> configuration and the table's own clock keep a pointer to its name,
> which clk_summary in debugfs prints. The table's interconnect paths
> keep the device, and interconnect_summary and the icc_set_bw
> tracepoints read its name. The tracepoints also read it when the paths
> are put as the table is freed, which can happen inside
> dev_pm_opp_clear_config(). The table's device list keeps the device
> until the table is freed, and debugfs reads it there when a table
> shared by several devices is released. So, a ConfigToken kept after its
> device is freed can lead to reads of freed memory, but only through
> debugfs or tracing. None of these is reproduced. C callers have the
> same rule. Holding a reference to the device in ConfigToken the same
> way as the required device would cover the usual case where only one
> device uses the table. I can send that as a separate patch.

Agreed, that is a separate issue. A separate patch sounds good.

> 
> Tested on v7.4-rc5 (arm64 QEMU virt, KASAN) with a test module that has
> no unsafe code and test-only scaffolding, a genpd provider without
> hardware and a bus whose unbind removes the required device. The
> control keeps its own reference to the required device. Each case ran
> 15 times, 2000 iterations per run. Iterations with a KASAN report, the
> same in every run:
> 
>      v7.4-rc5               test      2000
>      v7.4-rc5               control      0
>      v7.4-rc5 + this patch  test         0
>      v7.4-rc5 + this patch  control      0
> 
> rust/kernel/opp.rs and drivers/opp/core.c are the same in v7.4-rc7. The
> patch builds on v7.4-rc7 and applies to next-20261211. The test module
> is at https://github.com/jjuha0/rust-opp-required-dev-test/tree/v1.
> ---
>   rust/kernel/opp.rs | 17 +++++++++++++----
>   1 file changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
> index 62e44676125d..e49c820f92ee 100644
> --- a/rust/kernel/opp.rs
> +++ b/rust/kernel/opp.rs
> @@ -314,12 +314,17 @@ fn config_regulators(
>   ///
>   /// Returned by the OPP core when configuration is applied to a [`Device`]. The associated
>   /// configuration is automatically cleared when the token is dropped.
> -pub struct ConfigToken(i32);
> +pub struct ConfigToken {
> +    token: i32,
> +    // The OPP core keeps the required device's pointer until the configuration is cleared, and
> +    // takes no reference to it. Keep one here; it is dropped after `dev_pm_opp_clear_config`.
> +    _required_dev: Option<ARef<Device>>,
> +}
>   
>   impl Drop for ConfigToken {
>       fn drop(&mut self) {
>           // SAFETY: This is the same token value returned by the C code via `dev_pm_opp_set_config`.
> -        unsafe { bindings::dev_pm_opp_clear_config(self.0) };
> +        unsafe { bindings::dev_pm_opp_clear_config(self.token) };
>       }
>   }
>   
> @@ -492,10 +497,14 @@ pub fn set(self, dev: &Device) -> Result<ConfigToken> {
>   
>               // SAFETY: The requirements are satisfied by the existence of [`Device`] and its safety
>               // requirements. The OPP core guarantees not to access fields of [`Config`] after this
> -            // call and so we don't need to save a copy of them for future use.
> +            // call, except the required device, which it uses until the configuration is cleared.
> +            // The returned [`ConfigToken`] keeps a reference to it until then.
>               let ret = unsafe { bindings::dev_pm_opp_set_config(dev.as_raw(), &mut config) };
>   
> -            to_result(ret).map(|()| ConfigToken(ret))
> +            to_result(ret).map(|()| ConfigToken {
> +                token: ret,
> +                _required_dev: self.required_dev.as_ref().map(|(req, _)| req.clone()),
> +            })
>           };
>   
>           // Ensure the closure does not accidentally drop owned data; if violated, the compiler
> 
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261215-opp-required-dev-8aec09d9850f
> 
> Best regards,
> --
> Juha Jeon <jjuha@vt.edu>
> 
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
