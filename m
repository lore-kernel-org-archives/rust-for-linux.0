Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043963;
	b=DmhO7Bz49a+2OYVENI5rrvUnhS7guWkMtL28WrbuQ8/32LVFbfill1rihF697Zs2qlfQ
	 Im63BnHW1DjVLFMD5+Byn07nQYh0O7a8sR7IAhlZ68rr1JPCpaKehplvanWWWzu76ZW+W
	 HQkD+CBaeG9HizyHo8pczl5KubTLXeK1UnbO7ZdxB7Olnd8INGsbbKj7ZhmHBR2zBc5Ol
	 WIKg6d9K9IAA77NQ6xXOpKyWerWKtPypM4NrXKXbpwX7IOzaj5opzcxkHUtKI/UEk1qVX
	 Tgl45DwjCJOsoXs4R21T9NLbHTxv0nkLgVD/ndALs1uOq+b4fP1Yczp+xIozF1VzjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=;
	b=eTuXewZO7LZEDYf8yshdBDb5acnsLSWww6Tg3412cPpGrFZYeuZ2QD/10QoRFdcL3Irt
	 nTWzeRVLVZIX8LJiJhp1jxB1NSkD4B7YRhxyPwjXQmoCiRASS1+Ph+FfZG3Y4gylmVuFZ
	 SckD/8pPYm3j7g6jGgXT6ZE4mU3pwkskWWSGcYw2p6axRhVM7JudHpwI292890lHTr+Hi
	 FVaZUbzgsnIpU9ReVKQbEgmwSNw01pRLnLZD+D/5OSwnjXzn1CyWfOIdlpwaMI8+K/Knt
	 jKMc1tf5G1nGq046hNlKLkELr1yFI7I4+sNpG6r7vpnRvJhOW3DcUMudFqUr4kdrcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOAWlGL8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt6u9BT6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19EA606A68D
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 13:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19EA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOAWlGL8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt6u9BT6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2IR3018016
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 13:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=; b=fOAWlGL8JBuCz6Dw
	gPcNeiQQtCN058TmEdKTH8oKGZ2b+sPyylOLn+RYB23lcQ/IM5pg5kfYHM7wBzza
	0g9AqSQn+CtIlzV1mNQlPeqdgnpG2O/y6UaymUnEMr6Pd1AJKjyzd7IzGHLO4cdZ
	sHtHZnr7dy8vJhtj1MJffa+bcNuIJDFpr6lNbVl9Ni9X8GBbqpgcAuV33UmWvogP
	gERZnSLQuUupHGDcDIobPn5ytOgDLViSKMm6ajoL7Wsrkh6dAtnPxWeeQpGzUgih
	3fBLdBFkgUuirqH6iCPYYK/rlATWAM2RrVArQ3ze371w38/Pj9luxFrVvUHyWNsI
	ieAoZw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphstg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 13:06:01 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so8071034a12.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 05:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043960; x=1796648760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=;
        b=Xt6u9BT6A+OoATHx2uj+LEaxjNmK8CCBKQ8k2LmiSciQd65Rv29DymRTQzC20owlto
         yjLIpouTl5egEAOyZ4QBUHNXQL5Wi+8E/0tpTjpNKDxlZ1ecYxgo26+XzgONozPOtirp
         EUBHmI2kzsLM/XsT+L2c/tcFiJXjDM1s2FSaJlGjZffM/XW1j26f2ymS/bPFW4U28fZp
         UgjOLjjd5j14CuEovTbsKLwQM0I4wTpEDUQnaH7h09DhIckOl+JZc5qRijX3PeKhB2Zm
         zBIViiHP29N29JO0IhlxZLL7ScaziHWzC/bVysaLnQpp+4pI3PDiYFKnyj4bNpV6m2qO
         avmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043960; x=1796648760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=;
        b=MUwmyLB1VcNcQy8k4Nk5xixTW05rxrDnvLdkYEV16l0bgy/4WuRgkM7zX7mB4QxIBQ
         0bhhgMaaZWnT13aiH/rwjIVSw+JtuYtcZNaRCsyjWfI4jcN3fyP9O1ui/QVkzk7M1vG6
         xRn4CPPe3Fwl1plcYcOiiuDmoyPEEIZl4Wpl4xNpDzWJ8LTlFHUyLWNyD1xGPNHVVYkV
         IlaGYAMsGBKGKL4SeQ/rGosrjo0w8uPGKFhiq80E83ab5Wv2d1ThvpKm8O+CbaLyz5zE
         yPtr2IJzXrI/myhDglUB7UBPRjMWyw6kkrnKJaL+vW9FSQCB//ceJO+t/XWKg4npAtDS
         nfCw==
