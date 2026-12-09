Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833879;
	b=J4SAQC58Sz0Dm2Lm54UAIO+nB+Y5ukbnXPZ+LDs72OYAUe91brM0fvTWEI/sAzmvXl0F
	 uVW72pR4K4mvF4CvqguhhBYvaP/Ri6ZB48DLn/9PBswMnFDr5S6I4ztm42rwlU247skUj
	 d221I+up3OcRQJR5FKH69uh83fu606RPJtiTOEeiHUxVb8tqQRd92TKSrAFPAiD1YZ0Ua
	 BufJUAIrODQcjvGXnGAMlV7WtUzPJXKGFh7LxRNPFwM0goBpDWR8IysH0bv4gyf4ohVDX
	 O2PXCZZ10TPK0CTrjjuRSQ4OmJ5W8KbSfsA/UmGrwSop2YjdAoGg37hE/qMTw9y7cxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833879;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xh5ezMhpuWeiKvdGTsbtaZ+QJLUyG/Wg1rBWIPccN90=;
	b=sWesaNnhv0A39d8mAgKkF1nNiI8iUPvz/MXGs5fmGYNdCWLXvE2/9fCuxKwSF0jjkc1s
	 9uXJtLlihZWjoyusEp/Tmwq/sfV7gnr1QZ3lsAPQFEwso1LOeXfYF9oiGYdRgm5sqaE0J
	 4jmGKBfn3ls47je7WxRQ83N4ZhmVZyErLiwOG743/HgVL4YBG+QGKqa/LLuAVkE8rSzU3
	 sASDMxlQFn0KH53JYDn2AbZ5tIoo+12QZOZZe889Va1KPlX9YYOuZ7uWjMWlEQofkaHHF
	 mTLucIHPS+3POr2Wlp7ANYVcMuGeIG0VyNVdcqT9p5h/MinNwg659n2ADeCcHFmD9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcEC8qx6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B789606A330;
	Wed,  9 Dec 2026 16:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcEC8qx6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5206D1F00A1B;
	Wed,  9 Dec 2026 16:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833879;
	bh=xh5ezMhpuWeiKvdGTsbtaZ+QJLUyG/Wg1rBWIPccN90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IcEC8qx6wRkstz1DZXERarlqKuHqbeRzRZ1Vv/74GlHPLPMp2NzAPuRtCKD5UMGxS
	 YqtE/ZaxvowtLDLEeTWiN6oC5AlwVWzYmhTXoZPRqIPDElo5UBIIYpS8pI34jifOIG
	 h9ijft3tEICJ56eCo73FllP9RP82a1BywdQahV6Tjosei5W9T+O7pCjLnt3yldlQdT
	 e6k+eKupnX+XU5TsUD+Eo0Wgtb6xTmD7lUnHvSbSLk3kepoFkUcEp2vXarzSDzxvui
	 f9i9Nw6K3AUllGJJgNKhQoxjEkZXjQzfeNnndXt8KuvDPwxkCWq48DlkQIe0HEfm8H
	 bonXt6UerQ6PQ==
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfauth.phl.internal (Postfix) with ESMTP id B51BCF4006C;
	Wed,  9 Dec 2026 11:31:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Wed, 09 Dec 2026 11:31:17 -0500
X-ME-Sender: <xms:VYIZayXj-RQ6TjvEu_uk12fUqe58VQQZBGmYAT5FBRKTJnxg8l0djw>
    <xme:VYIZa_hyzSg7RnpsSmffGNqUX1xFTWxVDcTYhMDLiQ9Ka39HDlUkYJ4kuE8QD7HBg
    GB0MkNRpH1f0Qc2gPDs9HLkIb1dyZhFy4ltrmynjUdBGfdTPzsb96nn>
X-ME-Received: <xmr:VYIZa2vJEeD4USHDDSGy1EtNy3jp5eZmJSgnCpRADxcFDJeiFBAeL8QSSGZYSZR2qsF2rBSWxEjqgrhSrJzZ8Has00d3Fw78>
X-ME-Proxy-Cause: dmFkZTGv+9p5TuBGwYgDs4QGHRQVNqwpqnS74UiUpoO9MdkF0mFfl1ODH47RSvIK9gh9+x
    +9BQw8BLvpscATBQvr6gT93tSEgekOtZpoAJ0xNBo7xoiMPj3t7spPakrVr3cufJDgXijK
    ZVmn2McjoBH84EKe44zKTEAESBd5+5A+3wVtQoN67ZGkOLn0PEBppN8T4abp8xNilHJ6lV
    iDcExcfFuUHWjwpIPsvk0OA1aMotWvFdMNgT4So0JT3SSnY3t7pdEou6BKEPOeXPbkx0bF
    x9XkR0e40LL1k0BQ9rDm2Pq/sRwRD3S3jJ6Bkl7x7hgy8OucG6DU/f4K65O34ncR8b5JS8
    n6khNHpWfQdTzSXIIP8vVjW5WcWqponqabcRYizLjw/n3eidTIwQtirVP5HzBq85u+xw74
    rYvmL5xRxIToqIZZvJOzGu8sVabiqiNdC9vo5u66yu2bD+rDh2M/9R16gXc9dF8Ol6PBGz
    ApfvQj761aNUiW+4S6cBAqzw6e674rL8uoPQ9MCoTDmv4hqHnTeAE5ApuntW6HocpheGnQ
    /9RuGB7nkKg7ix42QXhV9v5D5Xhq8bUgNos6ItezmXRE4omosPQAfeJcHdVKEQ4e/s07SA
    lC6KmawFAcBW1u+/ty1bDGkIDT2u9LAg5GXk/Edw0NKERFrJZrynCaqFvg0w
