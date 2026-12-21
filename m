Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839349;
	b=DvY2jT9poR+7ZCFC8+uySldsfpJRDVr2LtKckh8hybfSFXQA2ywabLc9521KB/kdXn5I
	 +OlqDN1njQCHMv+W1pAROv2HSyY3Q9iQNVvjxdNQSPWxyCDZx76GzpbuFfGqeO/duUb0C
	 n0bRQpfUrrMHIYUiQgnKOWBn61ZIpD2JcWFl/0e2YGtTM4GjnChOtq1a7W9+TZUoW6UXc
	 baoEY+PIT+JdGTKHx4O7suUMGjs2/xZiBb5x925kefgGsbenkyKRbalxDVQPO7xZ8AxLp
	 BF+l83l5hAfntdrWH8t1CtEq8rtO/1dxtehBNGfT+wt7h026DVqMLVtQH4vUF2x9zGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
	b=iwJWaAAU1KhqJcmA2pjDFbHSTkqFqS1oPhBDpjaa3qGE1WRbdfM8tiksBTldYdNDgkRQ
	 EmcKBABNaJIpNNSoJ3t9YZhkReNHb+q/Wh5zlhA9aBgCP2yagZH3kmthi33ABlD3FYsHo
	 dKydlgVX2P+32lCYdCPSTm7ki/aCZaiZ+qT01zm3CZbjvbTdlgg7cqbVpBAuXz4HNTC18
	 7/bWDd4nzaid/YlrJK2Am50acAqpDfGseJYD59eRjWkG7iWhLkT/uN2rDTm8q+5n28U5j
	 nr8yAcN/eRB5gVTzHcMe4NVNi2t8WqbLPtgVhJzHFii+p4bLrk392oQjvlmXLranUmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfmLT3iH;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61723606A335
	for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 07:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61723606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfmLT3iH
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso2158767b3a.2
        for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 23:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839348; x=1798444148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
        b=nfmLT3iHehNm1PgCZ5UzWlCEiFoMn+whoMGRm66g08BTWb8YThT3My/Jv+hNNFPHgk
         0avpCE5qfTBUPx/8OCPYGIaBp5J9/6JN1CJfeSvdEtQP9D3zem+LNy0z9S0TZK8Qo7Ru
         HJK8gq3Mmd1x5Ysr/DtBo8p8UzW/sUJ2LkWTYC7uoAJGx9u/QhfEzD9j1eMxVKqIGlP1
         Iq2O62+6gFf/R3thNrbuhxoq8t8airsw9AuHYf7B0WdOTvMjTYmNWsJtl4r3bHRAzyh/
         uVJzs+Z3UlSV2cxtMR+ZTBbqScTd1LxSg+rJ/+OouC3olX4w4/HYtbJxEpuQcRReAv7z
         CUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839348; x=1798444148;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
        b=oM7gbONtlR21HHQz9m6dcFBGBsUV4sfznbxTXe4+c5Jo1SOs1jKHtfD2LbtttkvHX2
         cbxjgHzuzEMSZENCDHQyd2qjsDO05s0To6HlxAYhshUHnG5vFcWQIIbpCZJNfEUTScL0
         aPbzpWr3G9Bed8adQ2vfNPClUxa2/5bEpegE9CxZSHk64aAneCvmLGWOK2SALcsZVY6j
         LFM4kx1OZ2t8JkATEfVLA3+wG4KbC1eCwRM9u9MFvF8kEf8HriGqOA8gpC62zUHTZ2SZ
         NCw4HXRuif82pCAcznwOxtEI5R2+mUA1H1LQtjAJeY0+yNTo/FW43WrQMcvTK6xV9vKV
         qRaQ==
X-Forwarded-Encrypted: i=1; AL+hErEuAq8Xopx8gGjvPNFg4EnKgPtowRoRPm+k8OgBmYTJoXDkiGPbrSR7qRSmIlfJxudmwlZI9Kd/JZMX+ZWu+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQP+MnWrTdJwLbXClhF+g+2ysTyIyb+GWRjTUSfDoOmnL2ySe0
	qS2Tzl6ImXk9S9Jt81rZiATM1rmAA8HSnd6h7PiY9CtHzkUn6NhRL8oj
X-Gm-Gg: AZFdTZd0CO92/G/qKkx2p2GaF1525ns9O9d3Hp+8lz7baZeWfpK1AL6XvWUkXB8jV8i
	LTWjNLzOPUk95v6OgkBg6foVrXXRP+36OaChEzZJpihLsRNU6uHth4bi1lCSfBZJ7uqvJAnXRgw
	i/n1m/irngRBTcXKla1Z3LUozMmrK9RYiKjiTFyl1uaGdckwVGhC8F8bs+7yRHjQuarwsUgICcd
	tqrXckEx9WycSrLoIA2HqncpYlWGzcklsu/qeboTc9xvxG6T//nZydAxsGaZvclfUyV0SCQyr51
	PDO6QMyrzuFgIZI9Eu/hF/rrr3TaLWT9CwV9BCOLVfSr/Qf8UNfODTg4x1Z3AI8GUjpZHXwTvDi
	ZIiGBSfx7Ksfl94D8kTNqXxYjtn6++gnoPQM84Hte7zT0NyGevfg5Faw3YRfdvZAC3Bnwdk8csb
	H408gg9Sm/eCA4bFxYzI/kGm/7zMOukXgDvllF7RT+1i/J5Fr3qf1nLtq9vuTeqU3fZ6jsm/tZs
	a/7Y1Kht9Lk/bNVj147xvmA4zWeCRUHVVYwe3DfwyzetJ7/ywki+tFmUQW8uWXY+ZZHFMBAdwCX
	2S3UJViaf+Bf5CnPdipbHThBdq6guQ8ZfThR9PMmWhRcwTUbdML9ijELHFkPAdMIIUIFoEOWzB7
	ppsTWEUS1GFqeLas9FhzblA2X+A0SLDOKApzo+Y0t6YAbx1M=
X-Received: by 2002:a17:90b:1d51:b0:3b9:3017:2b56 with SMTP id 98e67ed59e1d1-3b9b69225e1mr4842736a91.46.1797839347597;
        Sun, 20 Dec 2026 23:49:07 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:07 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v4 1/2] block: move BLK_DEV_MAX_SECTORS to blkdev.h
Date: Mon, 21 Dec 2026 15:47:56 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-1-da6a7fdf7897@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
References: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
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

BLK_DEV_MAX_SECTORS is defined in the private block/blk.h header. The Rust
block abstraction needs this device-capacity limit through its generated
bindings so rnull can reject sizes that set_capacity() would clamp.

Move the existing definition to include/linux/blkdev.h, making the macro
available to users of the public block-device header. Its value and all
existing C uses remain unchanged.

Link: https://lore.kernel.org/all/179758821666.3884985.13618926476705991402.b4-review@b4/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 block/blk.h            | 1 -
 include/linux/blkdev.h | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..13fa24aa05ea 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -23,7 +23,6 @@ struct elv_change_ctx;
  */
 #define BLK_DEF_MAX_SECTORS_CAP	(SZ_4M >> SECTOR_SHIFT)
 
-#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
 #define	BLK_MIN_SEGMENT_SIZE	4096
 
 /* Max future timer expiry for timeouts */
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..3acdcb895394 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -58,6 +58,8 @@ extern const struct class block_class;
 #define DISK_MAX_PARTS			256
 #define DISK_NAME_LEN			32
 
+#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
+
 #define PARTITION_META_INFO_VOLNAMELTH	64
 /*
  * Enough for the string representation of any kind of UUID plus NULL.

-- 
2.43.0

