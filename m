Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824574;
	b=G9KOMUX2D/EpLX6DB8lpIhW8CcDzsEy+yObws5BadfLE0fhBgk0E6LN0zJFSc8m4iybh
	 a0XplsC/KzE7m8DjuIkfadjyZyJkWg4kg7D2xmYntE5EUynpgIdRQdJ5dxpQoXcI2xcZG
	 bEl3BlAwpe5RCAXQ7cJkKjBqErbY04mRUVzpUaMiYCD3ajaTWd2rOB3fc2lyFwApEVP0J
	 ewAh/A2Mfc8RcpBUGuDaFeeZuIkffklwg/W67L1P5B/cVv1SSwmtTSKy1MldBYlPijLih
	 ujGMYOApJ/U7P7l+i75b8d+LPg8Flmn1YYyydthLeIeXNol4nKk4SBUnM9weynu8fZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzW7cDbXPQ/LF/B8SvVxxiCdWv4v5pheTl9dgmOvdzg=;
	b=Dk4C97/uQKCwJk2M0hWbjZWackEfPAz34gNvjGNbmN1BrnAdqG42CFPEunAzOMLeAdYz
	 DUDyvBDQPVzNFJ9M8/8buOSaQDVqdshyygX7vMd1sEU4iKRbUr7SQxGIhasPvpoTVZlTp
	 qzFsJcoHtA5ejyaK/pAfLk1VVNaQkn2hICTAc/doylG0FN+AEB5wXeplmHVeJY1yOGro7
	 LO2hFVXaRPvw3wnKODbLoWXXMju9nC0g5UwMWIXVrN/QvOSkCt6VLGcbiyXNvaTdYqSIs
	 ns8sEyG82zc24GZWs3YLqj5RtbUEakNwgC5qNIPRqTX7YStw5jQ2rOlG9ecVJrbxH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJ4dNAul;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87193606A684
	for <rust-for-linux@vger.kernel.org>; Fri,  1 Jan 2027 17:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87193606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJ4dNAul
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f720af013eso57930485ad.2
        for <rust-for-linux@vger.kernel.org>; Fri, 01 Jan 2027 09:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798824573; x=1799429373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzW7cDbXPQ/LF/B8SvVxxiCdWv4v5pheTl9dgmOvdzg=;
        b=WJ4dNAulcpUf1N/u6AuMhPizKsbincfBhGJjwd92XGoObjpD8dQmojtZgWoKhZxr5x
         A/bYh70loxC34Q8EqtrMPGRwA2FsdG38vlni9+qkHLNLM0VWDsTzB7vpDxDpoAMqGmSZ
         zRVsb0vydYfF3hSDff+OnN2uS6tuQiEb9QjzGRRfxAV0Rdp5lC7q7DBJOIVxd7dTto7C
         Wt7XOGqMwKF8tiZghOzFTFc0IIYWKwpRTizXb//0YqYtTLJzISmULCeKfCMpcnMeFwdT
         JZ0W5pEC6ndpt0At7I2LMP4NSaKbfwQb7u0MRm9IUbbkrW+a3jCuXjPYhDroRQbCEf7C
         xrCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824573; x=1799429373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzW7cDbXPQ/LF/B8SvVxxiCdWv4v5pheTl9dgmOvdzg=;
        b=J9wHi8A4Cc0GmYljzOakNlix/j2djUmEUnwj4Qwruuxg3TJr5C/uFP2uOsVoBRn/SS
         YCe1Do+IKHCfAQcE6/UBydETWDdOj0JFFlY1Px6C5Sgs5tsJuH75LCJTTG1wW+evcWD5
         cOD9n8w4EdSS4tg+6T4MBB5UvJEQDozaxHeoICaTtIf20lUI/uC/5Lr8EFO2teutgloP
         Ul0WY8mTKuSwit7tEvRSPzwnE1eVVoLBMNkosrF7GixncGGuW0+8cgeszFKFUnDsB6PF
         fCiAnDFi4vqY0C167IvmC7M4Wz/mZHDpP6TdNwGYTRh0auIPQzuUeXu9dyn9S6fBKpnI
         lxGA==