X-ME-Proxy: <xmx:VYIZa3yurogVxasql9KDTKlUhkXZgP2Hyt07DTjHZbgcrZEYwvsVpw>
    <xmx:VYIZazZVaT9xI7rDnMqhK-lxsUbnFCxBZAiZwx0XYM3akMG8sCNfhg>
    <xmx:VYIZa-WKdE24WrK8wg-bMe4WzV3mfG585ZMIRKBpYevP40wfnfs35A>
    <xmx:VYIZa8F9ZhPVDsrAIFKkzLWcG2851aodzXiwAEZVAyrmo79OEW7HOA>
    <xmx:VYIZawDKMMbVuy3WY_N_jwpqj4tV9S89TzhK7bRJgyDrlJhtVOF-G0dP>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 11:31:16 -0500 (EST)
From: Boqun Feng <boqun@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: "Ingo Molnar" <mingo@kernel.org>,
	"Will Deacon" <will@kernel.org>,
	"Boqun Feng" <boqun@kernel.org>,
	"Waiman Long" <longman@redhat.com>,
	"Gary Guo" <gary@garyguo.net>,
	"Alice Ryhl" <aliceryhl@google.com>,
	"Lyude Paul" <lyude@redhat.com>,
	"Daniel Almeida" <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	"Miguel Ojeda" <ojeda@kernel.org>,
	"Danilo Krummrich" <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Leon Hwang <leon.hwang@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Subject: [PATCH 2/3] selftests/bpf: Use the new NMI_BITS definition
Date: Wed,  9 Dec 2026 08:30:58 -0800
Message-ID: <20261209163059.79810-3-boqun@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209163059.79810-1-boqun@kernel.org>
References: <20261209163059.79810-1-boqun@kernel.org>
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

The definition of NMI_BITS was out of sync after the introduction of
HAS_SEPARATE_PREEMPT_RESCHED_BITS, hence adjust it.

Reported-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Fixes: 3b0e2a22d408 ("preempt: Introduce HAS_SEPARATE_PREEMPT_RESCHED_BITS")
Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Leon Hwang <leon.hwang@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>
Acked-by: Leon Hwang <leon.hwang@linux.dev>
Signed-off-by: Boqun Feng <boqun@kernel.org>
Link: https://patch.msgid.link/20261002102923.45846-1-boqun@kernel.org
---
 tools/testing/selftests/bpf/bpf_experimental.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/bpf_experimental.h b/tools/testing/selftests/bpf/bpf_experimental.h
index 2893bf06ff25..f8303c6ba2f5 100644
--- a/tools/testing/selftests/bpf/bpf_experimental.h
+++ b/tools/testing/selftests/bpf/bpf_experimental.h
@@ -367,11 +367,16 @@ extern int bpf_cgroup_read_xattr(struct cgroup *cgroup, const char *name__str,
 extern int bpf_sock_read_xattr(struct socket *sock, const char *name__str,
 			       struct bpf_dynptr *value_p) __weak __ksym;
 
+extern bool CONFIG_HAS_SEPARATE_PREEMPT_RESCHED_BITS __kconfig __weak;
+
+/* A trivial macro to make NMI_BITS exactly the same as in <linux/preempt.h> */
+#define IS_ENABLED(cfg)	((cfg) ? 1 : 0)
+
 #define PREEMPT_BITS	8
 #define SOFTIRQ_BITS	8
 #define HARDIRQ_DISABLE_BITS	8
 #define HARDIRQ_BITS	4
-#define NMI_BITS	1
+#define NMI_BITS	(1 + 3*IS_ENABLED(CONFIG_HAS_SEPARATE_PREEMPT_RESCHED_BITS))
 
 #define PREEMPT_SHIFT	0
 #define SOFTIRQ_SHIFT	(PREEMPT_SHIFT + PREEMPT_BITS)
-- 
2.54.0 (Apple Git-157)

