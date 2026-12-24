Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143902;
	b=4meKe7hJmLERKp12xk+l8hj5gKlPIT9oK1wRLlRvWOykh8oeaZBElbxEPjD6MxJJiw/8
	 NLPBMNFhifKuHtY28VrNZahHcrtWkMz4/Hc+Eljw0R2oP0Z1a+PEUYGnvSFXnvz/nmeD4
	 kjptzmOeffk+rCD6Psn9+ujn4cz10vCUY2vfZnSQmbx5lfjLhEf2iYBD69SaerSlEFV81
	 Pl9R9dFZzDHcXPy9oojf8LD7jemR1XJHQBENiKcSwL2mGWTUubuD3leZ0/un1bm+Zbhkx
	 M6Re95db0wntUSpOrwx1WYawp9ZFiI8TYDfefXUNAq4RN3fu5pDgm1OabFVYh1XYSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
	b=xM/6pqaQzTT6zNat1JIHKPPjm7jffBsA5t15qP0dUTOxzPMoAL9K6+sZS9zA6Gd9Kbac
	 R537S3kcdRzMwCnOWGHmKD+8AU2t6wL6AqRsJV1KzeegHSvYr7HAzMBP7jti8K52geEvZ
	 qwmbRKG92YrMuTT1AJ3ppXU3WqTYHqZ2CrYGSTsj4pPedV24zZr7+sQzcudRLvkc6zEhK
	 WnEq4etCzHyOQylbFjH4hAMckDD4ZjZNBGZ3Vil+GNScyx4J+o9oLLAKJepEOiXwYOKv8
	 WIFozi7Q1Su0/o1PKZkDU6l631F+U02PBmFd/bwXsfq7fU/fdf4KewhGpd7Ua5IJ9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVeLAYrK;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8574606A32A
	for <rust-for-linux@vger.kernel.org>; Thu, 24 Dec 2026 20:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8574606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVeLAYrK
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so3760291c88.0
        for <rust-for-linux@vger.kernel.org>; Thu, 24 Dec 2026 12:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143900; x=1798748700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
        b=MVeLAYrKdERaoQjw9Jt4U4maC9S04ZZ9rzjiFQ/uV3W0bLH/S60d0pYaOR4WkvonR+
         RSDyO3nqkjpJ7yCXIs9+YTG9JiuDnd0/TMm/9nwBMf8i0sROmT3D8R57MVyZtCk363Ny
         B/YoC+/dOZOt7yxGLNrtetHJbFQ9rIwXM5ic61OAembQX6QKpwJ+sU8CJrTlesNQW1Dx
         fi+kzWmjO82iWGnNLHLdQO+X3H8q/ttAQWAXH1dtfWGbcR9eXDG0e0tZWAVEmVj6OXOq
         zJ8HSEuOAaH4JvzAAGQ9SyZOzNnET4BW6DxswK03tW3uVmxmxvKngh//COmzf63nT3Ye
         rJoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143900; x=1798748700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
        b=emypioe4oHOd/JOi9rRawGR1hfHs2oCfQ2xW/hZIqAksUuQdGqumZS40hvHkkZXi53
         e9b4JOqrHNATj6/wsL5np1XhGfmaISl2zREKGd6rkMzuzuLBwjOumnXmB7fnox274rBj
         g96SbeJ24CAyDFQj3OY4qWhgCtaUtDCMnWdlaI3DnEod1Xe2/aLos6sb6cTFF+0wv1lC
         X5AeBs7l6OH2t3o6oBtm3DGqe6m7XDjJlpIGm9NNX4PtFLtyp2T3wV3Um7M6U1O0rv6k
         lN9rWy6P0zouUyvAeZSkhVicfgaXuTfBzM4QApOQBCMLil6dp8/oHlZlLiJDDfR/zu0e
         WbUw==
