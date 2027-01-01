Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799205;
	b=1tsLKWf1JcWDUKInYZVaJBl5cDQ0C/8CFRly5zscHM5S57RJ+tOfJ+hgcaPmohhRDBHi
	 agfDMEL1zSMt67jrrzWM6zSU3uEFHf+HTlZIOWgXDLUSm5zeXagvqqXzWBoqjR9l94bWY
	 rbmeGOQEfxuRhoCwQ9pvn5DV2JFhNd+MHvuSDkNIOCUU7RVZTWZzm0c/xITxCIzbejsi7
	 NBt4BTHgRqtPbMQM07joSX37IQHhi1bYopoiIF+Ly2DO5Zp5J5H+69YQ0DJlHpPU9P1/A
	 kZFuI6CJfBFJfbbj49V6WGP2m8dFik/e71C9QFSy64GE9KtZWldOx0KMQwbIZga9Q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=m4E5ldSWq2iPjOt9e7Q4vH1OCMmyng6v+C+CupuUByU=;
	b=mz9j+8DjhLW01CW7JJn0qGLbxvPZEBHW7lkr1CGCQ1Xs8MLmZPT+JIkQEOZN2d+FoZzD
	 7SZnQDsoi0AGcY+b4l+8CmHaD9Y0M5vTx4WZBcuguL8N9kwXu9gEUUrfoTUpal8N+dFHb
	 sjqr9yjKJrwH+nzNe4wj+UpojjADNP+Aegap2waI+yYhJ8/B08iQcUEIZJzcKMk134gd9
	 W4sYWzPYolTsVshkXd2LaNP++eeKM3qrF4Bf0V0Jcx4vjJ9fV25uCMQimc7FHvrJJ3WzN
	 DiSgZRavmhw/geyJ3YiPG4eAGiVX2eMtKrP+CjfzUa8o63dyC2LSvUVVywzvd5+mf6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+tPqBdf;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1178C606A31F
	for <rust-for-linux@vger.kernel.org>; Fri,  1 Jan 2027 10:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1178C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+tPqBdf
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so58212855e9.0
        for <rust-for-linux@vger.kernel.org>; Fri, 01 Jan 2027 02:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798799203; x=1799404003; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m4E5ldSWq2iPjOt9e7Q4vH1OCMmyng6v+C+CupuUByU=;
        b=x+tPqBdfpki77poRAVVYuMiNjh5i7Efm/TufVa3Do2W7oIVFfRbB9OPqTtSDDRiifK
         uzmcHkoagdG1KITTVCFJOScSB9K+OvMSz/Orr05YnyzkPXVS9e3rDFuP2NmH4HhGotX+
         q/jwKiK86gYiUtYK9CmolMx6oJwGpMJuwLNg+H2OfYtZyISrMmMy+4idtcFo1VQz+C9z
         Az7xew8xiTprSIjgWzkJGCveqlIu6bDQ/uhRFkdWP134I2qmbSNiETlIlUA7XRshVY/W
         UvEmidu5g7Lu28D+PSm6YMyo3CwJXIHgcvnJDlDtmrhdNAR7IVgNb0Wn7S5KKE5rA78T
         tB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798799203; x=1799404003;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m4E5ldSWq2iPjOt9e7Q4vH1OCMmyng6v+C+CupuUByU=;
        b=Oc4QWrfpm2pOrHulbvh5we5d7/in7w7SVxn2SZTrx3oIyI/+3KkQBtCg3n1ovtv6D5
         Jl9/M2UE1XgAEiB4kU0jT0FkOpHSuBz2Q9rdlsARleoSEgcMsCtmxSq+NqIfG/zRq39O
         O6z7Mk/0SHrhIk6DeYekoTvIgz8bJtWFgbBiX0SHzhtf3HNvshJHDKZr2Ae1oxz2H7Dp
         jbIb3i8QBbttvojlMCKVdQgsdHUfDuHZVWHt7618bZIjfVSVupoN9kJmzEQhE8KRoYfM
         7d/u+NoQnZB6FS5NnvtypdNiEazXPUovLjdfO4us7qnMKKqG1nA1G2K7M4hjjVDPmZeM
         DMVw==
X-Forwarded-Encrypted: i=1; AL+hErHXNiBRpWxI2F/sZiPJwNqxOn9mu5E1bMRNWWyrx1FxZQCIBlTgAs3NFXj++sMqq6bwKFbC4TxqsFxtZQuCrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFkYIQj49XJPke7UJcUACjmw41UfCepT0jxQVOYU7RWfPnB5Y1
	H3QstonfMiffbFsUNdUSJsoKkpjH0YWpqWClpoONwrSBYgBzz7qovIt7
