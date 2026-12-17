Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499948;
	b=MHvY+4tju7aWYm/qAHVvt1vCAq666gzMgGDpLecExiFF5YYIbqse6b4fxa1tnRmPC1tj
	 NhFEXTjQ49ayXPYGqzPmyEdN7EIlCCicT1lyrnEfI7IHrhh2vbN9UaDc+IiaUSxTTgpMX
	 pYpkmbhwmK257aLzgJ42z9ab+efKRqrFUQaFRPcmCcg5uLYeAzUg9t6aLdWVttuCHaGMi
	 zTrs0bS+2Iv8GvaiB1BKcIKsqHWCHMo48jNToWhr/8oTvQ3D0Kf7c+BzRncCimIrRvg++
	 pvjGdB83QWjoshC+L4fcTA165fgHAzS1RIqhJl+rjKL/6EvNPhyrgYik1qAXRmkYt0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
	b=HlYYTIzG0rk7jykwVv1oNUvrU8tKXduiulpacwNbyVeQjYPe0p4VQU7y6n9DjhC+4eIb
	 UCmQpV2d6Ib8guHy94xxZXLiKia5KPrdhUCK5ku5eH0Yv66kJ4yKGROpAqaZ158R56yDG
	 6F5zwNs5uMrgCFfInWmp9QY51GA9yYTvvOFZNS6dmB+06bULTtiMCFk+lUzBHSBKlyGxt
	 H6OcXnGPsypes2YDyFHP4aKgv5ggD57jCEDiHQfclXshU3K5mLmeakCS1bZ1MYeNKSDbJ
	 rVYq+v5tC6Tv1QvApFzp+d4YIQOBIyk4SgRqz/wF1f43G/pP2ELPfyt6/9hUeiKRkWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsR+3nNM;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59499606A32F
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59499606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsR+3nNM
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05bc71e01so3250275ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 01:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499947; x=1798104747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=OsR+3nNMbEoaCyU/L3fqvwFBIGths0O3mOivtZRH/L014+MgF3TttYkswHh+HDRfhp
         LhJ7uKBPhccShdNpDubiYoXDoYCkpN1xrbmCMANfTQqGXQXW/eKuAIGWrBPjhEBD/Ons
         TcRdzuc0L2lOChkQFX2RFyvfs5BD6yMSoCGVd4NN0TeuPwd9suB/WZc5fAk9TK9S8n9A
         wlQESlbnuYcOWR41JPYTfB24IfGAcgfaC4gJxhkwJwHs5Olw+KgdB5NhTmWrp23risQE
         zjmF0xiHJdbHWTfBO6tVnX8lbZeBYLEpreV25mrtMD7bk/XwjbStXoSD56xpJ7O2gvzJ
         kltA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499947; x=1798104747;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=qBcllTNsH5/3JuaDqKg9u6TWYD57Wea4I/Zyb606JcwJaR+tEqZZk81f36YDBK/S+p
         dRxItYOOWZ9am+0AMXLds4+fDbWxSGHQ2ivjSn9RKnFY2qKWXG0iYoVcESB/6nD+sy0k
         oaKX48VXoXs1sHuZSmxD53V6dqaIX8Sjwj8Acu+PIkouPChsKK93wBq+aoj8Bv1+/z1y
         TI16iflSP37E3QZgWsxfudUXvh1WSRfDiqS04Ci5vnH3lszoSArIUfr0RbE+bUzqvMaC
         rFy9dLgsKmVPnO4zmolDqTBtQ/UdjOmxfobrsOfAJCAiVehRAnlY55l1KL3z6IQB5aV3
         wicA==
X-Forwarded-Encrypted: i=1; AL+hErHvCybyMOT+JNH9ihZvPpbZOX2CK5NCjn/IOwey1JjNyVmQKivppLaOKass5+T3o7C4k+ZV/qIATSOC5y/lXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8trzOivZoPdWHpp/IX8d+eMiwzCxmowL/8TkHEw8Uio9pVU9o
	1nyTSnZLcf4jE5KBqgor93KLjUrbg+IzVIMIX0otT0cCaP1xm8s2y8h2
X-Gm-Gg: AZFdTZfBUYypm1dq+mrGMrON98NUo/915b2eqbc0kcw25AULXtM6tiu1MSNkTqdfDtB
	RbLRcfl8mswzNmaY8e5ii6Fjmhza9gZzxqBgfMmi2xUe4t6NO3lcHwg8AgGB3/nBKxtfRysxBrG
	vBm+nTHvBDD3reM28Nr4E9qOPGIOl1MyEt4E8X76HjwT+hiuco6rDnhaSOXRQvWJRYSsR41CswN
	gf98zosOi+L1QyWg3P9NTVy/+2r8olmt4TbMcwjvQnL4B1xQfBhY1VVC5trVJYiEyesTQJXD7GR
	LEqBFUmt2GM5qzvEEJgv+3yupZT/cwzpeDROxUC+UOnDJzseRLonLVPd56xFKQY2zSfHxO77ooH
	iJE4WOXvREroysM3l9nEOzdqwLfDhLXbXz0cdAnSdHkvGDmdnsZxo+OBe8wCujP5bXN7Q7p9mSY
	R9BYYRuwo7F3ghi2gGmUupRLSVtwDn46WIim/lDHNaXudx6dbxjRzCeAklHXSRFcIz1WXETwXNO
	Dz1dON+1YbPr3cLbR+jLsUVI8HXKplQjfRtrzslTMR6im9cz8ckuCllB0oBNsmW+ePAeEl4BI35
	TMM28nkF0MTYIzKQHS1zVLqYbZrMUUyR5MujlRqVfY77MEYwWMFW1sZ0G5f/XlJjcvSUv/QnMBQ
	kVYMAgeOtcUFOPeblQ97ZS3QdFPQUIr9NOOwjWT8ojBCDAjQ=
X-Received: by 2002:a17:903:2350:b0:2f5:3d6:8756 with SMTP id d9443c01a7336-2f548ed8e96mr13018655ad.51.1797499946676;
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>,
	linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 17:31:38 +0800
Message-ID: <20261217-batch4-work-v2-2-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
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
inverted polarity from requested nanoseconds produces a 2000 ns offset
after rounding. The callback reports success even though the offset grew.

Select the initial polarity from rounded cycle counts and require the
rounded high time to be strictly below the period before selecting an
inverted nonconstant waveform. Saturated counts must not turn a full-duty
request into an inverted zero first-phase value. Already started channels
retain the polarity used by the rounding and write paths.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 020b4eb1a674..64af5b093bd0 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -148,6 +148,7 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
@@ -157,9 +158,10 @@ fn round_waveform_tohw(
         let is_inversed = if channel.started {
             channel.inverted
         } else {
-            wf.duty_length_ns > 0
-                && wf.duty_offset_ns > 0
-                && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns)
+            duty_cycles > 0
+                && duty_cycles < period_cycles
+                && offset_cycles > 0
+                && duty_cycles + offset_cycles >= period_cycles
         };
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;

-- 
2.43.0

