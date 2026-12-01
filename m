Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103963;
	b=hNVvE2zr0JAvtGA0vPaRlkgzTsz8yynK531vmAwHsMBDS52LNaXsUzBXZSr20DUA7l7L
	 1j27J2Igyf2qffBTLQIuyZSDycPXpMmHbaqM8fTzHRQ3hvd79V0/fjeTTS3F6hJuymsuG
	 pUpa8f81i7rkrmux3T+3IVTtXqLjY1bJY+z/gzJr1B+ydeQ3idLm/ePPG9z8fU50CW6KZ
	 IFmmsV6Z2hwh56zs+LJ1XRiukCu7pvdx69ZM3ZdDZr+tq/xpYdGxvqOpor/Xepx2cDdMo
	 QdobcLufoFpptvp2qongijTZtxscTpS6QHoMvnlqovcvA9gNjMWRGMiF9jHx5FlMltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=;
	b=BodEkIh9wrLcbMFVPXKRqOZRFWS7XVISgFcxO0vH0/MT2AATfBrn7d6qAkRkrTNO0BQ8
	 JkUYh+52F0g/4bkacnUJIBdw/XVIVneIy2XkiSDpWVAVc0pL+6tu4kjbQPeR7O4VEILOi
	 P3hfJGuy9IC7sCJV9dV4KVaLcFxr9nt56SCarKszfMqv8vJH8XafaS7YBIlZ0nBkNwLFS
	 5bHCzdw0XFLGpWy+kOOooDTsHWC/bH/VW/VMqNPvLM6Y8h80sXz8TheUl8xZVOcQ2S473
	 NI6H4VkJPU2NBFddQMuHM1X4VCH08zuGdW3AdNFqCQRw24h9fGmujV4SACDrKkEkZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQYr9r78;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A//tlNaL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2FD606A325
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 05:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQYr9r78;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A//tlNaL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LUDd1946705
	for <rust-for-linux@vger.kernel.org>; Tue, 1 Dec 2026 05:46:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=; b=FQYr9r78B7zFeHE/
	GKtYt3//u/Wt14E0c6AQGkiKs6XgQZilGed6057Bwv/ZSoFqLg+dN16y4lWaOvZr
	iA8mId6wqd1V7LPBrCxDovGpdEtvenRThszcpny8EtIU9/fV801fQWKfopv+4GgJ
	ZwC5Ueu3xwlOk1q/v/jDKymW0tT+oU5pBI/tc+0EP/+XIQ65dhZc4kBJjkFRSRKx
	wxSZgk6gTp19CMFGNjIOcQs+X/rUCnNRJWmFzuYJ3EbrWHKEHD0IUXGUJF9PUgqd
	uODd96L07GG/S+yiTpMkcXsxu9QrMV9kr8tg4CZ+bpII1JGvl0QCakDovrJqSsGU
	i2Khfw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtp9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 05:46:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so12309126a91.0
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 21:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796103961; x=1796708761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=;
        b=A//tlNaL6JORXGsr34syRXEX4BirmsskXShFqRRA0XMc++NVLO7KuE03LhGapn8uG8
         MXiJPIXjcobOD7b2tsods5NsE4OKkVqGGouFolN7s6i0B18D3hDV22eVqtLE1t7Qoy4/
         s1ET2QunNyxQGa89SzGWoCGUWCo5Hbcpxh0GonpD46xem0fuleinkuWwqGlU9o/UWv0V
         teBRfeNrVIu5CSTuX/RsMlzdtaY9QEWIhWfsJH3z/kQf2ft7iANTMnBMw0iliSZJTSx4
         O/5EBSd0THRgnN3Ewu8oPb/nM8cdzXYDWFyr8RCCvSwrqErB7H2d7bflmOz8F8Ev/FDx
         GxuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103961; x=1796708761;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=;
        b=FpXykIp/SiOMfw6BPop9XcKVCzkgiXNu9CORmrE2ZJLl06JOV5Q4Url+TphtXe1Dfc
         pLIoc+kJonVRuOcOp8UaXIA36IH7UGT+wrkdiLqu3tpFqD5y9L/aXXaGPTpwsRhV7D8I
         6uQbLLBzerKJFKfxKBa55Jq/Lq4irvRNuVeMXe7Y5TBqK1gEldhn1MISe6LOqpXCxM/Q
         tdWrNJPtRpoP2n7uOMgfYny2BYXhMQOtnWzCfFo/l9Zg3ZEROpiyyCfs4+m8BkRIEf6p
         7YCo5kM/1bcHa7qFbEpr6CBcdYuGMqrkrnJzivtxuNu9r6Q27aPv22W5D8pIHeI4m9j8
         SIsQ==
