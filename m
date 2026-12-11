Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975174;
	b=aqd4DH6f17VLkSgak7SnU/W/U2WQmsypHEmcFKhVfrx4jnGXCulqRMYEo8x97EFyllGQ
	 ZRfHWHc1X7YE6ol+KocqZ7A7vN4YyCFTVfwtDaurxwX0l4rK8dVbmkdtNSlT8//Lzg9fT
	 JXCGehwnzzPESrmToQhnWKq1uj8/LrO9LLs4Zvzpb2oWc6c2VNLiwIPCLiAtLJix8fQSr
	 Mbxbymo5LKEUuuEIWaW7hxv+abwwHacrpF+Wk+WoJ67e2yz2hlMNT9sNdSM46wteorswZ
	 0U/Auba0+WCww2J2m9/t32IrFcjEXAiCe4IZbrlfj1gblqHLzPbXbapyxHWu5WQ+w0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t1H5AW0GyMXVDajymd0EccivNnYnu/kZ6hhFV/hitck=;
	b=Tfm8pVA3BVNZsdjAq3YW+L53MlXOky7AzT3ZTBlJPPD8PxCC6ume3GfSbJAPKqHpC26d
	 3CtaqFJ52A45yZZsJY3iL33/spSJUSZzn6U4jB4YmleMquvSAtuLS5qVfvE4WDQIuzvWZ
	 PlrZkgJqAUFlwk00UC2LgHtVAeC532oTPEu9ZChdklYHqFiCAzi1ik3rYfvxfjYuqDIss
	 7XCMaZy/bb/6KNn7xzj296B3yCo27N+fxbdNrkFANlnLSocL8kovvtcPhzu9Tso6VfZv2
	 +jcLgZOZuK4XrKBMJl1YmEl5nQG+wtvdt9HCuZf7rzpQZNCbsaNImgWCYT0IwO82nyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLGpBvsK;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD296606A682
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 07:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD296606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLGpBvsK
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so443625e87.2
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 23:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975172; x=1797579972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t1H5AW0GyMXVDajymd0EccivNnYnu/kZ6hhFV/hitck=;
        b=DLGpBvsKojp16JXwqTE0k/3L9ZoNRxt6yFrBe686mFmdLQwQSrz+fuMIKgEwsvNGKm
         LVoTHvNJcHecho4o5L6Tib3rx9qLk3hAN/T2CL9h6N67vMdovAgM21C/QKCvh3KNKNrX
         FNu6XzUL3mFFK3+86swkTycVhArULEiw7JwF00hAopf6S0TItmq1679IT6sPcldObcmM
         3Gk1Ek6wJJmwjFww2D5T3tCxWd5epix2zye0MIED0LuCwyRfqmhZNRGdPGXTeeQrWLli
         0MntDOMCFGLDFkiZ/UPYgLCR3KMmK3LiE5hy04tKQo/DQA0KTHkfqYDDKrVmoCi44xd+
         8qOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975172; x=1797579972;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t1H5AW0GyMXVDajymd0EccivNnYnu/kZ6hhFV/hitck=;
        b=MaNbsmqds8i0JnhOXbVDDJvHWMGXfuk8TS7DQBwU8AVBCVbIfJJQ+i/R9VwDcPGxgx
         Vv4TRUdqKOsD3s7ZWXLBAvHUtdxo3lckKJ/YJ69xjrnlHxqmk4+tdj4tHtNBGjox6yeT
         SmEKyPZ/1wBqZyrzvd7OIOD9TLwEca8LbWAvo8zv3VVoi/mnZUfVKDp3VUIEvRmGBlqG
         ChzPtDkcPtEOklmfoG9VHueRsrU5SlowBPVuv4pOkcoupyf1YHxvV48xOjjZGMId0su0
         vsX3TpPBFqzrk3d2VnY8dmmG14YOEjLWPpW9c1L9TDQdPHEF0mbT8UtSUodFov7haY7P
         Hu9w==
