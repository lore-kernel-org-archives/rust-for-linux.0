Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197120;
	b=FiQwdI+Bq5oLKtXimhIGkK6DGrTIeucE/uF3Gdv1O0/NW0K/Z+M6kMG+MgPhkwu0Al01
	 zhPs61F2WlGl6xjINXqTp2zWwHDhjnkfeuy3lJxr3W8lRyQA+st9j7SqZfZv3GkEtRrzt
	 STP55vR0o/Asb1CazzAmZQBbPWB0/GIopaoAng5vJwQKAAXpXctU4t6RekYuN9PsLpWWu
	 bhYjEJoNiINafPcSd2PyQpZ0VMUKfdaok3RLp/Yuj7FhZIMF32zj0oM5UdRdrxYsa5vCK
	 yePrcRqwoETLLDspnbxZApka0Y6p4HZTTv7JoBQhhrvDMduEQs+e2xIbf9IA+oO2wzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
	b=MqbQYMIVGBzf4klRDm+EN2UyMPoflUwCY6BxeAfJw97BoW7JRYoVVfDiAgUfBgPKPNOv
	 18Si0zjzXh0b/r3ddqLn88lnv8X8INmA5Cg7Kpw4OEbl1lqyPqfXsnkSfyf3V5g07W/8o
	 R061KKsrCR8a1HtuWvufkNQ+ls3L4cRPij3gO+ToVI9Ra2JkwoX3E6kOMpw8gJexgqvCI
	 YXl/vf4Q7EIxN7cbOgQGmAX3XPPV5rm6W5xJiAULL37lBVYajXFqVLf0WsD4aImPw3tKh
	 Tv8902ZUb4AqFUWjHSgGuDXYePIu1K7XigFMpR8VUI68vb0RqJW/0xuqbgeALfRn00w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQWS1SRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715B5606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQWS1SRa
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so159874705e9.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:38:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197119; cv=none;
        d=google.com; s=arc-20260327;
        b=qyKdsvvIDY3HaDtzKfruM6i899N3UpA6A2qxbdWl9A6dfUFS7ZCxz1GA3acVqTe3Lm
         gosn1k4L4vsfHh48u1ThX/RDQ/1OpZy0RXYUvO5Los40Ta65GKuYeWympITYdHRKWfHy
         uDcKeR3jHy4kHkXbz0ABpEk/AidyEtiWWSxVY+fIE7JVDFL14/haHfD9uzK0QeZbwrFT
         sTUWHMBHhyDObrj96f2RSHUEMeIksr7vVHRDQysh3qAXqXOqNkdRl0vKRCSlmaTl//4N
         abf0P6CSDpx8AF1eonXtOirR5LVTEkxjqeGOnnHhyi2RHsgk5OcsII1JWFOTmC6GwiwW
         h93A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
        fh=rtce/KXyN92sn2mKbpCdCEjs5RjDz9nhzek7b3gOc4o=;
        b=E4OOsTqd4L6XLbgZu/2+/uu/40+lhaQ8UAzb0OY5ZpJhTFwYY/x532PhS+vKsCCkws
         GzGWUEaRBiveZrZbfDdeVDJt368HESXedJS+CL5+iStMrlVWGR3cuTKV+Tmsvp+QMa6x
         hx8U/9TALa2spVtBoK9TQrK89CGlyXgfDQL4w7QVuSYxm7gaQ/QSVUj1r4SZOBphbteY
         oQCrJM93Uj3TfXHULOf2gmbd53VNGd71FyRDqynO4Yb7oMsw9K+Z2OphRP+iFGNZEqO0
         jTWt4MjA04Puhas9ojCTgnL2sRH0E7wxYQobZidm+g+lROexYGFaf5vgTbe3L5wVMYw9
         N1JA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197119; x=1796801919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
        b=uQWS1SRatjpI2Ei4oD3sVxRtHtxREDrYzAZBhdkU2Bha2iTTl+4G8KX8BSlhU8CvT/
         KRk7EPSScoruUKmLIN38r//CvuEAkEHh97MKqqpKzL5foXKoSzx1p8jKKYJqFwY5elc7
         8ecAOXHlyrnPJBzheoCAXuxHETluVFl3+5+KrmgtzaLzojqQAN3FAVOFsU4KRsg7RbEr
         MmzpMNbc2iywuPmQE749l7KhFgz5o7cdm6GhaPV8CWlScNjFlwHwhRa3JLBN8ilnIY2W
         hgATaoKf4q4xiZfRHFJ/8iLzkxxUdDx/eHoHzyhiBHMdL9uxY/1D4FV3RxiBURUXYnH3
         ZT3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197119; x=1796801919;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
        b=CWU6QzTuQ4OCo2cm7YFNbwbFbNJzm95aXiIS+H9Up9cLMjaoF1CsvBLvGPY5OUoPXH
         kRreB0opQxoP/SAnwVEraUgBaTW6TsVF5+neVnoVSh8g0nrE/mWa/EMLKoWRys/lO4Ze
         JPa+jtD6T/N3SGQU7Lyez+0w5VzkS31woJf0qgramKXOMgkSxEiiQmuMqn+mNNSSrklL
         hjV4crIFU7OCrZqOm8cdpyR6ssF5n0TpOSiQVnL+UIXKjRDKp7TiMwpMXt6mHbaCYT5w
         T3Bu97o8g/9JHxpvGlZPdr2nYq5ESFv1UTIfW6BAnBsbgGKEdkKq5CD5W5gLjDygHI2A
         8NxA==
