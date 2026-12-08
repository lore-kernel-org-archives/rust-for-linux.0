Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714830;
	b=NWdI9erG6QGfS+P/KpNuYLWg2fQxvoRhv2n0TIpqYf9Tk1A89pjfF0D6rB54UP8o6Z5f
	 1aKIfTmsHxKU4BkQcKdgfvwDxbc86TUhUixWrnXmdEiG2UT48gWbD3YhgRvqcvRSnzA8x
	 mVp2A+w9vm6cfaSD3xxuPFQ4dnejIWzfiCHax5bjY1E/o7OpEbovujpvPQsAo8VU34LEK
	 VSNJpXc8h9mlIgPW75dwBsN7GSVRHsv9buVALrOzbeNWjXYwkeWouC2UI9UnH9G3e7hQY
	 6RM0DoICuvZdyIQhIcpSi8+S3wmaUw7UYBq2Q+nYWM6/cnyzqddFIlo8phjB5RkTE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=003kO2wYBM55vYCUN/ifqJrn4nPtXq9aklqw0/Ps9ak=;
	b=uLXtUeRG638NxbizkUlbKQwbcO0m2+nVyh7GhSqGTTDpcNCp5oAWRagFlnIxBI7DOJxD
	 rw/JqQvcN2LAqKwuDfzs6DO1wTEMKduzF5VRknpQ0yWFZsgvgyOr+ujn71DjvUp5hqP77
	 zzAmuyDcROsRKTgLDm+wlDiK7HKBEMzWUb7YQDiKBXKE4qtPcEaa2MJnP7LyJBS3zJM/Y
	 Dtj5fsv/y6o/Qr7yjGVZWKOJrk7lABlkFwXeCJuccnL8Ef7UBBahkcGS1kkbHHMCo5H5r
	 20+xkSF9XfoR8EgjHDiJnA3TveZOtWu1kdscuTxf+Ia7NnTKQV4jSmamb7m1rPnOaEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7SBEDtP;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B61C606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 07:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B61C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7SBEDtP
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2569502a91.3
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 23:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714830; x=1797319630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=003kO2wYBM55vYCUN/ifqJrn4nPtXq9aklqw0/Ps9ak=;
        b=T7SBEDtPsacshQ4vSG03srItcACfJAGe7JIs7PCyg000sDQf2EhtDNbSPe/X5yj2Dp
         2py5anRQM8BtOxija3gRCmC8+NgHc4cUNWqIHQZMKOSL7zFYHwx8kHvRwxVzZ4YtN+mc
         Eh5FPclcvXpvEaWEiJugFAB1HFj6uU7AGVmYMsZOq7m+KX6qHQt1yrs7iDsIJK6QGhtg
         lUR/UAk6LVKCaggVKr1Nm6oiq1ed2bXY2QfzORiHBR3+4HBuuh/L+7y6tjeFSM/7DX4i
         lphS/bUzial849Y9701hyfJnGUqges9uaUXlyFX0gz7cdtzAQBDRcbHKVJw7/u5QUi0w
         KV3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714830; x=1797319630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=003kO2wYBM55vYCUN/ifqJrn4nPtXq9aklqw0/Ps9ak=;
        b=qBmKYN2PvGtvl1+zIhePks5yRUMcgXkNVuENmHUnsljcOtElKUo56gb6zMRS4ovdo/
         DDRQqMuY22VJjbeJWUnVe7zA6Imkio9sLT0BBMZsHPefncP44aAxXO8in7c7P0hXGR1j
         BfS9rLFLc6rhZWGralpjojDAG71YjFS1EsfH2A8+SJiBh6N+vYfpTSlM99NacLBTY9cN
         qjfW2vj7lrN82C8PiIiCbdRdE6GSGUV3h42KOmWZ3mfRk+RaTEIpre+vNuCRy0ntIXqd
         +gQZ8K3JvJWdsuHLnAtOFDNY0PyaMsvVH8/FgdRNF5DlxuS0gXcnMK/ZEEbiyuaUfiZC
         iumQ==
X-Forwarded-Encrypted: i=1; AL+hErGVJ5+7rfZ4MwECaaf98A0aRVAkQbpYggi2Iwo+cwlydn+eCNatVthtC/1cODh92Pzpzb/Ih0A0Wp8T7vItwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBSb3Si1RJ1+SUuWfo+1saCJGF87paNo/z0gYyHhj73un/B/h3
	Z+6zdUpTwqftnPqSRODWbNSKZBoI/gk7yLC6ORjMw7LChO+X4/cTiaI9
