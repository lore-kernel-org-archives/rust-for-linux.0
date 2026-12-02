Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197068;
	b=VjlqKel/dpMi9W3RbMYGeAVxSBW4kMGgoOthY5jlrhP9iD61ezdeNcwwrK1c9MzqjGE6
	 /Dtn6Bj7fyEdFPnGAQ7wJODuIqjNsgQ4lyJQTvLVlYdvm1tFKtg6jJSqBzxpx9MQInO7c
	 6Up1pqGVw2+7ukhbtFhQ54rgSIzssrQE0DpWQ//2eesxPVRVWEyIQacmn8nCRbv8blD/0
	 +WQsMUyaezpf1KNRqKYqelUJlaN8IWEPOZVNsl/u8ieCOhCW8dZN1iNWTXJ2q+wqEmOVB
	 CWJ9x0s1cne3q3e5gOwjT3KMcAAcdDuEVzPyy0w6QLBNhiwVCP5BOqjCnEqibXI2ubw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
	b=1Yw3hg3MNtMWMwftYUZcgIPJMd3s3zv8edzpIavZZ1EH/LkRKXLjCtEE7Goy4gSpGSI8
	 +bTYAWdpyyj52s+A3fWyy6TjcRehAH99t3oDJvBjNpZssq27vJ8cULZGSkrcgHtO/G8rb
	 royhzFE0Cyn2gIT3c3fh7OhEH5ZJd6tBasZD84H/OUI5BWsgc2N9NSiLQ9dFelDUF8P0k
	 BOw4/YMr3DfQK2iaagr1Xc+CM4LLqghx8GxT88GkhXqQ61OM50IEm5hN2Kx5/+qH/aPiV
	 XmUAL0HKFTXrbOE8vnPQaxsvSgS838qXwCy3BLSSw5WzilvkrpdQbQlikaagDG9NdUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldB2JDiK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D90606A323
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D90606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldB2JDiK
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8058199f8f.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:37:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197066; cv=none;
        d=google.com; s=arc-20260327;
        b=Vsv3r6j1CwaZmhvA8aeEbdRpmKivJTT1oYuQHNj/MhliVrJfI0sAtIkdQbR+HCGWTM
         e9IUqhtoOjm0W1IVg2ka9pp0mK7HD9ubMMaO9YZm3t43MAAEe/3QyrrAkITf8rQF6Mp8
         vL+rVlgpfJxa3ZG8maQPcFfI0B9frMRfymgeu98oDBoiz7NqXovNS78nSBivd/2p4Q5Z
         PeS9BiyReVa/4cY6GRBtXk2U7HJKGJ/BB+Do15LES3zVwgS4ZFWD3wxwBhdqsaoixj8l
         h6Vy1dTNP03XyaQ1eGRHMDwXyeom/nAQzNiAONn6KtMVvngWKw8mNwwTeEYR3iuq5ofb
         qxmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
        fh=aWF/9dPSU9A49b0OS/dML7r4oN7nmPpj1pw8jBJTjtA=;
        b=G9IsaP8PB2zR99ekqFwE4dTkLwWuWX8i2ub/KkPFvCVYED+bQmABFo/7W0i2wM6OLH
         hEBcNkpTc8vzf7JbriY6uEGJ2g1O72vKP8Oqm+Ma9UkAiT1By1lsmBNN668E7EpUWuSy
         m5er+99rDPgxuiiEzi5tcQqv3TqJzHprYLNTfZZTa91TXlfJpSssi+bL06rcSVgk5VK0
         9ydbdvv83hNmm++Am0sBYv3x1PtPDSjarsi8hHXiotdHQee1vbjWdvj8Bxy5wRy9wfKw
         a9+dIHm3E+XGXfD+LEoQpAnMG3ADDLbtr7VfeB9I4BLjdpL+9YTfGi/Wnh64nw9td+YS
         C1ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197066; x=1796801866; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
        b=ldB2JDiKvUkboVwtoTqA2pX9ow+cp2PoQm2sltlg8krfp2R7I6ksmTRFXcVRC8wJca
         y9+ICvNOy8BJNmizteJwaYsFmPC4MVBTut641SiZaZpfSATf5zzD2ejY4yX47r1Blskz
         bB2fAEwTKFo0IRNsenXwgswbvmv35eF6Fm6PRo9O9fyzspJAnLAlNyJmObRsFWCiJQDF
         ZP02AVgEB6HoIBQJWXM7J2mCD4cLtOcT/nCCsyg/Sb7IDuYGTPVx/wXmtESetBqwoQsM
         orC63fF5DqJBO4pq6w7ImIYmDL6ZKB48HIOvgokCWPfX8KnGLstMj9MRV4PAkT6hLrGB
         zeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197066; x=1796801866;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
        b=je54SIQ6Oy9XYYeErNCuIoR6mWVuZArJMjSCNCtuaTeEmzgLFNh9hD0im4IzDBoi9S
         OLcxq4cZdmF+fHUP/xwGOmQRsZm1nEyOA8N2yFogwLkKOrzVaqwEpiUz5/D8UMNW+WTn
         xJczbisxrJSFHpC19mkKghelReYirmo1XtbXi5/QeyImy2gfmggxtKjYWA2by0vv7o/1
         WHARpVVOJsGZZEresf0wG+RTaoCs9aWcSC1nYCTxHbJq9xFtG2K4MIeSxVPgqvIUCUPv
         p6ftyQjVJ3XFDAkVHBqJW2/s/rDBJiA3jLLPhhqGj2u1ODZd025giGXKDP/W7tLo6itp
         uV6A==
