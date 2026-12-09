Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790537;
	b=1UVyEWFritB1eD25bwl3/NOlh2lAoG7KF+GeXGsDWj3d70eIYZi3H2maamrSfUJKbHOu
	 dBKN38pZI1c9pVycSHZ+JP1xXIOXN1FcSEEgEWH8UHtJchZ6bsitWJ4Vafmhi1M9m+XXw
	 ewDMICiDWZVUHSU3QbCe+iwi+ybaLmeaikVd2b/OojdfG9ZISrq4Uwcg2qTZ3SxPpgxXc
	 YdHPS0qIbhjWN7diiXZ5pa5PEc2mtI5/0m7CYSuRQmeh/rofIxn+4a8ZowP7xby9xV/YU
	 jx58Fe7LU0KkCT4yX/04il8X/4g/+cmdCDjy/V6KlD87uoupUMA0ZV+OZ8IWCM3YH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=;
	b=aWUVl80+NqiuvxKc8ZLiM42puRfS9YTcSHfprQezoh7TcSYhe1nk1wuc2XWbKBwRd/Bj
	 V0EH4Glq9yBU2f0XKvG1fidTOOaiDw4COm1U1n57DF6FIIrwF5A2tJWvcPYTPjWV2CEIs
	 FMxZ2Hj/8uPal6jStE4lemLdf9+kkb0ySdSst+QTNI6wUJZPkyyGdq3Elsw8DM4LNBApD
	 hYOfmMjO20wpPcBOvkcARkJVqwRssmTcgwFEEcWRkrstc6RwadNEN0gAoJTy87zdlu6aW
	 /K2OXsgfqt1eKT4Mir3PDNwEVPfzncTKw8MouRlj/up5bWL+2qOZjk3lMYck875z+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnR+KBum;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TiPA8/SP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2805606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 04:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2805606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnR+KBum;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TiPA8/SP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KjwkS495289
	for <rust-for-linux@vger.kernel.org>; Wed, 9 Dec 2026 04:28:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=; b=bnR+KBumCiuOXxyT
	+Z76yYVBBvMtpM2p1j6Eyw86VfROTZqwQt1LhNAHys2UJ/QqMC7XrQF0Nt/ZDhyA
	ptEOSF+g1Z1icJfDLrYo5MFWZa9UO3Ts6jVR+sS/2CqB9tllnLLPZf7wl9mjZykg
	LKjqRxl8xxjNx1k8oVYVbpcm/+jPjjwMR9M7ciQPlwEsg4ebvfePKndEiuTheoq4
	d/N3ydhEEdvFQINVkcFfbbwFWhKsNK9TRSjxsk/4c3qXAlmhxpkDnq4WQ8AASxAl
	L9Xb5RC6RWDGXU/b/QmB93oV5Vm5yRiNp1Xa3oAoa0l2YHTwjl+YcGd5FhYIOUU6
	6k/HLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3een-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 04:28:55 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so482637a91.1
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 20:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796790535; x=1797395335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=;
        b=TiPA8/SPZqka5ZGiK7noNWlGWfQ6+VBfQtvL/bbDIiT1BkUB0wl846miWJ6K/gQKh9
         HhRhSuqMGszb85zOpQ3MHhcgFM6U2kwELtUV8pRWJBukByySI8Vy+YGYMmuOJvLA/FEi
         QrWIDrbxvq6fitD3p31lKoqJX1Dg/rG5fbszbx0jvrPpIFaxSYOuVlLRuK4l/OQO/bwC
         JRzjQIhV+Ilmu2BJKPIWygdv1J8Q0Ez1Z2O+A0a7Kae4VR8stU2FbnKuUGApWVsJsVsP
         ffADE/uePWexAljkQ98PJGKW/jWfHaT9qMxlRmSd4r/4kx4QEJmvWtbaTLYsnFjsml47
         Zp6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790535; x=1797395335;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=;
        b=dcYw39UEqVFu9dzg132wklMyQR7fkrv6vhU8LLjz1thvqniFfoCSGq/jnI3K899q7N
         PtkX8uK1bZj+7vl3qtf+Y5jIiqdmfCUkEj/+bQQSe73GnlR4VU/FLRvQoa0H3ij2Wm0b
         4F3rViRH7lqKCtfkLBfG728WTzzrHAIPipErhVnDpfQW2UGpKFijYpFvGkAbqbiYA2V9
         44a0NQCGqrSxjHrteK02QY+9v9RCfs4LfhnHuW4JNFEsM8ADGXn8S89i9rX/8Ys2Adox
         w3m3S+vi57BghuUe3hYT9AWD17+MPSQ+o1GA/O7yOtxzRk/H0OujKuimYw3UUUvP6gBm
         gmFw==
X-Forwarded-Encrypted: i=1; AL+hErH4qCxDUITGTzP5W3zsZJOlKNGA9EEYJ4D5cNUOcIXbG0PkzImW19f+4xR8+lqGEXxyg6XKYZ0LO6XRGVWqFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMZM+7xKtgJIvRVKRBXnPyTb99imYr+iJhYIc/03hhPd3AJ4l2
	jYYuCJ9lcfNIjHddF65jIz2FiAXCw3XQNygFGBApKsxbCLDNjXtaIIwQNNnKxwTfclRNgXvkgEN
	AJ3WESw7n1tsLv7q2VIa/5Xn4eJjKIcZZqKYWXDxz3Y8NNRLE/XhCm2+T/OWjvrfQu+yFqQ==
