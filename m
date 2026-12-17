Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493225;
	b=0RrDrRWB0Kg5ERyQF/d9ZG1va7i/tM7eVag4lefF55CxsKefhILXfNqx6fL3bBw0nY2I
	 t5j3GxmpT1dg0STri7/Yyr/24DrHrDi9IRl/hQoCETrHyqfD7ayVKqOIMK272UKo45UV8
	 YlBPkhDg1vEggrU2fXt1Phz5zBY3cu4rhXhV8sX19VbOjQL1WYaiemM5y/I04LZiZXgl5
	 7RZg2PhLwFySg9GX+XvUZZT1ZxsNHrYNSvm9XfqCSVVBVXfOAOee6YqhI0hrA4/CZ83zX
	 hb9mGCKTq/QY7tu9tzf604vxVSQcRtv0F6Ue8p5cpwXUz1c/66/0cfc7Vic1nkkbViQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
	b=SFb+2GrF2V9ZKhGnybKviU+maetnLsbRIuCbRl1SFzNk1EAl8R4mU7TVuJI8kk3DTe4e
	 A1ElYnl4WA/+bU7U5a/B0/DmDit0z+Y+Zy9nrpMT8GL9FaIZrRG5kgnGPMEuD+X2+ufFd
	 ca8DAdqYDRxThY3KE8I4CMmEFxc6qHBM6pYP6BhruIMekVdGzRw5DZ0DSg28LebOrq12m
	 Ze1t8TKwKhjQUiMWuusDl3mPKI7bg462X3ntyagUES7IcNM7q3eS5t2zUC56gDPDxuzk8
	 xz9HZegOAOhJtJyR3YiR8TcTKruOKRokvWoUt11bSoBNEmyRMT3fhLh84IksjFYQQfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Pto2Fq;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A716A606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A716A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Pto2Fq
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso3289085ad.2
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493224; x=1798098024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=g3Pto2Fq00BmJjMTeNOM1nN6o8kY3FtNixvCP2fuafX9p3AnRrs3HdBJKoT1+L7qqS
         CZ7ILt37DqAwM/AbFk7O6pbBNSLxgEBnrFC18adSu1l+pD1ZbGI4auFvF2X2CYLQWOFm
         FtT/4YHkc+OdSPREmiyMGpDGBRV11irgsM2ZiM1MW26+1qpwX5sAJiSs0c/o7MPj1/aV
         PXlXfjCjUypIv4z8yQ/4f2rG/WapCcIsxI0TCBIqdLB4k5WynRI7HMeRdjbTZPZLN9Z7
         7O2u3rNOfkSiwMM6CtJgzcVVWelGl/j9pwLfufWOjY6InSROWtuUJVnwIbvPsKtHVFAX
         TR8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493224; x=1798098024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=NU0iRCw3qbhGBZs6p6kZWTz8I8/MwBnEzSIWWasM0DBCqiuUVtLCFqsahs0wIFfKFk
         cshV84xsN/mff0AK7I9UdtaVs5dDxIrUHM1khA6F+VjJDu1AIY/USt2awFpZnfJ40jiI
         NqkYkicAXct+KM4FdaANtc8Z//xAER/GTd9Y9OnoDi8lTiLgaCfk25+TlmuhXB89R4lh
         b6GDh5ACulLZ71prKyY01nCFkva+eaVl4xWGlhrngjpIL9Q4817N/s+2eEvpBtYw/i2w
         x0ONk+2pdwQpT96ANt15X1q21Oy6unMIzJsgwL1nHSQMDlMk9Jp8IhCdF0l+vuF+RT2T
         pJEw==
X-Forwarded-Encrypted: i=1; AL+hErHa60aBmwln7wMkNYcZFrCFvOHBC4sKAcDcwM1fDF3v/Y5DZ6ne5gYxoctaE+nA5FTFttjtd/b7r/cxe5qeOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/8WKNCE4r7SJWu0MA2nLbUewhHUb+eAruOecf+otUedJrxX4p
	RS31I1rNaQSrXU3Fe/7jMti6FKyzGi3ALy0Sf1UTkvPdZMvXlHb1ftWo
X-Gm-Gg: AZFdTZdfmRMO5Y8TfNNTFOOvmt8JBCFbkCzTXqWl85KuGN/kecN3/63ooWcQj3G4ZQq
	J11/Y0HF1q6HQe9oiezIMZ2OKurdIXlxsPvayli9zp4fo5jx3ywXwfCx+zQr2CQQrkJXDEMfDyA
	lCuhmyB8Cn5fNCzhFECWsXC7E1t3HBlILsnHfEtmAIpVwFd9qEuztMGJp1OR7i1l5rrNdDFV6Eq
	Y22ZBnNdP7ZDcw/egAEB1MbJgMSSc0GDzj00XTKEGR5FRzc10TYklqDPUn35XpcXS0lTITQcRJA
	lZ3SHNxXOgZFxsLCKS8AVpSKs6T2aXEDnBn2FtNyH/35A2h/CPyoC4vT4fUbiEW5ngDYIa5MwC+
	Y4PJAZQDsqvskT/UZ0+DpF2UEwcK1yInuyWEVQfKjnbi//x5ttZ6rtevkr8Zvp43GKMtnegPJIZ
	dIgtQv2Y9v5DegH8D3GC7Nze7yL8js+P8FBLTHUmfc9Vi77XSUDzu8xIQTl6ufwvVOnkWSCq6+b
	0qwCmHQV5fxNQHKYyh1NSpbZlovj/KBbfGURFaY6UBGxy8OIOUbft8Yqj/1Vm54jJl+IXIxmAFj
	MAmh9spAAEownPphczEDrxj7k6WOL2hDfdqe6JncGzW1FDCjKwnWQiQvyy1Rt2otnEgexZaheai
	Y49e1OyhRPIuMJQqbKYA6WdJ3HTsuFsUgQNjF310B75jVKIc=
X-Received: by 2002:a17:903:3248:b0:2f5:1b84:b241 with SMTP id d9443c01a7336-2f548ff24a2mr10167485ad.56.1797493223961;
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>
Cc: linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 15:39:45 +0800
Message-ID: <20261217-batch4-work-v1-2-aace55174d80@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
References: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecting
inverted polarity from the requested nanoseconds produces a 2000 ns
offset after rounding. The callback returns status zero even though the
offset grew. A duty shorter than one clock cycle can also produce an
offset equal to the period, which is an invalid waveform.

Select inverted polarity only when the rounded duty and offset cycles
reach the rounded period. Otherwise use an offset of zero so that the
reported offset remains within the requested value.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 1c05df338e43..3ea0c2e6e578 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -139,12 +139,18 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
-        let is_inversed = wf.duty_length_ns > 0
-            && wf.duty_offset_ns > 0
-            && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns);
+        // Select the hardware polarity from the rounded cycle counts, not from
+        // the requested nanoseconds: truncation during the conversion can make
+        // `duty_cycles + offset_cycles < period_cycles` even when
+        // `duty_length_ns + duty_offset_ns >= period_length_ns`. Choosing
+        // inverted polarity in that case would round the reported offset up
+        // above the requested value, violating the PWM rounding contract.
+        let is_inversed =
+            duty_cycles > 0 && offset_cycles > 0 && duty_cycles + offset_cycles >= period_cycles;
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;
         } else {

-- 
2.43.0