X-Forwarded-Encrypted: i=1; AL+hErFUsL86H5slBDPXRSBjj2TC71Gr3NHWKaDVpP9VXzz+vAO4kBaQu+OX+GZYsCvafZeCqL8Tr3lmTtgDhAM6mQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHs8su/rPhpSe5Ex6450UzwP8Kn+RrWGtTUPOajrBm1f9WUOCb
	ANErHL2g4pTylV6mJmhbx7Kl1IcEx1WAODh2P3BjFtowWPVb8sNmxbjK
X-Gm-Gg: AZFdTZeogE9zMwl5eJ3iAQ4uinWjkpGVE+HMgMYpXqo7IODNLg6G6FHUPDo30BtFQRK
	eOjFD736CptFv2JBNNwfSpJBeYnKbGdrAE5fI4F363fpTjULRDJfzRDpHsF3JenNCjLfOS4Ufk1
	DpJOTRoHrNhWjJaL2SGwozV7tFxr2HlX9eu1DB42N5Zw0a7CFKyfC0lK+kFyGu3Wgr2doB65keg
	gHkPfp0EnXqzLE80JguCzO8y2xpg/Iyp1ACfSLHMvfG1VEoaGjKfJSXUgxEf4YnhE9bQKNahSB6
	dhy4Ei5YVT3UNEu0b/5gkGF7I0vHEySp/ab5WUcFLJXzL7xiWbj2Og3wSw6ZtQTL84WcGaaHXeF
	g7O+YGLmuHlhUcW7r0jqrDezSLhCLAV95ztW2ong4bsnT4v+syJSe6td2UoeCmoMLfec6VuFxJ/
	ztNHVA2FTlAamrozpGZDur7ku00mLfPR+m9rtSNrcAjHN6P1NOG5ktatgi2jS6dmkVEzLGMr6fI
	HOuesbOucw3X0ydYuWBScEaZ7IABihYR6fwsRuSSkF7450KyXLzVCm+3uPcN/U2LH2kOGOYX9pS
	NPoPzI2zPOK63mBi7oTFM6EzEy9qeZXDjaud
X-Received: by 2002:a05:6512:3e14:b0:5c3:a00e:fa01 with SMTP id 2adb3069b0e04-5c5055237b5mr334333e87.26.1796975171576;
        Thu, 10 Dec 2026 23:46:11 -0800 (PST)
Received: from archlinux ([194.28.181.64])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5047549cesm399020e87.5.2026.12.10.23.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:46:10 -0800 (PST)
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: "Liam R . Howlett" <liam@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	=?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	FUJITA Tomonori <tomo@flapping.org>,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Subject: [PATCH v4] rust: mm: warn once on invalid VMA range
Date: Fri, 11 Dec 2026 09:46:03 +0200
Message-ID: <20261211074604.15011-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `warn_on_once!()` in `VmaRef::zap_vma_range()`
to report invalid ranges.

Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
---
Changes in v2:
- Drop the `warn_once!()` macro and its KUnit test.
- Use `debug_assert!()` and `pr_warn_once!()` in `Vma::zap_vma_range()` as suggested by Miguel.

Changes in v3:
- Add `#[cfg(CONFIG_DEBUG_VM)]` in 'pr_warn_once!()' as suggested by Nicolás.

Changes in v4: 
- Replaced `pr_warn_once!()` and `debug_assert!()` with `warn_on_once!()`
- Fixed the commit message to use VmaRef instead of Vma (as requested by Alice).

This patch depends on Fujita Tomonori's series "rust: bug: support WARN_ON_ONCE()", now in linux-next
Link: https://lore.kernel.org/all/20261208221032.3473486-1-tomo@flapping.org/

 rust/kernel/mm/virt.rs | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index 63eb730b0b05..0646ff1bb1f6 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -115,8 +115,7 @@ pub fn end(&self) -> usize {
     #[inline]
     pub fn zap_vma_range(&self, address: usize, size: usize) {
         let (end, did_overflow) = address.overflowing_add(size);
-        if did_overflow || address < self.start() || self.end() < end {
-            // TODO: call WARN_ONCE once Rust version of it is added
+        if crate::warn_on_once!(did_overflow || address < self.start() || self.end() < end) {
             return;
         }
 
-- 
2.56.1

