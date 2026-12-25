Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798232167;
	b=aq5GcZhBukd/ltyHHYE+FyZkbekfpIVQQ6Dif/kJe4gcB5Y0niwSv5oNlkt+Yo2LdeC2
	 RLponLuLKX31an8otL/6d5ajt6+gxpEBCdAoCxhcJhxDz7CbMFGCml3HkwEeFV2ixqQi1
	 Mfzq1gbes1Xqsno4R8bLcwfnayA3uE2sPNooVYWQj7+mELKfT777H6lYhVhsuWI/S9+j0
	 6EbsjLv5ltKH12t64hMtFNfyVcBCcDWSnP6mfN/xT5j0KVupQBeQI1/GlPAgAbkgSoysF
	 5e3JneZ/Cc6Kcyxx0bVE8x6wBoo+W9fW8xD5TgLHh+X1h79fpGsN6T9rLlMJ3JhU3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798232167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z5UM+VlQ61d4y+z7AfFBiwyQUh+Dc0djiKcuOPN1EdI=;
	b=uH3Jof+9BF4MKcC7OOh5bR+VSTUuMhNkKUOoIxRiT0CBGTaBsjvutyPHiDgmeOH0ohES
	 J+2197ARZnzypqiBDAcTysyOOsmfsrUYrgBydNfch5K4xzrB6mC2Tp1rGz9or7tZw72DZ
	 etw0si41+OS4eHET9otzV1E5Z8Zh9MYeQ+N3s7x5MraCzeE9cH1DGjUyGmawe0q9P9df+
	 fV6oGJmlT6F+ddkjAoicr695XvVBY1BzA1dmtqO606QGJwClOLDQ/jaBLqnnJ+wM3QwKe
	 C9LZeneVweLETphR0lZwhkrUeLdklzvNJxChXqVMbUQdXOTzs2G7qSDdG8mGEFaBPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmiEzVp2;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0891B606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 20:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0891B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmiEzVp2
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92483006dbdso38527076d6.3
        for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 12:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798232166; x=1798836966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5UM+VlQ61d4y+z7AfFBiwyQUh+Dc0djiKcuOPN1EdI=;
        b=bmiEzVp24uV+1LcwReCYxsCYfQedvJax2KuxZlF309LT3T6jEZXyVMcoe3qELgDYOk
         wcvxLyxLKX7umZglYp5Vy/YwJSBYJbW7OoVl8Jdqx4GbZ1sx08OMI8egtqqjb8FkG07W
         BFZtnctrd5NAcv9whecV8PzZpW4b3OCJUlRA6IFT3DiFRalH5LCt66vxG9PR/isUKslq
         PEKs4SNIt5HqMGcfn4CjNocrEXTjqBhOJ1e0lvTIXlyh+JNWoOzx2Z//QT/cGxdfSW+I
         jb0265wqnKWyDky163klfwOqFQF+R+jKiqtDV1zynOsJ78gHY9+xcnCcf7iZb9wVT8qT
         80GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798232166; x=1798836966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5UM+VlQ61d4y+z7AfFBiwyQUh+Dc0djiKcuOPN1EdI=;
        b=necuk8ufxXsy8bJVvS08ZfjwcBzZBj+F48eejWD1m+Rl5CFEkxmQxLjBikfg0UUhWc
         o8yAgsmFuGWMoZQMcma9G+V+V4E5nmJTSSY8I9bcbtd5ih4fI8Z3VJEG2nyfK9p2ECeV
         rygWvmdc2xSdjybvL0mAHm3D5nrRYe3ea1jQIJj1muONxF2pJupU74j2lzandxbba9XS
         j283pBRyeHdRUf1QCMyNTpz7cCT1MgwANQm66prX13+mi+RsBnU7BZK7vsl3P5IeHNH3
         wFUC0rrSkUKL0KdzCEAHPABAX1CiwEiRYMWbvG7BJD/3qsiNpNYdIjmlU0aoe1oOcPRu
         rJFQ==
