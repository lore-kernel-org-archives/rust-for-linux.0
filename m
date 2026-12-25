Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218265;
	b=MiOkwop36g4TYNi34Qeudo56lG/81R/OSkTeRY9gW+JcXZdur9gIcJXPG5OOZLM3lrE5
	 eVKNjFOAgtHbPiLDDhYGYUGU+qahn8qUASRVbtZtmPQTOsmz1hGzQTpBovNcFf2bR4WdW
	 MaUTzfd86YsajybOnHBMfKLzbm1a0hhkR10UzCQb4m2QtJFsm/BQs8BNBFz0LnJRLt7sa
	 R2V42IXVCYkn/B420euHPFntwtt4vqSUHTLohpdPL9ED9yr5x4p9/bgop/kG2B1khiKT4
	 5YcsuxTkLDYkoVxgl+bkbt6j8fKz5qIrN3+C8VHx0Hb8JNRfqjcdHrWIY4Fz0LzRqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EsEcX6MhkQpEZ5lOb8O+RWpLTO46kGJNv2cyG/LZC2E=;
	b=Edi9dXSkIjPETuviuakwBIfCnk4gWUhJCsql0yE917p3uSigpUwo3PnieVpfZtEuMRJq
	 G69VhmASX/cdaY3En9ROcbIx4249+EhC1bWT+WiSswonOKwkGZzCUR8Z+ifgy0yjIDTsv
	 qGk36gN8JVXunzqPZEv0JVDdZ4zStbfTn+TUOTINs25jAgRr+b9/wUBT+9sK/LMHG7L0J
	 oUQ2ZD9sJEGtj9KYmePvTOsh8aOySn6yU1P8X0bF/bqqcvMtMPWpCiIsILpw5Jp7eLjv/
	 AQtOUUAsDO8FTSO0e4nOKUkIDWRXkobIi810mOH1mBHxljPuWuc7A6t4NHc5AcnwBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebHgvAej;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B45606A320
	for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 17:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B45606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebHgvAej
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so3340960a12.1
        for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 09:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218264; x=1798823064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EsEcX6MhkQpEZ5lOb8O+RWpLTO46kGJNv2cyG/LZC2E=;
        b=ebHgvAejpPi36WdmbV7DCq7t9NtIRfVxMrsGaKHsqeNpnEgpXjmny4YjQeu6RdO90W
         +84YiSVBX+DBPPd7N6xlVQD0q9SDqEpYy2OxGPZ6+uVW0JwrNMySAx5ra5RKSAUP0ccL
         Of+noa+oTepSwUE47K8J9rzM4H74zacq93hJTLRgBb4r2FQvf6PsDwAUev/TUl95xpvO
         EAouSOGG1eK3RhyJLBz2eS97nZt3Qb0vqKi6PxhePYdE+mpT4SmVWE5anuzTXH9Wuq16
         a7aS+vp3lxvNfH3h3eScYXTEUcdUgaehsayc9S4kfS75WXkJV5fvds4Rm1JSbn3Cq/Kr
         a/kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218264; x=1798823064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EsEcX6MhkQpEZ5lOb8O+RWpLTO46kGJNv2cyG/LZC2E=;
        b=GcTUOjZ4iF1LHHpISMLgtW0bkj8g0x4si8Ox9/K4WMqB+hdBvuVdcDDY4IBr2zcU6k
         Tywg3m3eq3ripA/63oyPArNHI9tY62x5/4tUCNLm6jXsEPq/LZXIUAhpe+S2wI33Nimk
         sPuAdqbTCjVb+eKYDnoCewzSk0Gn1/6rOxppjbKTKfx/RSX4ex248YK2i6WOVHqtUQJP
         Mon1h3ST3QspeE0GqFDePjuma0T1J3bwhtiXskgRSAWBk+mh/lTUaPE3XjVGvBCYM5id
         2n+PjC/zeapAxP0jjPksy3jMVqLGd2C0XM2Lw5b85jfjyc/QOuSV3tLMuQWQJTIkbO8k
         /fJQ==