X-Forwarded-Encrypted: i=1; AL+hErGfWNfno96MZvKax0YuB8LIzbeWr25sgIG2G5TmYx0HSbOQ9QtP6Pcb5cFg2qeUZ07HpV61OOK6/BLXKEFCYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z818sn8nf2rqK4sHwKfFUzSud27qjnKitrd8flMkliAn86IuxL9
	TGDYXWTs5OCxFz/ysBVLuwitL6VFRqLxftytGbDcZNHOBWxz+ddIb6kgsEl6rQs15rzRsTp8geT
	GRCzcfpArf4kjzbHMhJPBnCbVS7/96qMUIv71JAvBEn7Bc5XhcPSP3cAy3B6nKC7UANQgrw==
X-Gm-Gg: AZFdTZej5YISTH+rICnda3SNxUmfPnv7o8o40bczjiPa59B4C4sitQGRWRvQYACTGc7
	PvZXF3EVD/yed288lgXfEDqZM+HjNLr4JjYVSwMj4oJP/6YN+iM8gf2JOIpoDMvlMTa2CO6TM+j
	ByrN7/iOFoQ6C4XYJjSE1GTjNEzW9gYEyI/anWBF3l6/IVzwhJf2vdU8FY5lUhVx+Xbu9yT63jW
	w3FmFZUuvo5zRRdRkJ3lEQf4iXxmLd4H2uL61XHa25JCHCJnZkijYfq1KPoRWUOZBgOol5pPcxq
	wcxEgnRNUh60NMr36dEyRb+KncCm02vFZJi5Kws2pQF8jsdh3xKxsPjCWhK9WGwK4XIYLiJYfgD
	hul58a0pE8oVnC1G7u12xNJmAZuOFIup1v7SBcqgP/zkaMrO/Gn51SHrP8jArVxDR9QBxPgwZT6
	TLAdHsuAyiPoaMh1k3W6BoziN6YQXe9NPQ1Gth4oQngQmb0Q==
X-Received: by 2002:a17:90a:e7d0:b0:3a7:3474:b1ee with SMTP id 98e67ed59e1d1-3b41cb3276cmr33284574a91.60.1796043960117;
        Mon, 30 Nov 2026 05:06:00 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3a7:3474:b1ee with SMTP id 98e67ed59e1d1-3b41cb3276cmr33284522a91.60.1796043959342;
        Mon, 30 Nov 2026 05:05:59 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm17881276a12.19.2026.11.30.05.05.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:05:58 -0800 (PST)
Message-ID: <8c1cd0c9-b854-4516-9915-8d3498d49e47@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:05:54 +0800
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
Subject: Re: [PATCH] rust: opp: clean up OF OPP table on error paths
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        Miguel Ojeda <ojeda@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127121129.1150-1-AeeSec@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127121129.1150-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: GY-BhDchs01JzenxAF-ufNzzZHbJz72X
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d74b9 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gnbuhwpKAAAA:8 a=MokDgb9BjlEwHILOOzwA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX5CBTv9AOEmr8
 YPjU+VUP7JPfyF0pQ2NAtesmX/0eR5TmR2Yg5uo50vVhnVbhu7FqqPHTdmkDAvHvqLefc/V1Wwr
 Ci9s7dYUWsbrmEcNF0h3u12CvYLgZzQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX4jbnHFlASzxy
 coICBH0j0lFJzUtB+0G5OMekQaTaAeMSAMqnxZ53qXVB9zRAcux31fDQvNAx5JrfAj111nCgGvg
 cZ9mS+nv0wePAl4x6fa5qryBRu8rhiYiGOxolb7hWa15QVJftu9t/q7A09QgYLqEqc2Zby9p7AS
 IcDz3hwPS2TBrqXpsOOXPx18uFppkgp25HsyKqPbbfL5HJSF8RyiS+KzZRmD/+KKqVfhAtlmbZo
 SB3aCnMF/LvVlkpa8oM+zOEp8GjV8dWWuf9NkZ3er+f2jYxBB5jf2/vtu02zD1dQ+frzSqVJcsX
 5NJdyvs8Tl5irZUgN+73ZIPZeHUL83JEKXaynokSDPk0ADBT57UMviwrQU8aGs6mM8vqw60o44x
 EfAXqmxwmeqLZApPhhM/JcnOZW9F/zvbx1wW5erNJt+dHkSKm8T/UTdoaLXl+L4MS6WQ/qFwiKK
 gzOMs5DAKQtD2fu9eig==