X-Forwarded-Encrypted: i=1; AL+hErGc/GEx06xRqP6eXUgC3QRp1rizMa5SUilAzPKX0Tj1Ix5n14ttK722nfzP462fKf6+G7doAzunUjVSdBvJTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z82dqrSDfyQYDHIefPSfWftsIidqT98rH9u4mB1kl/CrCUybKFH
	oTuxYJfKzMGCblP9eKwJstWZUOdEJoCUZpaL6bakg2ISv/pcfBSzSogbFE3hUkibwbo/4RBxz00
	WgkEfOh05w0MrfkUqspZ3lGXHO3YazwCERfkohB8X5OsKdwYO6zruZecahTjMVrcHYrfu7nLASr
	Q3Dw==
X-Gm-Gg: AZFdTZfsHMxIJ/+OA3/IrgXRFw6XadiG/NANnWgbajYfgzg1VDw8Qz2I2vIfZVI5Sa7
	VKIBxOoCECO5EiVsOIlwivRIQCfmcB+AuiUEMssIcGoKSxi8Uagei358P5JMJUs2CX6WhOlU7ii
	AIvEGQRvKLV03vOeLxm9ON/1yMoMv3ALEFtXI2SrPDmaAnwjgckaMEX54Kph7XXxtBvZW9SqnNO
	3ly/ZmSf4YwuVZoRA5EXSB7j1uNSYbukjNWzsrIBejo04PFTgNrE7b6B6+MOFfn036lU/t2o8ql
	hqOiB9k1948E/VpYsT9BvkVpujD7x9KmoLgP6V1UKk9SxgOw1lbbMqHWQJRz3Ny/oeaBm0I0yJK
	Gg1Z91/juz02HN2yx/RcaVUQLxBUPXrESJidXXzaf+oSftZPJoRUxeeGW4FltKpGFmlHra7/ymw
	dvdnll4XQ5PbxW0zbYeXm3JmXa00tsekg+dEpcEDaC3lkK
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr35827967a91.13.1796103960688;
        Mon, 30 Nov 2026 21:46:00 -0800 (PST)
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr35827942a91.13.1796103960160;
        Mon, 30 Nov 2026 21:46:00 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm59121401a91.2.2026.11.30.21.45.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:45:59 -0800 (PST)
Message-ID: <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:45:55 +0800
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
Subject: Re: [PATCH v3] rust: cpufreq: mark Policy::data() as unsafe
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
        linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <179601931477.53916.8421457569118687551@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <179601931477.53916.8421457569118687551@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e5f19 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gnbuhwpKAAAA:8 a=EUspDBNiAAAA:8 a=ZLrEuAr-wMdrsATRgLgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-GUID: QLPiG-RJfqzUEo9FGc0E8LPwkNXWORB4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMiBTYWx0ZWRfX8WHLSR24GYGD
 hl4L4/YlfmgFqEeYqL8lXf2EkQuviDKBm/d2IktGJCQnCJpTpVztCKsTf2DPKRUeULvfxEnxPpZ
 wc47Ya/CMkolkQb7Z5FnRmrsowyp2Aw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMiBTYWx0ZWRfX6LU7IUjnYrFg
 p8H0R584ZpdBUfPLRLTa+GxQsIYoXymqnM7nN9yLg+FhsIBrzQJ5RUtTZYP9hTaYsJzGzuQLvK/
 gh/+v0EFsDyoSrYyxb8cK7z6J0yVeFtVf5AHLDtz8Z+qx1NPqXmWrYKM5XVHyqR47X4NBFsexWt
 XChVrKc1a9vCgT2hqVPCKR5Rtziro3u4g3ZNXhHTHmKDAjvdElvNwYgzEdygp/s7cXHhsGKWRvO
 PJqR9EXkQiyglEZLpaeMPzMd6au682szAuxz8rVr6H/SKLvjVwROjttnS5G6JoXdkFHz8Di0f1m
 QOTmRKBAZ9KMphUWgcGKnUX+rmBwzeML4CRl4wbMsfRBKHwVA3QSVW4DglsfdS6+2Dc+TOZ2BO5
 j1J2XAeUM38rPkC1kyFBro9bPS8Qj6cPhmo7IhveLc9DyvmReWGveC8dwWBpJ+KYs1cJBHKltyr
 UjodVZiCBPowriOdGtw==
