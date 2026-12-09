Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818934;
	b=BoYWlZRrBATwmKe2zqhnKx4rcamW7JxC/WD1VwuVbuc5tACe9ZJUnWFVVHXnpF2QGwt1
	 MfdEluOnrxk2qnAd0RsppNKeoyEopM0dMGrfgmhSMEDrDZq6Lq/WZ3kya48TxqfRSuMtE
	 CSOU1rkhmSxF8eFaAGEv9OREO7AxrOA6QMrDYWCwVymvfTjUijbsS7UA+Jddk2aAFOi81
	 6/l5uevYO3aF64C38KDkmeyFZn0PiIKct27S3eFBocwFst2G9YC1QSiI/EFDmhpuYJkMa
	 jXskgRR/3QkNKb2Wf/D4d2p4V8NeE1bIpl7cxcb/fIIUk21s7KWd45uC1gCBUQy+uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xLbfLKmP4/kLqxYKA5SINb89SYRhbuNg4Q4QEoIOBk8=;
	b=XuFk313nf9R0wCR817VAMq/xgKeJtgPlHEkX107OUcBbeU/BAfXk0pRnP4UT3ngYeZV9
	 GDZSuGG6ldL6OqmEAKcwaid7hwa7t+0BX9zHEFfKj/W3z2jNkNNo9P61dy0XGBiB+LC/s
	 pq3OhkQ5hp3oYE8YaV6wUTlYuZeRTkNr3nYMxC7gPz98GZ5W5KIR/ZB1AQQgU/By6sAlE
	 dj9Omobe/xNR9EX1eEF0lzDuXcV/4g3EEKEpq4K5bkBuTbjwo+HQ5vfxy1CG3i5TBnQ0L
	 6Y757oyICwY220/PmvmvXqkq7v8LRjwRClSUijENC3B0IngNtc1mzwUfFunE4rKCM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQK1pXWt;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54E6606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 12:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQK1pXWt
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387609bc451so1702812eec.1
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 04:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818933; x=1797423733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLbfLKmP4/kLqxYKA5SINb89SYRhbuNg4Q4QEoIOBk8=;
        b=eQK1pXWtwFatQ/Kj6XHFp0VsdqCUSNgTCNNVVFmhDoGBWugSX309+wQTB7Wtp0UzBT
         Ir6Znq/HOdjO+Bjicg0gwSVQ4qahxZYrK8F2bs+nHoSaMhdPMSjpoqPmO6j7MsmFGv/w
         WzBEwiks+5bwSMzUXOw/yrTzw4+qtuSrRp/6cL4mkWpvxoYV0hm3MqTCW6AZPtu32phs
         EJhP++K6+4ard7Y6xl4PX/qT45MsdqKG7EFLXtTh411f8bnv3PeS2foUuM/omuHmEukK
         DCGXBwFiqcPrHdUftGdFYhb2ITm37oL+WYMIIRELkDQ2kyDXLN48AHch7hxITYuxkF9h
         elRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818933; x=1797423733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLbfLKmP4/kLqxYKA5SINb89SYRhbuNg4Q4QEoIOBk8=;
        b=rGfmnGG1rj+oFt9G2M6JJhXbkHXjTCsENGHewyHZsaXrsdqVakD6qlGmhatjHQ7aAW
         b9tVPRBwF9IBukVC0Po//2qooXy/PAxsg/wKGNppYf+lkwFLlIgF7DBV3gL6mw5Z1E81
         lH2Xqa8eYrUPa/teYGrcSlTyrpgHKfXdLyXnfFM8aplrSeyM0UkxArCkcPdmrvPcOmnM
         zr1MRyX6bmtuKc76XCABZClQIEfy7R24bLwWi53526kjvsWj7G3yQ8a2XK4h7oEyZkFT
         QjWEnyDvlwl3G7+dSqjLYLTgpfkyCDxVou0DLFLRhT6xaFQrcuM10gnhPGMXgtGqQYTU
         LBrg==
X-Forwarded-Encrypted: i=1; AL+hErHXToLO9kldK5bkk0YN5ZX3r4kWvmC57gYvDleYMHVOaDkoXDihbtOs/SSL4y7Jog0+XSUxL4GSTpmeDUS50Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9o0KWDRyLmQKV6sOraCpXAIZ5D5cnis3anAsdUMnWcsPy7fb46
	Kc2GwLTlW80tvyzOF077zWcuHLU1NG8bOtxLnk1UKtBaW0UVIc/n3Z5Z
X-Gm-Gg: AZFdTZcYdAS431aD3tVvdOwQFhyigDc6Z+wLrBNTh2PuTvpVsUoteDdxCF0XMNS+kaV
	1Q07+C1V1ctt2sx4Re2WrRdjkxuRtP7L4x1NqyUgKNiwy0OEOIni1h/sND6M4y8w5WrLQ2ks/k4
	Ddq2FDr/9bflv1FfBiU+BBaIeIuT3OMXnHU8W265Gh9KUHCRNHVcMP8VkBtLl1MkFztjhLqCswW
	TMWIwkTrvIyZER1oW5XuCQNYliWSDSui/CYG6h5BmO/EPLMql2Jzi6MYZEoUdT9aJntV+nwHHCJ
	7L+Vbiza1AGwjll5D/g3GT5UHr1+10YmoB6e5pjo8t/oqo7bxo4GW5kkEPQhZJqms+34jMYCBfK
	kmJDT6Let9sOSj/iYmuWejK4Fx2b1t1Qf5KxUiUHfiAfGEz2NTKOdSUAj3hCJXDZpCAhJ4BtL2k
	V5FE0pt9qq5fGpn85IEZi//sAgJjXLZoWYLgnanhxOWwJkh0EBjS2wZa9PfCCaOH/XaUGkbhcnq
	Szkd73hMQNBKD1YFCwstqm0MtbxJd/+70a6S5lksxRrEXzRhtWVqde1oXo5v+JuL2r48x8Qk2wD
	iQRwI/vfykHhJsm0A+Jb/sgEzVH3xwsrEXvcoEQWJR8=
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1816206c88.1.1796818932856;
        Wed, 09 Dec 2026 04:22:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac5:45ba:1e1e::300:5c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm7167104c88.13.2026.12.09.04.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:22:12 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org (open list:BLOCK LAYER DEVICE DRIVER API [RUST]),
	rust-for-linux@vger.kernel.org (open list:BLOCK LAYER DEVICE DRIVER API [RUST]),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH] rnull: Add license header to Makefile
Date: Wed,  9 Dec 2026 21:21:50 +0900
Message-ID: <20261209122150.62736-1-akkun11.open@gmail.com>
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

Commit edd8650691c3 ("rnull: move driver to separate directory") split
the rnull driver into its own directory, but the license header in the
Makefile was forgotten, leaving an empty first line.

Add the GPL-2.0 license header inherited from drivers/block/Makefile.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/block/rnull/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/rnull/Makefile b/drivers/block/rnull/Makefile
index 11cfa5e615dc..cc2b2dc0d40a 100644
--- a/drivers/block/rnull/Makefile
+++ b/drivers/block/rnull/Makefile
@@ -1,3 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0
 
 obj-$(CONFIG_BLK_DEV_RUST_NULL) += rnull_mod.o
 rnull_mod-y := rnull.o
-- 
2.56.1