X-Forwarded-Encrypted: i=1; AL+hErGZNkmnp7M2SWutZEzQOU9OiPX2jNcv/6AqNVBPU5jhNNktpPbWmFMXvG2pcuYDeo3pV19o8kExVuuLs8p6dg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+XjuQHZrds77ZUmyA26YBeYN+TO5vwXYyLs4BNo+5BN0VasHa
	0IVVvk659g+w4TS+QpIhgdvm6eRVbmRvOr7Tt6MAWJQzX+vSc/s1YGpsp6RsgsJ/liPoetFKq0O
	98FA3A9TxNNGVKlZoY4Qs/dFPagNSuQk=
X-Gm-Gg: AZFdTZfM0ETtY7PCwzmPOJCWmdrHnhH6+1C6FNRtxF1rQ/uLFqcUqCis0nfKmsItoxq
	XmU/XJEaE/m9A0umjPR6AuCKPkpt0NpxgcxJUZ2/JmfzOgg2o/Ch5NZGfvmhO37TKVFcxDlRcao
	pvUyd/2D0KCatj+AVaX7MPWRkxHFCQ8yyQ3X/3kxBt6/4blfnPG4Cgz0IMyAKtmE6t4mPbWwb9N
	LZo2yPma7qJMT0MnKmM3gbqgxcrTI0VUvAxEfjzOtVIrsUnREhLSTQoT9W/GtqmxgT7SgZdAoi/
	mfQOESIpNLe0pq0PwB9MHEfyKkaZ6/9q0yRMk8yTMbONC27IGoz5UfTji7f3YqOaG6R3CErQBkY
	yMFZDNKUksGERqc/iYb45nHb1hYMH3H8/jqwWlNUimL71UohNAlU0vdKJJ++tmjMsXDx0O66m
X-Received: by 2002:a05:6000:298e:20b0:488:7496:15b5 with SMTP id
 ffacd0b85a97d-4abb4c7ab74mr54689278f8f.47.1796197066022; Tue, 01 Dec 2026
 23:37:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:37:45 -0500
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Poil Zero <poilandgginchi@gmail.com>
In-Reply-To: <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
References: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
 <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 02:37:45 -0500
X-Gm-Features: Aa3M54ptmhH1qgBb_C4rE-z1tMn5qoHhAFp-y9O3iCEAWTdSEOplKlOMVHSj-_Q
Message-ID: <CAGdLfDcVrW8_ynwBf-pGby5c8q-UHgV-vU7bCOtyWiqdjx3+EA@mail.gmail.com>
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: implement software boost support
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Zhongqiu,

> Did you use git send-email or b4 send to send this patch?

Thanks for catching the wrapped FLAGS line. I sent v1 directly through
the Gmail API. For v2 I used git send-email to prepare the message and
the Gmail API to deliver it. The code is unchanged.