X-Gm-Gg: AZFdTZdeA+JzjFZxJlopl8rfd3CNNm99DBcX/6m3GFgvrmtkJPy0v/Sosixwb63am/B
	FmChIB15BgXriVE3CmWIRy9B+ztBCJzCPDt3HfwFXL0j0TUrhOsu3bKDX2svxNZ13RL3AK0jUub
	AHIKQz8O+XVb8TiUMUuYobZG3bRuqnrD83Iw5vEAO97FV+5LyWooMX5oKquhdDKUxZ2CpKMaN8m
	me+I2hCVrZZMfWWSxLpcxrsPh+UWz1kVszWGjIHLAwaaGnGa81GjkXxDUnwovLEpozz+joBXOZS
	8il50h6VqEqPaiQj/k25a6eeD6cwoajsaTZ1PAOg0maqbi1Sis2ddN8d79IOql/LYVYCUZABPT/
	i2uG78aPflTRCV2jfomKqPFnR4Ghe74izwj+tFyL2qLsUNEMOGxIWA9Vh9pLD0kMkZi89vtu9/w
	dYf5h2FX9HXZeBi6Io6/Po+Hs0K39+mVAoHRbdmRj8CeF76sBOEUGDrgbffCq7YHlUj/ghIoq2m
	L9kaASB9/K9qHMVCRMkC31DbuR3H2tgWk4w1vMRfCfmoV5TUxxa62TB6ojPHEjE8DINFcagGkxJ
	ISsr1ytREKneYtFf7KCUTkOWwienQigq2TzBXw==
X-Received: by 2002:a17:90b:248e:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b7dc53da9dmr5089275a91.30.1796714829514;
        Mon, 07 Dec 2026 23:27:09 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54115sm2824135a91.14.2026.12.07.23.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:27:09 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Shuoqi Yu <yusq77@gmail.com>
Subject: [PATCH v2] rust: pwm: remove unsound Device::chip helper
Date: Tue,  8 Dec 2026 15:26:42 +0800
Message-ID: <20261208072642.7500-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203104241.101453-1-yusq77@gmail.com>
References: <20261203104241.101453-1-yusq77@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Device::chip::<T>() is a safe API that forges &Chip<T> for an
arbitrary PwmOps type, after which Chip::drvdata() reinterprets the
chip private allocation as &T. Callers can therefore type-confuse
drvdata from safe Rust; with a larger forged T this is a slab
out-of-bounds read under KASAN.

PwmOps callbacks already receive a correctly typed &Chip<Self>, and
there are no in-tree callers of Device::chip. Remove the helper.

Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
Closes: https://github.com/Rust-for-Linux/linux/issues/1274
Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>
Signed-off-by: Shuoqi Yu <yusq77@gmail.com>
---
Changes in v2:
- Drop Cc: stable (Michal: no in-tree users of the removed helper).
- Collect Reviewed-by from Michal Wilczynski.
- Use real name Shuoqi Yu in From / Signed-off-by (Franklin-Qi was a
  GitHub nickname; confirming Miguel's DCO identity question on v1).

v1: https://lore.kernel.org/rust-for-linux/20261203104241.101453-1-yusq77@gmail.com/

 rust/kernel/pwm.rs | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..4cb5a15d0d8e 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -101,14 +101,6 @@ pub fn hwpwm(&self) -> u32 {
         unsafe { (*self.as_raw()).hwpwm }
     }
 
-    /// Gets a reference to the parent `Chip` that this device belongs to.
-    pub fn chip<T: PwmOps>(&self) -> &Chip<T> {
-        // SAFETY: `self.as_raw()` provides a valid pointer. (*self.as_raw()).chip
-        // is assumed to be a valid pointer to `pwm_chip` managed by the kernel.
-        // Chip::from_raw's safety conditions must be met.
-        unsafe { Chip::<T>::from_raw((*self.as_raw()).chip) }
-    }
-
     /// Gets the label for this PWM device, if any.
     pub fn label(&self) -> Option<&CStr> {
         // SAFETY: self.as_raw() provides a valid pointer.
-- 
2.55.0
