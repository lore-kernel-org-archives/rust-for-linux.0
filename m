Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474841;
	b=LyktJBOaQ8ucMXINPGWjXIUlbCOZhMKHol/F6GLMoXj5gvfJNEP2aVEroGbhCwHq9Nos
	 qX0ku5hvRVp6UNfnVOrPlyQCg0ORG5e7DGF1fXh03WLvPYz+CHQufQVjx285PUMHJXBcM
	 KWo1ubnF1z6XUPVhigeBvfI6Y5OKSw6NYqWZgiloNGjlL7zW+sVBsnJWeS4gWjet7NWeI
	 7xctuKrYeGjMqApjOeaxBOIb7txrihCe+cf59rA4/0DU7YGKWvjQIq3MJQpRyBbxPQKw6
	 1YDi6LwI6iJ08ebgTC2/M1xos1trbY4jzbWuhpDWMrjTQl4RZlZDJiyAOHEgxlmC68A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q78mm+UBkQaSQ/A9ivnO6CgvWUVQC4hB5JR60F0LiiI=;
	b=LDdn7CEEZuA9Sgh6ZdBcjT5aJH0qACW1v3JkzJFKvbz8xo3L6PpxOhaG1DE3WRQ+WfH1
	 iKpuTM7kWk2HmYWeBUMDHOIt2df5wrTPx5T0jd9ROzNdJIG3L3OfcDXlbhXYJDN7kHxic
	 b1wVxkB8n2DH6CB1rAxNOAiYpUZjOEcL8MSlfm1i30q00tBdaKb6ZWLROw7zPL5onqC16
	 HNjYmHDKOBEVw6sKRjxXvq2JnqWKl1jKmknib6CZ/0IaQ+UWQIWLWMIWejYJ324EmhrPc
	 327H3jY3NSeAY9kZ70qOfjwz0S4+f57mVIGzY/802BkXKExu9TgeqQEgCx+YyW+X1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lt2ylua+;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6718606A31F
	for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 16:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6718606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lt2ylua+
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5624511ebc5so3487661cf.3
        for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 08:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474840; x=1799079640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q78mm+UBkQaSQ/A9ivnO6CgvWUVQC4hB5JR60F0LiiI=;
        b=lt2ylua+kf1LNqxC32B8W0fv7mzSqYbj2pBLfshDP7rhH8ZPuigJ/rO1UthV4DXEa2
         Z3OVUpmGjHWEY6uHJS0EGtX9eKAiy7HoxCX2dk4HQrqJ6tzdHxAacQFNiZQjD2mKmctb
         5vJm3vp29r+0Oz+O4nDGy/bAii1ZhQHV8kb16Hjyoj7mjrYLgK+P5c8OJMArLeBfPfO0
         0z9SMEqkpMRAb2kLZR7zr6VpQXufwiO5ddQxzbmfRH+Gr+zH/5iQcBqrtK77hnWVPRjG
         5GvbNzwfTFMzQhVpNy78m8ySftry3isJ1/WrNiVTgXh/+VauyhUdWDRdvL1Ud2DWBhj2
         SvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474840; x=1799079640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q78mm+UBkQaSQ/A9ivnO6CgvWUVQC4hB5JR60F0LiiI=;
        b=hzKDiLDpTV402E/E30xQJo0Bbak2bIrJ6oQlpfmBO4kz+IAQFK9CTji1v0atD44z6Q
         3tYzBjGYzUgev0Zz/57Cz36NJq7MxQ59sdxAG3YcYvDm3Gn+PCMgvflPWIt9ixEOoCvK
         CSbEorkiKT5KzTia3X1TzE67uZFPfO/g40fRweiuW2UlYG0sm7a6T2xW6AAlp09jESuE
         oGtH0XGDQPa8TUveKntreYdEwc2e89bdPhzGjyDZAMWVfUBdJ227Ir6VxTkUI9j5OOse
         p/5Qcsq/EyDr86HlX9a9O0llomv+6tagX8eQqgQsNRqYH+AEvQSEdQsRX/7oaV4CLlcm
         6XnA==
X-Forwarded-Encrypted: i=1; AL+hErHr4ydV86/VK0XGVr4I6aiGgdQvy2usOeayRo10G0K76GElhyEmDuih5ZBtD6m7EJk9THulFDN9kUVJ/Bzs3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpWnS64Qxik5rdAmr4pQt/vaI5wPTrr8ajRujlcGehmvm98Med
	dy/elGWp64sVlyFxcINH2t2Bs27yBf/2UcwjfY1FQ9PP8qv6FFqOgFGV