X-Gm-Gg: AZFdTZddYfMDu1FgxJxu7onyNXQmpl8rTsc3bac4l5oWJNgBV2kjpXSGBKKmzaWIM0Z
	eVMPvI0CwLHZayybCvp18HFdhmiPvgfjbYt/wkuuzmAkF8vgvC+84lmEY592LIFbr6dNghdCvt7
	/yzrn3ABVKztW1BtG2q6PmMcpyugT9p+qD7Mww68Ia/aGvFDIUnUotPyZjjcwd9VIxCPG9yZpMs
	KlKIRHQdo2uSu+Um1d1Mivpn7dvZNVAcU0IPGewRV+TxWJhq0KNCtaOA1VrqtgqwXDACcnNYkK0
	6QDra1fyO03nxAb+NG1ro6NihRVpm0jcD1JMKH2/bH8J0KBTkR33Rbu5saDcYWtC6MLojHhhvjI
	inVhJv09Rjoqn4DEL1UilQ4f7Oi+sW2ppTjzeNnX19LXSH94YkOFcKJmokM9qTruiOQMqDZ28ue
	dFW0YpCTfRxig4QMm0g9pU2QirivIvcEtNhmlQFKLTX9iB7HHi+nIQ3GPZw6LkzjSFJphGn/H6s
	NGjWdwCSlESMY0QPyIak24aBqFzYrE15BDPIJZvECEZ75cuyl7IwheNXDUUDozX62UrVFMJqWe6
	orsVFSJSrTKGQfY4OYK1EwKzhOlgY6Ppe7Sx4h22Hu2GUmn1JcbDPRn5RqMubK8a6IE+Q0GH/2S
	2qIcD+VBAkiHPa0ybjg3EkfdnJXq1kFEiQ1RFAAWiQA==
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr388246405e9.13.1798799203330;
        Fri, 01 Jan 2027 02:26:43 -0800 (PST)
Received: from [127.0.1.1] (2a01cb0007c59900b62e99fffe1db0d5.ipv6.abo.wanadoo.fr. [2a01:cb00:7c5:9900:b62e:99ff:fe1d:b0d5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm61804601f8f.10.2027.01.01.02.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:26:42 -0800 (PST)
From: Amin GATTOUT <amin.gattout@gmail.com>
Date: Fri, 01 Jan 2027 11:26:32 +0100
Subject: [PATCH] rust: drm: gem: shmem: fix SAFETY comment referencing
 from_gem_obj()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-shmem-safety-comment-v1-1-231bebb64469@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwND3eKM3NRc3eLEtNSSSt3k/Nzc1LwS3bRUYxNLC0NzE3MjCyWg1oK
 i1LTMCrCx0bG1tQB3FCAkZgAAAA==
X-Change-ID: 20270101-shmem-safety-comment-fe3498174728
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Janne Grunau <j@jananu.net>, Asahi Lina <lina+kernel@asahilina.net>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 Amin GATTOUT <amin.gattout@gmail.com>
X-Mailer: b4 0.14.3

The SAFETY comment in shmem::Object::from_raw() refers to the safety
contract of from_gem_obj(), but there is no function with that name.

IntoGEMObject::from_gem_obj() became as_ref() in commit 36b1ccbfa0c2
("rust: drm: gem: Refactor IntoGEMObject::from_gem_obj() to as_ref()"),
which was then renamed in commit 917b10d90990 ("drm: rust: rename
as_ref() to from_raw() for drm constructors").

Use the current name, from_raw(), in the comment.

Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
Signed-off-by: Amin GATTOUT <amin.gattout@gmail.com>
---
 rust/kernel/drm/gem/shmem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 2a07990ef366..97416d87a9a1 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -370,7 +370,7 @@ fn as_raw(&self) -> *mut bindings::drm_gem_object {
     }
 
     unsafe fn from_raw<'a>(obj: *mut bindings::drm_gem_object) -> &'a Self {
-        // SAFETY: The safety contract of from_gem_obj() guarantees that `obj` is contained within
+        // SAFETY: The safety contract of from_raw() guarantees that `obj` is contained within
         // `Self`
         unsafe {
             let obj = Opaque::cast_from(container_of!(obj, bindings::drm_gem_shmem_object, base));

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20270101-shmem-safety-comment-fe3498174728

Best regards,
-- 
Amin GATTOUT <amin.gattout@gmail.com>

