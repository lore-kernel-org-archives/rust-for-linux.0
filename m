Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437145;
	b=Jcdn2+LebB0usw6m1ZyISNYgdB2Dk1FPGpoq2Z+Znodv57va0ww3hF4Jd87TXeIeMXaP
	 tLUBkjHOFR4f3e7le84rBfZAxo5Q3H1f9xTvE5JneHGoja0Pln7Flmc1k+jgP8iaXxZrI
	 Gn2PeEjf4ReWvFetBWG4xwJQHmyX4RT0AqjBamaSH0uae8xBz4rHuyVR21ypDmp9yAavt
	 5yMJd9K2Wxw4JececBa5hHp/SHkH1klAwmq1b5tNFGfrA+NmOOHwdHaZOJRnOUhUbJu0O
	 FkLCxiNNJsWC7GZwrxS63BzjKWyR1m1gRHspZVbGkeGvx0mT0PBvY5B85K4d2mpxXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
	b=sA5eOqYGDo57pOhGSC4pUoWjRApbqqL3+BJDhEauxJI1BFWybOH1gQ5WeQ6J7k7t7NsL
	 MerutlSKpmmByIPeUAkF97O3BnDuFDJcKm0bwq+Lwf9rJjSf401BXG3js39oUj/c8NZ75
	 Nq0TiwLYoecPEknGrjeLjwsL+uMxKFmb80M9KJaIMsmlO9h/R3BrWhcb9gw9F8/ISbXlU
	 noqwc4UJbslL7jJbSEg06F3h8ydjuAx7qlgusMPOfYVvNSLwiGyKhZeN9LRrvQoS8brVW
	 yElwHd9hdHvQOMAisut5T8nvM3gXdxnk7GMt7D3TREDa+RqtZdcy+AWrXQUY4NY8CNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pbhTuMK;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CBE606A68E
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 16:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CBE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pbhTuMK
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1684150b3a.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 08:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437144; x=1798041944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
        b=0pbhTuMKmasKL2Pm+rO9Zd6BRXBQYFn5yRubn+De+GQYpIOuJ07N1sxpQPpm0kBe7s
         DM3bT93pQcQsJaz0Bw99KjKOERnq1aJLXyMA7/exnZnHN0CV/3cF4A+sLHCBKZ7Ijyk/
         66rE8VN1TIReYzNC+bWy+toEZMsQ0xiDz5tl70uI/qMWmk7It/eJd5gFs/XiIU8gIycF
         ARHkjMyyuMo50d4wMdkTlRZyBat2IJ8a3q4xkx++DZoqf8ey6nk6y928baQYEap8R/S5
         Cbj40YU+8UA3SVmx2/gYPN7uGpgGBWAblsonYoVH56aHG+lUPC+tf9L54XTKc63afEGy
         MQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437144; x=1798041944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
        b=zcROzHzROZuJBO0ndU3ThZbnaAGfEujQI6WLJVhsHKy4a7LPHIZdU/LuEtt9ceOTK1
         HT6fKwb1xH/B2cNP9rWr+SJhH6Pl292H9TsuDN2Ngmvhs12zStj3OsyAh5/LmomIpZEi
         4pQjJoeJ+Y8803E+PL8qKgJ9Ar7smm1Ku9vcxJsH5gZP0BNC4pJTBz5Fsv3ggqi2ClUi
         K9fjFQrjX3bwvjgwCPLOLvXYgzdnnD9zx21976qm0OObUW1zGg4/hv/fZzk2Gkx/pFPK
         jDzSlP3H6UWYdCzwuzxnYtMVTylZtW41zt9CV21x2HsmS6qaT0njeef6XoZdvwGcMSra
         rm+g==
X-Forwarded-Encrypted: i=1; AL+hErFhFMU4AwQ6zqllUUATOkADaJiIX7WC2EWgMVAIOqyvX2hBTEX3MD67PF+ALIczEAUZQgo6soH4A/fBG+L8Rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFI03j6K+asBnJBIuEX31BucmJtZHeGivDIqv0hglcQ9cD+nAS6
	2S8yss35gjuX1EGWeommAILaPPCMUY36kPx70St5sie2brIJIYGw43JP