X-Proofpoint-ORIG-GUID: QLPiG-RJfqzUEo9FGc0E8LPwkNXWORB4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010022

On 11/30/2026 2:15 PM, Bilal Hashim wrote:
> Policy::data<T: ForeignOwnable>(&mut self) is currently a safe public
> method that casts the untyped C pointer `policy->driver_data` via
> `T::borrow(...)` for any caller-chosen type `T`.
> 
> Because `Policy` is not parameterized by `Driver::PData` and performs no
> runtime type verification, any safe Rust caller with `&mut Policy` can
> invoke `policy.data::<WrongType>()` and reinterpret `driver_data` as an
> arbitrary `ForeignOwnable` type, causing type confusion and undefined
> behavior in safe Rust.
> 
> Mark Policy::data() as `unsafe`, document the safety precondition that
> `T` must match the exact `ForeignOwnable` type previously stored in the
> policy's `driver_data`, and update the in-tree caller in
> drivers/cpufreq/rcpufreq_dt.rs.
> 
> Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> Signed-off-by: Bilal Hashim <AeeSec@126.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
> Changes in v3:
> - Regenerate patch with git diff to fix corrupted hunk line counts in v2
>    (thanks to Zhongqiu Han for pointing this out).
> 
> Changes in v2:
> - Update caller in drivers/cpufreq/rcpufreq_dt.rs to wrap
>    policy.data::<Self::PData>() in an unsafe block with a SAFETY comment.
> - Add Fixes: tag.
> ---
>   drivers/cpufreq/rcpufreq_dt.rs |  3 ++-
>   rust/kernel/cpufreq.rs         | 10 ++++++++--
>   2 files changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b..32d8ce8 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -178,7 +178,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>       }
>   
>       fn target_index(policy: &mut cpufreq::Policy, index: cpufreq::TableIndex) -> Result {
> -        let Some(data) = policy.data::<Self::PData>() else {
> +        // SAFETY: `policy`'s private data was initialized with `Self::PData` in `Self::init()`.
> +        let Some(data) = (unsafe { policy.data::<Self::PData>() }) else {
>               return Err(ENOENT);
>           };
>   
> diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
> index f316711..e6b13d5 100644
> --- a/rust/kernel/cpufreq.rs
> +++ b/rust/kernel/cpufreq.rs
> @@ -646,11 +646,17 @@ impl Policy {
>       }
>   
>       /// Returns the [`Policy`]'s private data.
> -    pub fn data<T: ForeignOwnable>(&mut self) -> Option<<T>::Borrowed<'_>> {
> +    ///
> +    /// # Safety
> +    ///
> +    /// The caller must ensure that `T` is the exact [`ForeignOwnable`] type previously stored in
> +    /// this [`Policy`]'s `driver_data`.
> +    pub unsafe fn data<T: ForeignOwnable>(&mut self) -> Option<<T>::Borrowed<'_>> {
>           if self.as_ref().driver_data.is_null() {
>               None
>           } else {
> -            // SAFETY: The data is earlier set from [`set_data`].
> +            // SAFETY: The caller guarantees that `T` matches the type previously stored via
> +            // [`set_data`].
>               Some(unsafe { T::borrow(self.as_ref().driver_data.cast()) })
>           }
>       }
> 


-- 
Thx and BRs,
Zhongqiu Han
