Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626146;
	b=oMnjinRVt36Yb9H3nWPRMWj7KykT8u6RDl/Uy3IW9P854cAvZtvSqK41nBshmpqkIXwn
	 c2or0wpDhRMIOyyqqaHt054exuzW95CyzXxDbBx+e5LV3MIcXA+zGh00DpL1T4jen/jyz
	 Jsk5q+DbGlDBkVz73ZAX968WWQdDJ7RuyFINpvDhqAZKn3LyWCbSk6DPT8ZEc51C0sES2
	 u91HcWqo4Fun/ChsaOVzFY2jeQ0TfcxDlJWDDuSRa5jMwyQdlGWmpmJmxxsdS50Cojb3h
	 mvVAcCvlrR55rLOvFBTp3ajGtFJ7dFuP9udAoh3S9VVitS18HXXMlmp3EgRHEYRgPvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GUPno/Y0AxVTpHaVrLGUEfE9rQa0ELQkcdrJpQUuZl0=;
	b=Ky9RwXs9CW6i6GoWf6ttE4u2gx9lVFmmPzUbo6CJ/E+TgAsn62/lnMW4SXP2OwE2PkKG
	 75YN19xoUqmnf0iYwNnZ6b5L8NHXqzLC91KW760NweqtKvQ0UuOKq8+l8j8jTjRChp6gz
	 In0nzquvR8tBYIlK0KCItDpCeRzIk43CYC0fnuWGw5Pql60m+0yQbCBl5aDbfBrpMoUeF
	 f+Evd7tRZoW/6Aumw+fB7VIhPdo7YXwZLfiw69c0sGYRxHFnHJA/+Gp+6UAvj4OyBLWPC
	 s1MS7KgMprAGaPJUWq7W1ydYXLx0v0BsgleZxUUmojb8o3OlExmeCzQtpogWaANzh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TYwabdyP;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A38606A31D
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 06:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TYwabdyP
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so4212436eec.1
        for <rust-for-linux@vger.kernel.org>; Sun, 06 Dec 2026 22:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796626145; x=1797230945; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GUPno/Y0AxVTpHaVrLGUEfE9rQa0ELQkcdrJpQUuZl0=;
        b=TYwabdyPa41h8ia2Vf0CzlQddjZlohYmlwA3SjIcwyyl5GaWts5uAw2KpLwUrvQMCU
         qGs+GhyVd88q+vx3WbTpJLzQNUIXC5s3yrmgy2ZuCBIoJBo4Qbjf6ASqNVBh2bE+ajM5
         4HxHURjT9k4dHWe2nm6CgO2suEIV0E5bJo5OSmS1VD329K7FlBAjwaJB6XJfbR5k9DIP
         VWdWzGt7+N9+z2nOsv4OnHqLLOI4kXm2+o3sFNNDvkoD0BCK0V9CDC89zzVgyIVk3xu7
         teJMWKlnDJh3vSI+lNRpoEfs2avq06Zggd9nUpVYpq4LnYNigcSP6uNpE+gbVRmDD/PZ
         e/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626145; x=1797230945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUPno/Y0AxVTpHaVrLGUEfE9rQa0ELQkcdrJpQUuZl0=;
        b=X7zqhiJtd0ffEaKMpfoFIX5anS46pdA1eOOU/gxMxRd/RH+vgnGRoKPvfjDpeaa2iJ
         OMh4dy7hnrHTF6Bkr8HGnv+R+qGFdbf5Qj7koUYbhP9iWWJ7hqdZwgv1wpPnBfrRdJ+5
         NmUxbhVm43voztP0MhwlgYciPcObd68YxRlE9j8zswzdSAuIoBmbB1F6nyapbCQI7KHX
         afW2HvVbo2TzWDh2qIQJzik2GZCIsRYwgwS7apscTyxI89vRw537S0Kvtj9CpBDzHEpU
         ABdO1/B+bia3B/1I79STBs7N5vp+hnmOUsDyAdB+J9taDTEzqgd+067GPY5DsqXT+5ep
         NfbQ==
X-Forwarded-Encrypted: i=1; AL+hErH4OZlBXtNE8XkRICXf6BCa56G5CUfy4ojdTMEgiscwpVtz/r4Vzxhc6G4PqeG5z4ihUW7VXMPY6yxzXwMMNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPdrL5GIsfifX7mcOmFOYPGXVIHWpVLitvNh8mIYBtUIKNj3AI
	ql56MF0k6kaXlWc9oKRxdnpyZ4x1oA3BvHamUfC11VFYSEVFS3UqToLLSeOFtOPM52Y=
