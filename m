Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921199;
	b=kugbQSLh0ezdvg4/f0PgFyvHHhMsvpphsa3XcECHSxcYc8uuyLgxfPU/rnABfWEe3bkr
	 Zk/3rp7oLalt0u1EsQLQlNzBIuoqaW4T/kHAhKWySWFRp/JodlNa6AVFzZESu54sh1kme
	 0kREJTChNuZ8Z/NjOd9zTkqBxdQYHWSWeu+zS9Bx4lfoNJKKbffK78UJfGDRbIq0iGEtm
	 NW3WrXf5jUIcynmCwobGwQF8NXzmlLh/pba4O8SiID4VNLsQiRPA6SBzi3pH2+Jy25f2p
	 xHnFmw2nLR8M6WcV5Ice0PtzUCbQwMEA1Ma4XFyhC08HqlUJJWrALTQOcZLoZ5bVuQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oe5PWlyOfQeJq98DKIugvVCn1GYBXI/6eWI3EmUlxPA=;
	b=NQ+Ekzc2SptZheERcC3HOxeSmkU7CbyRKNvSN+AereiPlOpo+wvnaDtSfP2zJ3oVls/3
	 4rgDTINiTugMw1/VPcieFRosiymgCfjer3/ifKIlt2Qsn/MdVFmeng89eFFK/JcCJYV0Z
	 sWBPch7aWo+DfiElkRiA7FZCl1Aqrb4qiP1Go8jcx7ZmCSMOgs2FE6+pxricIYcEoJNMi
	 Rxo19pZd+qQMNmj11Q5JT09AKHIPld/lWOOznXNFUWKqkmtaiQzbDpPAOhXWyswg00/7n
	 GwUA48GyWufQuSpoUqOeORVxEY6kos7xVQ206yNQzWiYiGklCpBXhHuHvUz4qqdXO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9XhPrzV;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6173606A31A
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 06:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6173606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9XhPrzV
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-924234c90b7so4073306d6.2
        for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 22:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921198; x=1798525998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oe5PWlyOfQeJq98DKIugvVCn1GYBXI/6eWI3EmUlxPA=;
        b=f9XhPrzVe1RRL2EFdwNxSwez79FOOtXQGXDITfgAeQtT52ZIzKmmVKCHzDrYT1O+fW
         AkAYGZN3aJyc4PNKlT567x9Nif+J+K5w7MOtBKJlx6sZ141yhFs+VjP6VPXnMGcrnwP/
         QeI73bPB/81YEjJguNnNIngBpQCtCFaH4sf5hUl5PPozl0PCImDrFpmNzEkTHxAsLXRF
         +nU0u4rWoJxDPsSlllJHE3T6a4t3ColMMdeA3v6sFT4GpCY5hMjw19p7iVWDaWEtrwKz
         1ZKIhEFDp7yPQaqGl1Kr6wnj+vtx4K/oIfYxx8hd+GAG0wi6t4z6XmzP1zFLW84akXMi
         EPWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921198; x=1798525998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5PWlyOfQeJq98DKIugvVCn1GYBXI/6eWI3EmUlxPA=;
        b=BxVJ37syczB7JymPJbX5QhjVml3xy4yofB4QFHZ6J+hY+t/NgHcHlE+UuYZO8nrKfM
         EDl+dPNzGVkxVsxjfitLGFoY5tnC+i8giDlw5fdL4GX0wpJ7Vj5a6+t1ICqjCm20weOd
         QfEiz/tGbUYaJe70Wk/k9FLFK78vNpO265FLeSCV5+sdah5Fy5AaVxiI9Uw+Tprw1B98
         kA+fxhp0ogOIAKiDxkzhEhl3kOPCglNrpLdIxIQLgwJgcGnM9u0knDf2lo46SvvnzISW
         +YcmYwbxv9K3QY406zzEE11PYuMyDRx7HEOMR4ZP9Ec8Czua+QV/EYsIq3kqvwlw5oX3
         w9/A==
