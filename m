Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201653;
	b=PthdQtFIhC6y0jn7yxLqFx1fwVoJYh2wFsRb7tpeGqqM1mK2XUlKXn6h6YteCEx8gIV2
	 yt85WRXT6rJcStFftFurxL7HhtNxKXDilTHaQcURu+j3xn8BrIzE/vXMh3lz0ZPfFImxQ
	 T6y6dLe1iD4j3CGNbK0M6vKMr0imon5TT1Fx0TEnIqtM3y4WboRoxTnAwxXP97ubyb8Vq
	 uEHqz7UBEh/SoUfvHXF7arcZZojcd/COIgYRdfvRylW6I7606McFy431FcX9ATCRmUOE2
	 LqeK3LS476SFqrGHRPxC3qQwhLmmuQaVZeiVd7DooY5XGIX9ZsWhy8/FpSTa+QEV0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
	b=kMjt0rktn2O+6fpTLjPi0BBsgfqpOa0kCwNF+yrO50QNEzyJBGlGHFKzCHrwSxUpk8w8
	 65gODls6k9ZP3crhqcEkCJa4YXJ9p1KEeAM6YzHck9zn3uMuInyz+rd5xHwA8IR5OdhBY
	 xF++LOOoAAqL1PVGBceMQTPeiU4duNF94/BlS41UObsweNpEO0BItYHl9685gy63Lzvgn
	 ruCwHp/DwXpTmkj+yMdJfQ5HXcIttP28+kaTAyZFou7/ehqtWM8G/Hom7vbrCg0PZlcpk
	 0gI5fY+sJT/nTX/VyWM/ZyX5QNpy2AvdSKFkm7ucdQHaOqpG/+4bwJyPy9kK+ufLfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRu9BvRO;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23395606A68C
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 08:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23395606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRu9BvRO
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5bccecba199so12318951e87.1
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 00:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796201649; x=1796806449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
        b=nRu9BvROkCVGfRa/U4S8N+ZW6E1QPYV7NarlLVzlpg4yegdaWmOuQylsRIoXjPqAwT
         s9unRSRT6wuq60w1AjcvX4aQzztcTnnRukq9aTSJr+SeY+n5iKz6Apk+76/8ksXGO1WN
         Pf03akc8B9mf+gZUu9BpRylfzu8u6NQvtSG16JwEgxUFDgs5DEuU97tox/xFjrVTUoR1
         QnRo+JN0W9vPLogCROmQT0s/6plfOoVmHAzaKr1Q3w/r9mW08wE20NEGWmOkiNUymtKS
         BmAcQx8Qa5ceMFjNfMZ73jR0gkZsSYNwbxTGOFymPDAbK/GPRMCURc1o8j+tzX6Q13qI
         RQkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201649; x=1796806449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
        b=RwvvwMMn0WW9psOZx818Extki95s/Gc9yx+SHREFxA3tAZXtpKJ6avH1fTd+YKFup/
         X0erTrsifqxy0ZbZXVlpIgh8PRydj8QHyyy0TwXir+wmehWJym/0T/Y9yKV77EgdY0uI
         26hkBlwNzcDiPSK0i6XQPpodxfKFWrXEs8P8sFfZzL5IE//ljeDpRrz/GdIA1OYiD/Mq
         9y968R5qCddAuxsDr+3PcqvtkM0V0wvyJY8Y3jF0SkbE8RE4Mm0+q6acCbcDSgvo4+Xa
         156IKRtPhANrFAJxPtwmgPCl7xxPG/bFp8uRWTqrs2LV5pbFg72TO32uEH1o8YMDrxs5
         mKQQ==
X-Gm-Message-State: APuU4Z+C6K/SnJAaKo+zWCO/a/NwGYXKID+zmLTNllPW6ghEdrJDJsz0
	x3CpG+ZpNRiHwjgvrqx55ad+f8R70TKqELWtGuGyF/eeL7BXOzU/mVhtViUEphYW9fI=
X-Gm-Gg: AZFdTZfko4Y2ZVC1aToa9lG5cCB3KIDPqOIH0+BXUOsoOyKfrwvO2CrIQdL+7CaGJmy
	UgNUPKHRI0nzPS+EA3GAfIuggdrxYxrh3QCLzVJRA1iRLIR2yNZDso5ouuNzTafQIDvjOK/w3FZ
	QKjqYuPDVmANfzjUJWDo1/cF0Eiztca4Kfx3TFSXtr46psZHSsRE38R8zVpU+L0t8Df8pth+SrJ
	WI0a7AWX1WkbgE8lh5sq5/FI+dwlCeW4Mns4zrndX1424XV8Vp9S99X4E2uvwtIpdaLD18lKc4g
	KaHZeWUuGhe4JZrRZnBc6v6r4Xr769nUBJPzU95pY+P6UUqrbsM4fCus0zZEIgzsT+F8JxPepPj
	bC8kcsilO5pzQKuQqy76p3UOxClIaUFTUEfV5eOqe0Sx9D0/rX8BWCQO3USsE9KNWYDicCsic28
	IPrCTb9RtSNNL61cYcPf5kwcbQ9+32BGpjQnN5K8NWFt3iP7Pq5QYAV3YfUxHAd9lw0yLDk036+
	YceX/A8ab6rRcpxuv0oWNLGDTNFHBoqDnudbjTZ4vWlF0S5RS4zUIM9VKlqpERJcCsC9hl3Nv1d
	pZfFWfB3DnxeWnbqOVeshFPLPnJASPVpzcYY
X-Received: by 2002:ac2:4c4d:0:b0:5c1:4cb1:f5b with SMTP id 2adb3069b0e04-5c1bc66329emr13820730e87.1.1796201649107;
        Wed, 02 Dec 2026 00:54:09 -0800 (PST)
Received: from archlinux ([194.28.181.64])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff6e32sm9476821e87.17.2026.12.02.00.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:54:08 -0800 (PST)
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
To: rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org,
	Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values
Date: Wed,  2 Dec 2026 10:53:52 +0200
Message-ID: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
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
Content-Transfer-Encoding: 8bit

Tlv::get_bytes() returns EINVAL when a tag is present but its
value is empty, with a TODO to use ENODATA once available.

ENODATA is now defined in rust/kernel/error.rs, so return it instead
and update the doc comment accordingly.

Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
---
Based on next-20261118. Build-tested on x86_64 with CONFIG_RUST=y and
CONFIG_NOVA_CORE=y; not tested at runtime.

 drivers/gpu/nova-core/firmware/tlv.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/tlv.rs b/drivers/gpu/nova-core/firmware/tlv.rs
index 7b879f13a..cb58b1ede 100644
--- a/drivers/gpu/nova-core/firmware/tlv.rs
+++ b/drivers/gpu/nova-core/firmware/tlv.rs
@@ -200,13 +200,13 @@ fn iter(&self) -> TlvIter<'_, 'a> {
 
     /// Return a slice of bytes.
     ///
-    /// Returns `EINVAL` if the value is empty.
+    /// Returns `ENODATA` if the value is empty.
     pub(crate) fn get_bytes(&self, tag: &[u8; 4]) -> Result<&'a [u8]> {
         let tlv = self.find(tag)?;
 
         // Treat empty value as an error, to avoid trying to parse nothing.
         if tlv.value.is_empty() {
-            return Err(EINVAL); // TODO: Use ENODATA once available.
+            return Err(ENODATA);
         }
 
         Ok(tlv.value)
-- 
2.56.1