X-Forwarded-Encrypted: i=1; AL+hErFmbWbUbL7jj83rUVpT6d15tsA0JmgWPJ1TL2FxMY2XfEce0yt+z+/9ZrKv/ni/I7VlZgqaIQkW42JZW1aUtg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ah/Yzxqy1VpHkaHn/ibrXGjn+omuJd/+Lolpz2RE9exnVAPJP
	7yNjyWq2/HZK9vpQbmyL0FlWev62puGXimflHHXIh55RVYEP1p2mC+/+ePPMVRJ1ybNZG4mZ+VE
	9Ut3fpOFDw2qCZqTT9rcg34VbIn6cUZW1XZ//XkQ=
X-Gm-Gg: AZFdTZeJjQoYvaeormmUVltjgimVBJbKJ6Nr/fUJgJnDsQ1NKCApjMl125FT/8mZJs8
	tRXB9oEH+Ps+FTnVLREtKOnmZzpt3hCsEysZS9foHu9HfIyJmJFTGTXELoEsMu6DkDrf2C/3Zet
	/eDFj2fp2iCStNoblWLeyZeglCn72CyME9B/LGH8NJXpjPeYa/kOegLYvgGU97djZXNkTBqohgv
	fi7bcTIrnqwkwCVZ10SgJfJKH2UfIVkV4VZEIw82f0b6eqMmxvQo8ZPpFiXcQwggsY4AxLxTGN1
	Pc6hucWk1JvARJVDnYGMSjHL28opXsUyD4C7L6Du2sBjS5MLtr7ji/IydXRJIM+XdVS/7zTPcEq
	utbDnjNT45cvZ7EEWFnwxZf9jBOgEOF5CwQTiLowEx72J1ebiZllMTBDUrOD1f6x+NH8A3dM+
X-Received: by 2002:a05:600c:4e0b:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bb887fb66cmr843317115e9.5.1796197118708; Tue, 01 Dec 2026
 23:38:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:38:35 -0500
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
Date: Wed, 2 Dec 2026 02:38:35 -0500
X-Gm-Features: Aa3M54qmHWk4Oayg34-ghHLIE8frSoLuHn946TQc8zC_wiUlKRu_zLsz62fkSmA
Message-ID: <CAGdLfDcn8zV1yPWmTFHAYjF1Uce+SKsNeXdfCbELEaHhNhDX0w@mail.gmail.com>
Subject: [PATCH v2] cpufreq: rcpufreq_dt: implement software boost support
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

rcpufreq_dt advertises boost support but its set_boost() callback returns
success without updating the policy limits. As a result, enabling boost
can leave boost frequencies outside the policy's usable range.

Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
updates the frequency limits and QoS request. Start with driver-level
boost disabled, as cpufreq-dt does.

Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v2:
- Resend to fix line wrapping in v1. No code changes.

 drivers/cpufreq/rcpufreq_dt.rs |  8 +++++---
 rust/kernel/cpufreq.rs         | 15 ++++++++++++++-
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b..e0e1814 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -60,7 +60,9 @@ impl opp::ConfigOps for CPUFreqDTDriver {}
 impl cpufreq::Driver for CPUFreqDTDriver {
     const NAME: &'static CStr = c"cpufreq-dt";
     const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK |
cpufreq::flags::IS_COOLING_DEV;
-    const BOOST_ENABLED: bool = true;
+    // Keep the initial driver level boost state disabled and let the
userspace enable it if
+    // required, like the C driver does.
+    const BOOST_ENABLED: bool = false;

     type PData = Arc<CPUFreqDTDevice>;

@@ -190,8 +192,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
         policy.generic_get()
     }

-    fn set_boost(_policy: &mut cpufreq::Policy, _state: i32) -> Result {
-        Ok(())
+    fn set_boost(policy: &mut cpufreq::Policy, state: i32) -> Result {
+        policy.set_boost_sw(state)
     }

     fn register_em(policy: &mut cpufreq::Policy) {
diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
index f316711..ad01387 100644
--- a/rust/kernel/cpufreq.rs
+++ b/rust/kernel/cpufreq.rs
@@ -544,6 +544,16 @@ impl Policy {
         Ok(unsafe { bindings::cpufreq_generic_get(u32::from(self.cpu())) })
     }

+    /// Provides a wrapper to the generic software boost routine.
+    ///
+    /// This recomputes the policy's `cpuinfo` limits from its
frequency table, taking the
+    /// current driver and per-policy boost state into account.
+    #[inline]
+    pub fn set_boost_sw(&mut self, state: i32) -> Result {
+        // SAFETY: By the type invariant, the pointer stored in
`self` is valid.
+        to_result(unsafe {
bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
+    }
+
     /// Provides a wrapper to the register with energy model using
the OPP core.
     #[cfg(CONFIG_PM_OPP)]
     #[inline]
@@ -741,7 +751,10 @@ pub trait Driver {
     /// Driver's flags.
     const FLAGS: u16;

-    /// Boost support.
+    /// Initial state of the driver level boost support.
+    ///
+    /// This maps to `cpufreq_driver.boost_enabled`. Boost support
itself is advertised to the
+    /// core by implementing [`Driver::set_boost`].
     const BOOST_ENABLED: bool;

     /// Policy specific data.
-- 
2.43.0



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