X-Gm-Gg: AZFdTZeIcTOBCrmT5mOpdco0yh/vHGWScREylic4FjiBkEjBbznB4z5L+OPjIhkGpCk
	qBpr/2yuDN1am2LVYFnhljmkZdtbmMKjtHF/4YZyndonhGlafpivUpIIh29sDbEZLu/nqgsAHUY
	esl/AZbdCv3IYddcDmbr4oD6XURllsaiyyFNRaHk94tcQe7SXmclHq7q2f/S+qCYEu27nkfyZcF
	/KHZ0Ob2zJ6hZzXW2o38qCPURg6zbayYsamWdykhul7JLItqCU24brLHW8Jd51Bteoz2Pkp9E2Z
	zgTTYZHbRTS5aDPkQvHYPuz0gHz2JirSXHQyJ2uoSUSA6W3W1AB7Zsa5dZXdFi7zb2aIG3Q0/tB
	sOqxiGNdsoP+qvkp9WhZJtD/u7VE8rnA3/WhysbsHf1IwUT2wdFQKnF6yxXg7ODrKTy2q/VW9wU
	AYBBrCLKu6QJNN3l6sILBkh+nsuFZsvqZeRCYjLC6qOg==
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr1778587a91.5.1796790535176;
        Tue, 08 Dec 2026 20:28:55 -0800 (PST)
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr1778572a91.5.1796790534663;
        Tue, 08 Dec 2026 20:28:54 -0800 (PST)
Received: from [10.133.33.8] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884ccde03sm155493a91.15.2026.12.08.20.28.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:28:54 -0800 (PST)
Message-ID: <eb39f7ce-938e-481c-b9d7-c42644242b5a@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:28:47 +0800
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
Subject: Re: [PATCH v3 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from
 `CPUFreqDTDevice`
To: Priya Bala Govindasamy <pgovind2@uci.edu>, rafael@kernel.org,
        viresh.kumar@linaro.org, ojeda@kernel.org, boqun@kernel.org,
        gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
        a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
        dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
        acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, sboyd@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, ardalan@uci.edu,
        zhiyunq@cs.ucr.edu, dzueck@uci.edu,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261208233328.213037-1-pgovind2@uci.edu>
 <20261208233328.213037-2-pgovind2@uci.edu>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261208233328.213037-2-pgovind2@uci.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vtlNvyQ9m-DglSXWBGv1Qp0wkGXixK8y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNCBTYWx0ZWRfXzrgdz5tiwvmD
 +MdUPFJVMU7n6jWRQbJv7M8P4uDvNDZ4gv7SubCVQjI2EcqVzOnseQ3SvgGOxEMWUFIWZkir+HE
 Hf5GKiIJ8FMkdSInIwgR1uUltp/P5rS3zdDfJPf7CfGv0EvLBpG8NYJF0WYharEo2U5++rdZVN2
 CZr/1JEosdmSt5CWYrKFWFrP7KTwBLNeiuMtZDM0KVxrFdXjRH61qHiFUmoZViBhRcKQBZKXq3+
 /YXXG3gVSZ4RKt9v04hGmcWC7qS0kt7AID+Tsxg4WFGky68In25KoUclffiwqXCuPGugK73DmLC
 vKp6Dg8faI1HVCmQBHAnHLXuEaADpBSP9yn9ZZnu6rJRYGWyby8Kz5oPRHfmZZm0WOl4QUwEitu
 XfnLirkEg2Y4liEaroqtc8CWVOCZBwYZN/anvxphkwkqUzlMUIGTYtJqhm7+S7MZdQQ9LQxQ4EO
 +HOTG0JyHmx3X85hZfg==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18d907 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VvkyaSL2VutvUyaFQUUA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: vtlNvyQ9m-DglSXWBGv1Qp0wkGXixK8y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNCBTYWx0ZWRfX5P3hMDIrJ868
 C3U0pooEv9YanKROGigY25TLATj8iEhwrBBZDFK/P7PXHACFhpTW6Vpb7fHjgCEGdC/ic2zVGz8
 Hv/0dxxRf6uFHiA1S6R7xIUL1MSf/Ik=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090014

On 12/9/2026 7:33 AM, Priya Bala Govindasamy wrote:
> `_mask` is never read after `init()` and does not need to be stored
> in `CPUFreqDTDevice`. `CpumaskVar` does not implement `Sync` (or `Send`
> with `CONFIG_CPUMASK_OFFSTACK`). Removing it is necessary to allow
> `CPUFreqDTDevice` to implement `Send + Sync`.
> 
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
> ---
>   drivers/cpufreq/rcpufreq_dt.rs | 4 ----
>   1 file changed, 4 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b7a1e7..69b1ad66f5ac 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -45,7 +45,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
>   struct CPUFreqDTDevice {
>       opp_table: opp::Table,
>       freq_table: opp::FreqTable,
> -    _mask: CpumaskVar,
>       _token: Option<opp::ConfigToken>,
>       _clk: Clk,
>   }
> @@ -140,13 +139,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
>           // SAFETY: The returned `clk` is not dropped while it is getting used by the C code.
>           let clk = unsafe { policy.set_clk(dev, None)? };
>   
> -        mask.copy(policy.cpus());

mask.copy(policy.cpus()) copies mask into policy->cpus, just like
cpumask_copy(policy->cpus, priv->cpus) in cpufreq-dt.c.
Is there a reason to remove this copy?


> -
>           Ok(Arc::new(
>               CPUFreqDTDevice {
>                   opp_table,
>                   freq_table,
> -                _mask: mask,
>                   _token: token,
>                   _clk: clk,
>               },


-- 
Thx and BRs,
Zhongqiu Han