X-Gm-Message-State: AB4q+uFKNSmi/a9vOP1J085tnCC+3inxMkC5qPBQUI9nEz1KxwzMkh+L
	YDS8FAdH2VTQlbr8mXhwbE/3lyAMIXS2rTwVEc4eD8OulrDL4QKM17Tc
X-Gm-Gg: AZFdTZeqEWoChTvJIol93AFqi76YnwyLmGSzrAVGWIG4wBmZw9BCZiqEz5ulEnddeeP
	wQIvvC+iqNYODwk9RN5UnS9AyK3qE2z7DR9//Rn1Fq4i1qPD7Y8dTTJKu95QqyAKFwCaqpszD3I
	CjxXzDzxfofwDWzcBVgOuWySvgIPj8zNI03I1CA6SRjwKBfe7MNRtzUVXftgj7mMkZZyOPh4af8
	ko6lHFktZkt769XP8Ds9s8d8T82ARASMuQQTQMoEHKJzATxvtyZXd59H6NhpQkO2wXthgS7qFbR
	Bs690PyLiT+Tfw1OySEVOiV+Ei91Q5BAWj7VD1uMieuCwuLWisaoRocJjMNuTizvJXQDEYb7YmW
	1pq9OOnIYiw81M0vihO86z9YwoZ94FPQ+Xjg6n+8v+BARxHONalM1423uWFDWGUoZpciL6dACq6
	FwAEUiKW16lE05Q3jR5Z+/9Omx/B9kRKvJxnc1gs/9uBKZAXc269LL18swCDY4OP7jzM1IehhE0
	LOWqjIjNSdgI15683UMdWS/H+xVpDxyYXljZwI8Ri/QNutfwZzlt7J+E3MNHwG/uLKNJH/PtZkv
	cndk0XoHttLWTVMjQ/TYf5S+amD0OGQI5U9KKdl01Jrw7dUviEKkrnVTbFI=
X-Received: by 2002:a17:90b:4d81:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3bbbb450b09mr11274761a91.14.1798218264196;
        Fri, 25 Dec 2026 09:04:24 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm9639606a91.1.2026.12.25.09.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:23 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH 2/2] rust: aref: document SAFETY comments in doctest
Date: Fri, 25 Dec 2026 22:03:49 +0500
Message-ID: <20261225170349.89285-2-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170349.89285-1-mubashirrindbaloch@gmail.com>
References: <20261225170349.89285-1-mubashirrindbaloch@gmail.com>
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

Replace the two hidden `// SAFETY: TODO.` markers in the
`ARef::into_raw` doctest with the reasons `Empty` satisfies the
`AlwaysRefCounted` contract and `ARef::from_raw`.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/351
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/sync/aref.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
index 9983ee0..d60aa33 100644
--- a/rust/kernel/sync/aref.rs
+++ b/rust/kernel/sync/aref.rs
@@ -129,7 +129,7 @@ impl<T: AlwaysRefCounted> ARef<T> {
     ///
     /// struct Empty {}
     ///
-    /// # // SAFETY: TODO.
+    /// # // SAFETY: `Empty` has no state, so no-op refcounting is trivially sound.
     /// unsafe impl AlwaysRefCounted for Empty {
     ///     fn inc_ref(&self) {}
     ///     unsafe fn dec_ref(_obj: NonNull<Self>) {}
@@ -137,7 +137,7 @@ impl<T: AlwaysRefCounted> ARef<T> {
     ///
     /// let mut data = Empty {};
     /// let ptr = NonNull::<Empty>::new(&mut data).unwrap();
-    /// # // SAFETY: TODO.
+    /// # // SAFETY: `Empty` uses no-op refcounting; `data` outlives `data_ref`.
     /// let data_ref: ARef<Empty> = unsafe { ARef::from_raw(ptr) };
     /// let raw_ptr: NonNull<Empty> = ARef::into_raw(data_ref);
     ///
-- 
2.98.0