X-Gm-Gg: AZFdTZd0GmnZ+aAPYz7h/2KOfGlQgU8MfvECsaYRTtlRzy6FHe29FKTvAdPGYjCtEVj
	zJ5kbYtQeq1F2GExB+ttCJb9HXQV93CRQ0zj5LGaZgQAyzSnB8au+eXZknBpGakA6MenjK5icMj
	yFO8FkMxhT5jZH8ej+5bX0xluFhA9j0tQeN61YY8lwcfX+JIO3XVog9gjB94SREcxCgDcGk6y1M
	gcVVwTXQ2ninfCbEA7ac53lUQW8Y9doi8VmBZmybzBEOle4z3y+RxQM5QyCiCVvBfedyPKNk0Gc
	1YwJBOANRIAM6D3zJC6ls6m6pULs77DyMclxvjU78U4oJiUBd4vARWBt3DTDs2KJYCbrIebN+r8
	35+/EtvFBHZZO2O9vi/ROcef/YYYuUB3MV3L9X7cFvwUqqMi49wcirJjvOYf1cQAjFFQTIfG5CJ
	07WA/F6zwYuebK7llZjOnLncwCl+tBw62D+BKdFPE8mRjxz8hGPxurdW9Z5B0SBHOON9FcSbshh
	Ye5h96DKJZU2MqBX7py48TyNmcvb4PuDCwYyrNa7aANNTo9Oc0DNXS8Ff4vajwTnfJ74YSruM/7
	/rB6Q+8e+zJjO3zRdooRYdIH75qob4kqAyb5ec+Vvzvv/QnMzLTSIrZffIHa0FRk8nN3HLcJ
X-Received: by 2002:a05:622a:347:b0:55e:2e5e:48a with SMTP id d75a77b69052e-5608f42f1f3mr385305261cf.1.1798474839595;
        Mon, 28 Dec 2026 08:20:39 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm224824191cf.13.2026.12.28.08.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:20:39 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	ojeda@kernel.org
Cc: david.m.ertman@intel.com,
	ira.weiny@kernel.org,
	leon@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: auxiliary: require static device names
Date: Mon, 28 Dec 2026 11:19:09 -0500
Message-ID: <20261228161909.2188531-1-georgeandrout13@gmail.com>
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

The auxiliary device registration stores the name pointer directly
in struct auxiliary_device without copying the string.

Registration does not retain the lifetime of the supplied name,
allowing the caller to free the string while the auxiliary device
is still registered. This leaves a dangling pointer in
struct auxiliary_device.

The auxiliary bus expects the name to outlive the device, as
described in [1].

Require a 'static lifetime for the name in both Registration::new()
and Registration::new_with_lt().

[1] https://lore.kernel.org/r/20261013192935.2243291-2-sathyanarayanan.kuppuswamy@linux.intel.com

Fixes: 0d1803d25f8c ("rust: auxiliary: add auxiliary registration")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/auxiliary.rs | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/auxiliary.rs b/rust/kernel/auxiliary.rs
index 901a06c55c30..deb269c45d2d 100644
--- a/rust/kernel/auxiliary.rs
+++ b/rust/kernel/auxiliary.rs
@@ -470,7 +470,7 @@ impl<'a, F: ForLt> Registration<'a, F>
     /// If the registration data is `'static`, use the safe [`Registration::new()`] instead.
     pub unsafe fn new_with_lt<E>(
         parent: &'a device::Device<device::Bound>,
-        name: &CStr,
+        name: &'static CStr,
         id: u32,
         modname: &CStr,
         data: impl PinInit<F::Of<'a>, E>,
@@ -496,6 +496,7 @@ pub unsafe fn new_with_lt<E>(
         let adev = boxed.get();
 
         // SAFETY: It's safe to set the fields of `struct auxiliary_device` on initialization.
+        // The name has a static lifetime, as required by the auxiliary bus.
         unsafe {
             (*adev).dev.parent = parent.as_raw();
             (*adev).dev.release = Some(Device::release);
@@ -549,7 +550,7 @@ pub unsafe fn new_with_lt<E>(
     /// borrowed references.
     pub fn new<E>(
         parent: &'a device::Device<device::Bound>,
-        name: &CStr,
+        name: &'static CStr,
         id: u32,
         modname: &CStr,
         data: impl PinInit<F::Of<'a>, E>,
-- 
2.47.3