X-Forwarded-Encrypted: i=1; AL+hErGqLWsFtF7kkHeojfaDQLKixjtXz2AXENIyvzVv6KqV+De5KL5gVMEnwZx0zsx/6fKRnV1Kw0YR8USsqB1yxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6xbBQWO/nvznxHtw0bpAeLkNDnI+S+8239LHOzvv33RXg1kCp
	lrltpLpm6JfFhnbLHxk95gb873/Py1bmmPtROMBUpz/al72Px/wYu75E
X-Gm-Gg: AZFdTZfxhxlIYZBefLhr0DcRrwP7eakciqE5cm7zxE2qcgk5jeS+ylyqRQrB9F/T+YD
	x/oL0j49dHKWbwPuBAgrVdMGD9kEcmrUSzPU9rcWYnk9gb8h6hxggiqUWDVo/YOgkZuczCcYeW4
	b00J/+pU9jiV1EievNTUjOJpC5a/g/ZChp/0GZgiJRTfbbDUprNQGtpaaMf2DrW0VFG5MwD3LAq
	n3/CMO9LfF+mhlghBQbDDD/qmP4qCL9ukCsP5xrnnxSOWnELKnjZZwrzQo4AgWKQgSDJ37ddea0
	V0YTXnvlCXmKO1e/9ZMMuQyjISFqQUCxlsTxggJYfks+g50Z9yoQ2s2GZ35Xu+WW7rNAuxEN1U7
	wRpaAwRvhO1AMygm5jBewvAGHnIPVbcy4+U8ET/0Bb7mGUJtTa/MSpjLXNtMLsFxBB7/30G0Yj9
	RxVzQebbXQ69KW9WbVmgGFIbH9qEiBHMdc2TXZJP+rPybQUN6/Xz+ni+wk4oyyXffK2B52OA66W
	xUUnpkYKItifDHFIuontst5R2EQGvu6jg0E6HO5uMrKCfrXQ8MW9Zhascp6rVmzSjE6Hon7uNEU
	hZ7yp95xHyYSarmKETWEIN07+MWcqNieBxXvk4AnY4ICpM5VPQlOAv/mq4KfioYjQTOy0gU=
X-Received: by 2002:ad4:5dc5:0:b0:924:7eaa:2db3 with SMTP id 6a1803df08f44-9249fc5d85fmr25014496d6.4.1797921197832;
        Mon, 21 Dec 2026 22:33:17 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm54363676d6.21.2026.12.21.22.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:33:17 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	ojeda@kernel.org
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: io: restrict resource request flags
Date: Tue, 22 Dec 2026 01:33:10 -0500
Message-ID: <20261222063310.614883-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Resource::request_region() passes arbitrary resource flags to
__request_region(). This allows safe Rust code to incorrectly mark
non-RAM resources as System RAM.

Consequently, memremap() can return an invalid direct-map address.

Mask out flags other than IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE
to prevent callers from overriding the resource type.

Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/io/resource.rs | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
index 29771355cfce..78ead20bb06a 100644
--- a/rust/kernel/io/resource.rs
+++ b/rust/kernel/io/resource.rs
@@ -98,6 +98,9 @@ impl Resource {
     /// Exclusive access will be given and the region will be marked as busy.
     /// Further calls to [`Self::request_region`] will return [`None`] if
     /// the region, or a part of it, is already in use.
+    ///
+    /// Only `IORESOURCE_MUXED` and `IORESOURCE_EXCLUSIVE` are used.
+    /// All other flags are ignored, and the resource type is inherited from the parent.
     pub fn request_region(
         &self,
         start: PhysAddr,
@@ -105,6 +108,9 @@ pub fn request_region(
         name: CString,
         flags: Flags,
     ) -> Option<Region> {
+        let flags = flags.0
+            & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
+
         // SAFETY:
         // - Safe as per the invariant of `Resource`.
         // - `__request_region` will store a reference to the name, but that is
@@ -116,7 +122,7 @@ pub fn request_region(
                 start,
                 size.into_raw(),
                 name.as_char_ptr(),
-                flags.0 as c_int,
+                flags as c_int,
             )
         };
 
-- 
2.47.3