X-Gm-Gg: AZFdTZdOMWVqK4pd5DvYZV+uhuMfaVaPXuXd2XtNBdnJ3H1iSEReS2b8SyFUNDSvpUB
	GQmWsm86zblMg/4ObF1lszw47TLFraPRmvK8U4gixxZuyPVd37HubT4nt7QU0uOWTWGEXAvL/AF
	YbQsQ6oxT32Uhx0BHk7T5nLhI1F5q6Wbhapi3As0GT2ABHZzccFgSdv7ZUtbqZiMvYdwAMAkbE3
	Um+1UUkXtvuu14GHxT1MFTd3u/NolPq0h28dGH/NhQnuwwOHOVgpAwvKB5uGYaC7C0YeEkJIhVu
	EVcMlIfu3+XCHXoYQMFVvfaX6fjPOQ9vUIqYETH1aMCHMh537/VGgjQmpHDsZ05TkpCllHvYc4W
	8aRggJ/IAA7m4jvYa/MFESl4wKdPPkD87naTmc/g25j0Q83gKppXVuRierL0XixwkILD9V5858W
	YYw/MQFxu7Noo6j52kV0oTVCl9FYjI23tP/x0MsgMxjUob5Ecl5VWtkKQq7vcQxjlQftRdkDuTm
	v5/rZlFMIrZqzuwnGblru0cZu1zyDg1HHdMuzDmNZAgO+3ZIj9p2ulesanUgjcwuvY/bv+sw8ug
	QcBE2tLxhbwvGQwUbNCqz9u4AS1H
X-Received: by 2002:a05:7300:cd9a:b0:386:b526:24d1 with SMTP id 5a478bee46e88-38752139bf8mr12310135eec.9.1796626145207;
        Sun, 06 Dec 2026 22:49:05 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm64464919eec.18.2026.12.06.22.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:49:04 -0800 (PST)
Date: Mon, 7 Dec 2026 12:19:02 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Priya Bala Govindasamy <pgovind2@uci.edu>
Cc: rafael@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org,
	daniel.almeida@collabora.com, tamird@kernel.org,
	acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com,
	sboyd@kernel.org, zhongqiu.han@oss.qualcomm.com,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Subject: Re: [PATCH v2] rust: cpufreq: Add `Send` and `Sync` bounds for
 `Driver::PData`
Message-ID: <axZW3ovpIXECygX4@vireshk-B250M-D3H>
References: <20261204010823.10596-1-pgovind2@uci.edu>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204010823.10596-1-pgovind2@uci.edu>

On 04-12-26, 01:08, Priya Bala Govindasamy wrote:
> `Driver::PData` is required to implement `ForeignOwnable`, but
> currently is not required to implement `Send` and `Sync`. Driver
> callbacks can obtain shared references to `PData` via Policy::data()
> and these callbacks could occur concurrently on different threads.
> Additionally, `PData` can be moved across threads through `init_callback`
> and `exit_callback` which transfer ownership to and from the C cpufreq
> core. Therefore, `PData`, a type which may not implement `Send` or `Sync`,
> could be accessed from different threads.
> 
> This is a soundness issue and no known failure is currently
> triggered by any in-tree users.
> 
> Fix this by requiring that `Driver::PData` implement `Send` and `Sync`.
> Additionally, for rcpufreq_dt, remove the unused `CpumaskVar` and implement
> `Send` and `Sync` for `FreqTable`.
> 
> Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
> ---
> This issue was detected by FerroLens, an LLM-assisted analysis tool.
> 
> Changes since v1:
>  - Add `Send` and `Sync` bounds for `Driver::PData` instead of just `Send`.
>  - Implement `Sync` for `FreqTable`.
> 
> Link to v1: https://lore.kernel.org/all/10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu/
> 
>  drivers/cpufreq/rcpufreq_dt.rs |  2 --
>  rust/kernel/cpufreq.rs         | 10 +++++++---
>  rust/kernel/opp.rs             |  9 +++++++++
>  3 files changed, 16 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b7a1e7..0479f6d3ade7 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -45,7 +45,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
>  struct CPUFreqDTDevice {
>      opp_table: opp::Table,
>      freq_table: opp::FreqTable,
> -    _mask: CpumaskVar,
>      _token: Option<opp::ConfigToken>,
>      _clk: Clk,
>  }
> @@ -146,7 +145,6 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
>              CPUFreqDTDevice {
>                  opp_table,
>                  freq_table,
> -                _mask: mask,
>                  _token: token,
>                  _clk: clk,
>              },

Can this be done in a separate patch ?

-- 
viresh