X-Forwarded-Encrypted: i=1; AL+hErGUlUREkDHHGfel4iusWlvsjtW/sgHrHZeStblC04aZj4OA5nmzULEiM1G604ucm4+CdxTvyjbmTYtFAMlXJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZIn+JPluUC0260p6DUkK1gL2lkhfMGyFhH6j6HO5fmG/AfMfl
	QfIw3+Jkk9OZ7LvzXtbOGNI/cC/SLSPnu5OchNdK13826w2/TCgx+HFj
X-Gm-Gg: AZFdTZcQ7p+spnMypaexMMYWjQAgij0uS1fXSTn8K6W6Z6z6hVqY+tTsZUG9eXBnPal
	FOxvOQw3zXglLqqPfZW2F1n5rtXsQJ5Ayg+EVHjo9/bG661ADVY+x+v1Rfz7jLlnCkXB4zgSHyH
	D3YjSW5Lg05FCPqv97sBQztn2zF1RfqciJCnw61sSWhNl8Ct68ZX8lYl7GsNYJ6tdV9xa1QnGjM
	ZnU9XCFKqgs8qDrr6smzeRjHcjOGOs3p9gc2eQvlcMXsSCyHLvToQpg+JagVWNcVQtFaOOgKaBb
	Vm91bNH63ofgfiEz0HOdnFlTV00LcuKo9RB/LvM3GSlLaDIzxj0A+tKUy822CcTVkcDeKmFJK9t
	ZSK2CV3HDdiDNbNiFOv1OgmkLXT8mSFD3UHOCaQhW0/R9Ap7sD0iSqrPgB9wWEFHI7FaoEH/G4I
	gNn4QnOSxWDRKHYG0yICCTVcyVy09yhbApiSWMeE//jZ2NHww+dmN5fTunWBSZu+uDgat5eEDCp
	ZIXo1M8sjyhwEH9IPeeYFGWg4/QpQrI6jQkVvBdgnuju7iH57ZP3gkCX1ECaD3VZGVdSMiusITN
	WkRnG47XAfkLXzlZQXGNHkF5Xak2qngaIEvxc2hgAb/EgVe5o0Lq3BjbFOFe/RrM47tYr88=
X-Received: by 2002:a05:6214:d04:b0:924:87b1:e16 with SMTP id 6a1803df08f44-9249fe751b7mr236698316d6.48.1798232166001;
        Fri, 25 Dec 2026 12:56:06 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm134531976d6.37.2026.12.25.12.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:56:05 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: ojeda@kernel.org
Cc: boqun@kernel.org,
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
	m18080292938@163.com,
	atharvd440@gmail.com,
	vitaly.wool@konsulko.se,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: rbtree: avoid aliasing mutable and shared references
Date: Fri, 25 Dec 2026 15:55:16 -0500
Message-ID: <20261225205516.750862-1-georgeandrout13@gmail.com>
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

find_best_match() creates a mutable reference to (*this).links
while holding a shared reference to the same node in node_ref.
In the Ordering::Less branch, rb_left is subsequently accessed
through node_ref, risking undefined behavior due to aliasing.

Use the existing raw pointer node directly instead of creating
unnecessary mutable references, also eliminating two unsafe blocks.

Fixes: f56b13172382 ("rust: rbtree: add immutable cursor")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/rbtree.rs | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 6fbd579d4a43..7a12ab2736d5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -507,8 +507,7 @@ fn find_best_match(&self, key: &K) -> Option<NonNull<bindings::rb_node>> {
 
             match key.cmp(this_key) {
                 Ordering::Equal => {
-                    // SAFETY: `this` is a non-null node so it is valid by the type invariants.
-                    best_links = Some(unsafe { NonNull::new_unchecked(&mut (*this).links) });
+                    best_links = NonNull::new(node);
                     break;
                 }
                 Ordering::Greater => {
@@ -521,8 +520,7 @@ fn find_best_match(&self, key: &K) -> Option<NonNull<bindings::rb_node>> {
                     };
                     if is_better_match {
                         best_key = Some(this_key);
-                        // SAFETY: `this` is a non-null node so it is valid by the type invariants.
-                        best_links = Some(unsafe { NonNull::new_unchecked(&mut (*this).links) });
+                        best_links = NonNull::new(node);
                     }
                     node = node_ref.rb_left;
                 }
-- 
2.47.3

