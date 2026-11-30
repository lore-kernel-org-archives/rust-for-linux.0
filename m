Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027012;
	b=TPw/hMowEUsOJvjmXpXOqIKo+Qx8s1Qw/KKCNwOV2nyk6tdHGDWjiS/p5qs69G6j+0v2
	 m+/DvMzkDkisuACNjKLi3PbLXMrM6Z9RSuZnhoL7+S1gT+oXVgmlSCrMgIo8mf3WF1opY
	 ERzM+joAbUpAyRNbAYiESgjJy4N07OMs6Z0RpFDgBH2LT+Z3jC6WbhpeVTDhpH2uj7JyV
	 SYKRfyPmiYM36I4+rvvp6WKzC/9mpLHYOp1xeVuRq2AaHFRyyIpJnAYO5uwrAK06N7jc7
	 XAAUTnz5XtAdQzscbeyPr1gC4I9MToFWismjIvU+F/Ir79ok3f4hySgsFpP5FAh6jMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
	b=dtkH110TWvgrL/3Ja1FpqxR0zt1oSgd7cJ4Y1t9k7ZaXJO8aKJ5KnAqHU/HV2ufo2xW4
	 ps+ZFVhVmH9vF1/AFCxrYyPyJhaxVwWEyaWaeCBabDN+sHLuTFESjys1/z786e/iX+RNn
	 v/PA1LNzAFWG35LzYzRi8BL6VKydaoAgr6y50ykNRdo9ALh7lilTAbLdqwF08K1pKIeUh
	 2tX1vgKTh/6PEJm+6tlGTNErci6kswY68IxbSG2awWMKrVRfEyfGbaYKTfuSjdxMlcDMo
	 RutFAKZnn8mhif5/qgfFIomD86RZ7xqTGPdyAiZWdMTCqWfHQ3rNVYo1QhvQwknUcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUFUtm8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h51puMR1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC457606A337
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC457606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUFUtm8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h51puMR1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GN3g1808482
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=; b=DUFUtm8lUnPDm3wJ
	yB1pJ53flkc2m6v1AUL5GoGIkPFIF6V7HdSyjtyo7aivHfYFLo6Zdf1sc7rwMr5/
	t4yzTrR6k++VouvCfgi0gaPn18uZ9ePrbuGFcRJpOkSV+6jjF0bu/1WGEj8jQTJ5
	vAqd0PplUXRM+oNaXWUqWI+fOmbkfVMbYigQxh1JSsgDPQVR/7eqWsK4yF819LCD
	KZ5QZWXUp7O6nA+MkxlHMuCUM8xh+rAbrxMmer9AUMy1Eb3i6kJK5sozRIII/I0C
	j/aUZj7LG8xeQo9lQxcobi9PULBIBaLbafVYeVmssWhWfV7dqQvjAe12viM3HvRu
	qHgk/Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5cae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:23:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso4469407a12.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 00:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027009; x=1796631809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
        b=h51puMR1bym+dxgZe1md/CNFTL8gNinQ/4aV5Er9OeN7nSvZvnh3/QKbi2u4LoMACU
         s00SVGhxv9mkwuryDY3A7NChqhrXmXtgKBxHRqrPghx/msR5jpfZ3l7h4WqUIMwVLanC
         CAVHop6D9OxF7ihoV5pRFZ5tR7bimBwPxJ42gAPKQXItEo/ynYBSqeu0Yo40Ed2QKduo
         /30Gmm3u52CLN0NRcNay/2uPe6H3khMrDATn9dEQ/2jpwU3OI6D2BUSzEbrEeEYyJ1ln
         rfDO2TCOaF7Q7zUCDKj2zxVEYhAyPDjIVXYMs0vIIraLhHOdFt8HOVhEkKy6c0GzkAzr
         zktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027009; x=1796631809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
        b=u/ZaeyN5E9eDRVqrP53HJgjDVSLnBceETfVR22+A6zYQQltrKOH1U7Oo9Jrzw+9PKy
         xV/7YWtefsfHBe9ICV3zlNRNrwjrcQTsL4g//YwS3alDab6ITDU+3zOOfr3fXQG5wGt9
         BxcDzTFUB/GA6xfTnnsMXwmnuBW0ofzBHiLB/8SCkotL6X9+UiSQB+HgH+OSAdMTCstL
         07UXyviumg4rioRH5+7dTc/mzR8aYGwkoZ2Bc9dWV4fnL3Q6q8gZR87YsgzscHNRoh8j
         XPvk2vBYVs7O/y4Zg3vS1Zl3HF2il6JS9PZ2vPgmmbGxGKQzdAtAOkjc/MGT54ne9V4L
         A0mQ==
X-Forwarded-Encrypted: i=1; AL+hErEne4pv5dT2X+k/nMAkPSaMoSGb2Oawy2sy10kGrZqn+2mV5lb/7PF5a29+QaQCVDlhomf4ve2NJ0CR98op+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+T2XuZMKk2WC3G4dst/sUvP7l+kbn6M/YhxZtm3mLFHNgO6NwN
	aKA7PZUthTx+NqJhtdHElDBHMu1KbcwQyZUy+6V0pTT9/dzGLaUEcpl9s1yOjd8+LueQdSoM/ch
	LFYjoxsdSDSjZB8CkcGA1QOsjo/7h4qja+bKHxSq+2cx/e6iYJ/dRVHtCvaiSvyCaFy2MBQ==