X-Forwarded-Encrypted: i=1; AL+hErG2exYmbm2xQOX2h6xSOCq7Uy5fiXHly9TL79lUXnDwcD2MIagfNJ16trNktEpsKbggLXsnw0nItlDbe5k3wQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEii72oaha/Z+I306PH0fTWrtS/NYfuEo90vdMcLmBJbC6UN0IO
	zunjd0S7pgZVHhpHQwXkMV22uUX5R4Dt/DmqnjkkAz4ceJa7FjBAHv0S
X-Gm-Gg: AZFdTZdvAReGnRKFD+ddgHQC61x8yPjEjTjrTRolvjhzW19qq6/+PKn/Z5jmsmVTKpO
	EYg7qDzxcnIeoCkaVg/SlpTLmNmLGcKXpaiyOV8lX4BiJd9hxGNXyvB9Gr7p926NOFWniqPsafY
	zeDttx41K6EbTzZMDi5v0Zl2ZgkPKMIu3qoIf6LG6YoOmUaz45DFiqAXyOAfa1EVEs/FC29+KWm
	JAcbSsiurJujdqjyNxfuMvZSPdFHrD0QFWx/iKkGqZDk59qb2tNlt/rCv4b6kFWpEouspgomGFg
	NSmukKAiYbyZJDoceLZ/zCB/8KkDAD0Jt4btk2b0X2M/lOnRF+ns8e+Aqi1jfVikz/8dEf2lY6s
	spKNy3SFZIvsEVIpTvwwmKozVAYmwGZkwBmmh7GmPsoJfiVp+uBHlzPlloQiz4Cg0VsFjRs48S2
	NqiKiVFGdtPSzgk3BM4mW02WgxNfiHUhFHP6HVe2jqJWed4VH9KNKQbwh+ZlgQPybqBalTEcrCo
	NZWSTZHm2zZT52PvQ+JNOhhz0c8lt7CG/Kb5phqBfL9stnZ9eAB56OiNBKLC54JXwG7tv1PiG86
	Jy75DV0p5kEnJMYYtmWAymQ07v3lyh3ihAAEBf4uwROq4o86lBv6ZhHcw+kH124cn4x24iP8oz5
	9s/tVcGYrMBgU6NhYVKghYsQxRcuIt14qL+6uprcptUv3aZwDgU0qfgV0Egtv32cW9I7+inVV80
	WrexyE8LLo
X-Received: by 2002:a17:90b:384d:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3bbbbbce3d8mr24049184a91.63.1798824572779;
        Fri, 01 Jan 2027 09:29:32 -0800 (PST)
Received: from localhost.localdomain ([104.28.215.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb71eab5csm9821211a91.0.2027.01.01.09.29.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 09:29:32 -0800 (PST)
From: Kunal Chandoa <kunalchandoa925@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: task: mark Task::pid and Task::tgid as inline
Date: Fri,  1 Jan 2027 22:59:20 +0530
Message-ID: <20270101172920.24617-1-kunalchandoa925@gmail.com>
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

These methods are trivial wrappers that only read a field of the C
task_struct. Mark them `#[inline]` so the compiler emits a direct access
instead of an out-of-line call across the Rust/C boundary.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kunal Chandoa <kunalchandoa925@gmail.com>
---
 rust/kernel/task.rs | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index a989c3f67..ac42b9bfc 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -228,6 +228,7 @@ pub fn as_ptr(&self) -> *mut bindings::task_struct {
     }
 
     /// Returns the PID of the given task.
+    #[inline]
     pub fn pid(&self) -> Pid {
         // SAFETY: The pid of a task never changes after initialization, so reading this field is
         // not a data race.
@@ -235,6 +236,7 @@ pub fn pid(&self) -> Pid {
     }
 
     /// Returns the TGID (Thread Group ID / Process ID) of the given task.
+    #[inline]
     pub fn tgid(&self) -> Pid {
         // SAFETY: The tgid of a task never changes after initialization, so reading this field is
         // not a data race.
-- 
2.47.3