X-Forwarded-Encrypted: i=1; AL+hErEJfiiz3XtjyGeysDS7DDZvYQeIjLbRqn+rx5nQpBlK6WXAHPOtSSNMX3w47Ec2Da1XZfdmdFjKcmaaTHHuOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ci16HiKP/tMSVSRXqPNFHDMe3FLqpKErjtW/ohhywMffT3nR
	4K/AXcXHnKlzfWZ2xTbT0p+bhE9Wa14+RqQhLNXjtie5TNt8QHtavOQU
X-Gm-Gg: AZFdTZe4yB5QAHOovL/hrEspCGlqZZVHcpdZO5OICia4RsfNXfmVXLC5nF0ypDQHj9Y
	Offy4Tr/MUj0R1gHFhedjhbAzqTopnO4aQqqXO+USOX/xjHXRWmF4Tf7UkuR1G97ks50qJth32W
	O956FO5tH6OeAJix4Sca1uqH884jAqDHXTdfetVNKP0cAAqmtE3CydQwiyYSdSWhyAgPK/UGfnA
	v0sZOIKGL9iJq5dkCKvSuSnlnjiwR/0764mhr1XKquEG3KOCcluZxDF892O1maP3GxiWFKIcbfT
	u2gLU59vTU0rIUg00GfkEhcWHV/imv8pD4MYWuifRhqljBhCdZNitlxgkP+1BeDfV1UUlo5p47G
	VpHLpWnOnnUGc7yGoyb6LmiuR5gEmP3NJQ/hgDXCqxj+dDUeRdqrURkm8Yx5/6VlKpdiXBcCn1c
	QfanlO8zsNf08h/27wfzNeBRfAAgZeScLpmzsGAHc2RanMrVmtOSt9tdv8waKDq2MBxQ3Wopowk
	PUNVhbaf+hjiy2b/+BdVOHdM49yI6fQ0FS63QBZalsFOfUUQko/d8lZXXmBLiBA9VVwD2nqUnIb
	Z6LTK9zUw0vC0M2gmsG5MyIAiqlCuVa77/bbcnIy+X13mVxJbHAF8JT6AjOXyb2WPmVbbt7oYI8
	=
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr8404218c88.4.1798143899825;
        Thu, 24 Dec 2026 12:24:59 -0800 (PST)
Received: from localhost.localdomain ([174.85.53.2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm52462920c88.7.2026.12.24.12.24.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:24:59 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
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
	linux-kernel@vger.kernel.org,
	Kyle Stanfield <kylesonfon@gmail.com>
Subject: [PATCH net] rust: net: netlink: handle error return in Family::has_listeners()
Date: Thu, 24 Dec 2026 12:24:27 -0800
Message-ID: <20261224202427.61403-1-kylesonfon@gmail.com>
X-Mailer: git-send-email 2.54.0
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

genl_has_listeners() returns a positive value if listeners exist,
returns zero if no listeners exist, or returns -EINVAL when the
group value is invalid.

The Rust wrapper Family::has_listeners() returns true if the return
code is non-zero, therefore treating error values as true.

Check `>0` instead so error returns evaluate to false.

Fixes: 5eaa5fbb6e6c ("rust: netlink: add raw netlink abstraction")
Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
---
Keeping the existing bool return signature to avoid changes to
`drivers/android/binder/netlink.rs`. Happy to switch to a Result<bool>
if that is more idiomatic.

 rust/kernel/net/netlink.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/net/netlink.rs b/rust/kernel/net/netlink.rs
index 1e7bd0949..23336ade8 100644
--- a/rust/kernel/net/netlink.rs
+++ b/rust/kernel/net/netlink.rs
@@ -246,7 +246,7 @@ pub const fn const_new(
     pub fn has_listeners(&self, group: u32) -> bool {
         // SAFETY: The family and init_net pointers are valid.
         unsafe {
-            bindings::genl_has_listeners(self.as_raw(), &raw mut bindings::init_net, group) != 0
+            bindings::genl_has_listeners(self.as_raw(), &raw mut bindings::init_net, group) > 0
         }
     }
 
-- 
2.54.0 (Apple Git-157)