X-Gm-Gg: AZFdTZehD0wdWKHp1/q8IKoXWFEdBfjSV1/uIumaxp4KXW5U1AZCoyzlk36OoTYxg8o
	JAIyUV7bw18ZEj3JxGQGHYr9Rk/shwo6stemSoukpX1s+TFiIiNY1U1Nb7jV5E5dRMZ5Q/BUaUa
	OqX1HX4b9Yu3SmKH0EIp7NEcsAc0GSfFC4HYTlxorUAvamJkZjdDcv1Z8IDBwn8Og711tAQ1yq5
	a92WBvtJD+NYiFeCrb9wpPkhE4rzPBK97umqPPDKHRmYOAil9VNXETQ7mLnd9P5Yin/JeCeibqY
	iyWstiC0P+1qeLyxMXGmYXo5fPu4R0r+zEjD3JjzuU3e6PDfWQCXJRJB8kBNG2V0dBDQUVhqRId
	V/kLXFfw0e1tCkengfuBXae18cOS4nERhh1IzJq/awnn6OmmqdaXwV3N5z05rqrwMl8cCN70vy+
	6DoxcMNfKG453307WdBjp3BIF7o+fWko6AburdpZpxNrex
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr38280480637.36.1796027009094;
        Mon, 30 Nov 2026 00:23:29 -0800 (PST)
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr38280448637.36.1796027008468;
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm16640183a12.24.2026.11.30.00.23.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
Message-ID: <e3b35f70-bfee-4308-8794-6f23a1a2f460@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:23:24 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: avoid dangling policy->freq_table
 on init error
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127124018.972-1-AeeSec@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127124018.972-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX+tmsAYJiwd33
 VScTcW2ZxbYey0Eevu/D8hC5wgf4pLS6iO5tr0Cv14eeQJxWCXHwF/JZnXGtyt5QotmbEHPAV1N
 MBHemmN8LlZoc+DsMGsN24nN36umScrB/Z5CpKwi9ym0eRRFreS7GrhGUlXMdxBfcacjbxDqj8n
 OW8WdV3jhA7BmIbhgqKqP7laqy/7UkJG6tuzpg5wl8eLoWnIFRpMC9OAInZq3JYrja5/fOSHoGi
 C9zcYMCTxouMaPf1Z5h8AvJcAie2GQo5njAziy2vGiAU9+E/uYmkX/w4uVemuRBie0CWoijtabZ
 FfM7nI+sulNqbcQP5QiFf1PxkSRKU480ABw7XdBGr1I24TC7+LsmsMsrGN7C0yX97NIJaBte5fD
 bPPjMvleL/R02OKFp0IPZVJR9XhXbyaVOKRmLU+fWPy4cJaaLFKcMEMf1VfRxJ4RnmvNlh6PpjB
 PPvEoijI2TqrjFyROdw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d3282 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gnbuhwpKAAAA:8 a=9PHvzMhqFhntmdE_RmMA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX+6E4Kdlq2ZCd
 e7jws06Pl9s4+G5OTqdZTc1A1Bt2AeVNodcEhj1KSzxenwFBLayu9tx0pB1rL7JNSlwMSzAt/sK
 IIAj5f9x06wME9ayr0+7jQVndnKVoMo=
X-Proofpoint-GUID: bMY25TiGak1cqZHGCacrnrXUv1qzAhEp
X-Proofpoint-ORIG-GUID: bMY25TiGak1cqZHGCacrnrXUv1qzAhEp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/27/2026 8:40 PM, Bilal Hashim wrote:
> In CPUFreqDTDriver::init(), policy.set_freq_table(&freq_table) stores a
> raw pointer to `freq_table` inside `policy->freq_table` before
> policy.set_clk() and Arc::new() are called.
> 
> If either policy.set_clk() or Arc::new() fails, Rust drops `freq_table`
> (freeing it via dev_pm_opp_free_cpufreq_table()), while the C cpufreq
> core's `out_clear_policy:` error path in cpufreq_online() only clears
> `policy->cpus` and does not reset `policy->freq_table`. When a policy is
> reused on subsequent CPU online attempts, `policy->freq_table` retains a

This should not be a real issue: a policy whose ->init() fails is freed
by cpufreq_online() right away and is never reused, so nothing
dereferences the stale policy->freq_table.

If kept as a cleanup, please reword the commit message, drop the "reused
policy" claim, and consider handling policy->clk in a similar way.


> dangling pointer to freed memory.
> 
> Allocate the `Arc<CPUFreqDTDevice>` before installing `freq_table` into
> `policy` so that `policy->freq_table` is only set once `init()` cannot
> fail.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -134,15 +134,13 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>               .set_transition_latency_ns(transition_latency);
>   
>           let freq_table = opp_table.cpufreq_table()?;
> -        // SAFETY: The `freq_table` is not dropped while it is getting used by the C code.
> -        unsafe { policy.set_freq_table(&freq_table) };
>   
>           // SAFETY: The returned `clk` is not dropped while it is getting used by the C code.
>           let clk = unsafe { policy.set_clk(dev, None)? };
>   
>           mask.copy(policy.cpus());
>   
> -        Ok(Arc::new(
> +        let data = Arc::new(
>               CPUFreqDTDevice {
>                   opp_table,
>                   freq_table,
> @@ -151,7 +149,12 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>                   _clk: clk,
>               },
>               GFP_KERNEL,
> -        )?)
> +        )?;
> +
> +        // SAFETY: `data` owns `freq_table` and will not be dropped while in use by the C code.
> +        unsafe { policy.set_freq_table(&data.freq_table) };
> +
> +        Ok(data)
>       }
>   
>       fn exit(_policy: &mut cpufreq::Policy, _data: Option<Self::PData>) -> Result {
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