I sent v2 to myself first and ran git am on the raw email from my inbox
in a test tree with the original patch context. It applied cleanly, and
the FLAGS line was intact. I've sent v2 to the list and copied you.

v2 Message-ID:
<CAGdLfDfUTJSAgto=vyRONaF-pUxa_axi5ymo5SL8yxSSTiRRfw@mail.gmail.com>

Thanks,
Poil Zero

On Wed, 02 Dec 2026 14:10:32 +0800, Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:
> On 12/2/2026 11:51 AM, Poil Zero wrote:
> > rcpufreq_dt advertises boost support but its set_boost() callback returns
> > success without updating the policy limits. As a result, enabling boost
> > can leave boost frequencies outside the policy's usable range.
> >
> > Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
> > updates the frequency limits and QoS request. Start with driver-level
> > boost disabled, as cpufreq-dt does.
>
>
> The checkpatch.pl reports the following error:
>
> ERROR: patch seems to be corrupt (line wrapped?)
> #30: FILE: drivers/cpufreq/rcpufreq_dt.rs:62:
> cpufreq::flags::IS_COOLING_DEV;
>
> total: 1 errors, 0 warnings, 54 lines checked
>
> Did you use git send-email or b4 send to send this patch?
>
>
> >
> > Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
> > ---
> >   drivers/cpufreq/rcpufreq_dt.rs |  8 +++++---
> >   rust/kernel/cpufreq.rs         | 15 ++++++++++++++-
> >   2 files changed, 19 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> > index 2b1f18b..e0e1814 100644
> > --- a/drivers/cpufreq/rcpufreq_dt.rs
> > +++ b/drivers/cpufreq/rcpufreq_dt.rs
> > @@ -60,7 +60,9 @@ impl opp::ConfigOps for CPUFreqDTDriver {}
> >   impl cpufreq::Driver for CPUFreqDTDriver {
> >       const NAME: &'static CStr = c"cpufreq-dt";
> >       const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK |
> > cpufreq::flags::IS_COOLING_DEV;
> > -    const BOOST_ENABLED: bool = true;
> > +    // Keep the initial driver level boost state disabled and let the
> > userspace enable it if
> > +    // required, like the C driver does.
> > +    const BOOST_ENABLED: bool = false;
> >
> >       type PData = Arc<CPUFreqDTDevice>;
> >
> > @@ -190,8 +192,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
> >           policy.generic_get()
> >       }
> >
> > -    fn set_boost(_policy: &mut cpufreq::Policy, _state: i32) -> Result {
> > -        Ok(())
> > +    fn set_boost(policy: &mut cpufreq::Policy, state: i32) -> Result {
> > +        policy.set_boost_sw(state)
> >       }
> >
> >       fn register_em(policy: &mut cpufreq::Policy) {
> > diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
> > index f316711..ad01387 100644
> > --- a/rust/kernel/cpufreq.rs
> > +++ b/rust/kernel/cpufreq.rs
> > @@ -544,6 +544,16 @@ impl Policy {
> >           Ok(unsafe { bindings::cpufreq_generic_get(u32::from(self.cpu())) })
> >       }
> >
> > +    /// Provides a wrapper to the generic software boost routine.
> > +    ///
> > +    /// This recomputes the policy's `cpuinfo` limits from its
> > frequency table, taking the
> > +    /// current driver and per-policy boost state into account.
> > +    #[inline]
> > +    pub fn set_boost_sw(&mut self, state: i32) -> Result {
> > +        // SAFETY: By the type invariant, the pointer stored in
> > `self` is valid.
> > +        to_result(unsafe {
> > bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
> > +    }
> > +
> >       /// Provides a wrapper to the register with energy model using
> > the OPP core.
> >       #[cfg(CONFIG_PM_OPP)]
> >       #[inline]
> > @@ -741,7 +751,10 @@ pub trait Driver {
> >       /// Driver's flags.
> >       const FLAGS: u16;
> >
> > -    /// Boost support.
> > +    /// Initial state of the driver level boost support.
> > +    ///
> > +    /// This maps to `cpufreq_driver.boost_enabled`. Boost support
> > itself is advertised to the
> > +    /// core by implementing [`Driver::set_boost`].
> >       const BOOST_ENABLED: bool;
> >
> >       /// Policy specific data.
>
>
> --
> Thx and BRs,
> Zhongqiu Han