X-Proofpoint-GUID: GY-BhDchs01JzenxAF-ufNzzZHbJz72X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/27/2026 8:11 PM, Bilal Hashim wrote:
> In Table::from_of(), if Self::from_dev(dev) fails after
> dev_pm_opp_of_add_table_indexed() has succeeded, the newly added C-side
> OF OPP table is leaked because Table is never constructed and Drop does
> not run.
> 
> Similarly, in Table::from_of_cpumask(), if either Self::from_dev(dev) or
> CpumaskVar::try_clone(cpumask) fails after
> dev_pm_opp_of_cpumask_add_table() succeeds, the C-side cpumask OPP table
> is leaked.
> 
> Fix both paths by rolling back dev_pm_opp_of_remove_table() /
> dev_pm_opp_of_cpumask_remove_table() when Self::from_dev(dev) fails, and
> by cloning the cpumask before calling dev_pm_opp_of_cpumask_add_table().
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> --- a/rust/kernel/opp.rs
> +++ b/rust/kernel/opp.rs
> @@ -667,7 +667,14 @@ impl Table {
>           to_result(unsafe { bindings::dev_pm_opp_of_add_table_indexed(dev.as_raw(), index) })?;
>   
>           // Get the newly created [`Table`].
> -        let mut table = Self::from_dev(dev)?;
> +        let mut table = match Self::from_dev(dev) {
> +            Ok(table) => table,
> +            Err(e) => {
> +                // SAFETY: `dev` is valid and we just added the OF OPP table above.
> +                unsafe { bindings::dev_pm_opp_of_remove_table(dev.as_raw()) };
> +                return Err(e);
> +            }
> +        };

This rollback is unreachable/ a no-op. Once
dev_pm_opp_of_add_table_indexed() succeeds, dev is already on the
table's dev_list. dev_list entries are only removed in
_opp_table_kref_release(), so from_dev() cannot fail here.

Even if it did fail, dev_pm_opp_of_remove_table(dev) would repeat the
same _find_opp_table(dev) lookup. It would get -ENODEV and return
without doing anything.

Please drop this hunk.

>           table.of = true;
>   
>           Ok(table)
> @@ -689,14 +696,23 @@ impl Table {
>       pub fn from_of_cpumask(dev: &Device, cpumask: &mut Cpumask) -> Result<Self> {
> +        let cpus = CpumaskVar::try_clone(cpumask)?;
> +
>           // SAFETY: The cpumask is valid and the returned pointer will be owned by the [`Table`]
>           // instance.
>           //
>           // INVARIANT: The reference-count is incremented by the C code and is decremented when
>           // [`Table`] goes out of scope.
>           to_result(unsafe { bindings::dev_pm_opp_of_cpumask_add_table(cpumask.as_raw()) })?;
>   
>           // Fetch the newly created table.
> -        let mut table = Self::from_dev(dev)?;
> -        table.cpus = Some(CpumaskVar::try_clone(cpumask)?);
> +        let mut table = match Self::from_dev(dev) {
> +            Ok(table) => table,
> +            Err(e) => {
> +                // SAFETY: The cpumask is valid and we just added the OF OPP table above.
> +                unsafe { bindings::dev_pm_opp_of_cpumask_remove_table(cpumask.as_raw()) };

This is only reached if dev is not one of the CPUs in cpumask. The only
in-tree user, rcpufreq_dt, derives dev and the mask from the same policy
CPU, so from_dev() cannot fail there, for the same reason as in
from_of() above.

Should we consider dropping it as well?


> +                return Err(e);
> +            }
> +        };
> +        table.cpus = Some(cpus);
>   
>           Ok(table)
>       }
> 

Please keep only the clone change, update the commit message
accordingly, and add a Fixes: tag.


> 


-- 
Thx and BRs,
Zhongqiu Han