X-Gm-Gg: AZFdTZdP6PwFRDNa0p5hfXva6/ycGiP0ZqN3Teu7frtEonPZJ2Wl+AjrJDMeITjZ1kt
	YwESo6hNvlqOPLV8/tFeMDLEJju7WyV7ltZU4+7FO6dlIWONjgV1Z+LQfWKcfw/e6UQfHtaTK6B
	qIeS8brsMHNHwEig3WYVN1dEDTCebaQ/VkWPr2FDEjG1hXqeL29Ji3bn7duO/Ocavhbo/g1/Fly
	yBFUiV2zA4+t9L4Q0Iu0chdYtiKJ+YE3LsU2D8M2zsFn4kdZJ78yOdeE+NsPJYyNPc2m19oJUfi
	Km3p9nGbelbnnZ8o1OWHooo6RQmKNXU892jSrvYQEH7CRAuhmP47MkmEk14hCP1a1EwH8dR1UyN
	9O5YWSD3AChct5jSoEieExSjNWg/6j9A1qRB63PdH8sEOWtO3TaaKo2IptbS/bQK2ZD4pG9KCec
	19B2JwFAeSAf1v0Gq62wcOzXvguOGs4UxjFdRcp5lBJOSc/Qhg/3Jq0pGtZUwyyK9hXNt1UN3aP
	fq5SnbNN9mmvDPlqngWGKAvQz/s2H6V+hVtdWcFFNrK75ZcMr4NzDU67tcU3Hbe3HDqyEEv3PeW
	aM4MPsCDLONJooe4wrz/1UuNn97cm2gwfTAjNNQLCp1Kw0q73l6O0EpI5MNlEoa6hQqAhqg4
X-Received: by 2002:a17:90b:4d0d:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b94c773098mr2431581a91.6.1797437144134;
        Wed, 16 Dec 2026 08:05:44 -0800 (PST)
Received: from aayush-windows.localdomain ([182.77.78.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm11167074a91.15.2026.12.16.08.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:05:43 -0800 (PST)
From: Aayush Khanna <ayush25khanna@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org
Cc: Aayush Khanna <ayush25khanna@gmail.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	linux-riscv@lists.infradead.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: th1520: Add missing newlines to waveform debug messages
Date: Wed, 16 Dec 2026 16:05:37 +0000
Message-ID: <20261216160537.12916-1-ayush25khanna@gmail.com>
X-Mailer: git-send-email 2.53.0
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

End the read_waveform() and write_waveform() debug messages with a
newline, as the driver already does for its channel-disable message.
Each call logs a complete message on its own.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1139
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
Hi, this is my first kernel patch. I'd appreciate any feedback.

Checks: checkpatch.pl and rustfmt passed. A standalone Rust check
confirmed that the two format strings add exactly one trailing newline
without changing the rest of the message. No kernel build or hardware
run.

 drivers/pwm/pwm_th1520.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index bd05fe4..cc5d4d7 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -236,7 +236,7 @@ fn read_waveform(
 
         dev_dbg!(
             chip.device(),
-            "PWM-{}: read_waveform: Read hw state - period: {}, duty: {}, ctrl: 0x{:x}, enabled: {}",
+            "PWM-{}: read_waveform: Read hw state - period: {}, duty: {}, ctrl: 0x{:x}, enabled: {}\n",
             hwpwm,
             wfhw.period_cycles,
             wfhw.duty_cycles,
@@ -288,7 +288,7 @@ fn write_waveform(
 
         dev_dbg!(
             chip.device(),
-            "PWM-{}: Wrote {}/{} cycles",
+            "PWM-{}: Wrote {}/{} cycles\n",
             hwpwm,
             wfhw.duty_cycles,
             wfhw.period_cycles,

base-commit: 2938a4ce7d8908f00be484056e9783614de26fc1
-- 
2.53.0

